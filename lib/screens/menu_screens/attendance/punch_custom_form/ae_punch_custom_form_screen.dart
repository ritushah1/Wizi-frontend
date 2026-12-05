import 'dart:async';
import 'dart:convert';
import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:geolocator/geolocator.dart';
import 'package:hrms/base/app_colors.dart';
import 'package:hrms/base/common_methods.dart';
import 'package:hrms/base/common_ui_methods.dart';
import 'package:hrms/base/session_expire_alert.dart';
import 'package:hrms/custom_widgets/custom_elevated_btn.dart';
import 'package:hrms/custom_widgets/custom_form_field.dart';
import 'package:hrms/custom_widgets/file_picker_widget.dart';
import 'package:hrms/custom_widgets/map_file_components/punch_confirmation_dialog.dart';
import 'package:hrms/main.dart';
import 'package:hrms/models/menu/attendance/punch_custom_form/punch_custom_dropdown_model.dart';
import 'package:hrms/models/menu/attendance/punch_custom_form/punch_custom_form_model.dart';
import 'package:hrms/network/network.dart';
import 'package:hrms/provider/home/home_screen_provider.dart';
import 'package:hrms/responsive_ui/responsive_ui.dart';
import 'package:hrms/services/punch_service.dart';
import 'package:provider/provider.dart';
import 'package:quill_html_editor_v3/quill_html_editor_v3.dart';

class AePunchCustomFormScreen extends StatefulWidget {
  final bool isPunchOut;
  final File? selfieImage;
  final int? companyMasterID;
  final String punchType; // "punchIn", "punchOut", "continuePunchIn"
  final bool showContinuePunch;
  final String? punchInInputType;
  final String? continuePunchInInputType;
  final String? punchOutInputType;
  final bool punchInRemarks;
  final bool continuePunchInRemarks;
  final bool punchOutRemarks;
  final Widget mapWidget;
  final Widget Function(HomeScreenProvider)? mapWidgetBuilder;
  final double? locationAccuracy;
  final String? locationError;
  final bool isSearchingBranch;
  final bool Function()? isSearchingBranchGetter;
  final bool isLocationReady;
  final Future<void> Function() onRefreshLocation;
  final Future<void> Function() onRetryLocation;
  final Future<PunchResult> Function({
    required String formId,
    required bool newPunchIn,
    required List<PunchCustomFormField> fields,
    required Map<String, dynamic> fieldValues,
    required Map<String, PickedFileResult?> fileValues,
  })? onConfirm;
  final Future<PunchResult> Function({
    required bool newPunchIn,
    required String remark,
    String? attachmentFileName,
    dynamic attachment,
  })? onStandardConfirm;

  const AePunchCustomFormScreen({
    super.key,
    required this.isPunchOut,
    required this.selfieImage,
    required this.companyMasterID,
    required this.punchType,
    this.showContinuePunch = false,
    this.punchInInputType,
    this.continuePunchInInputType,
    this.punchOutInputType,
    this.punchInRemarks = false,
    this.continuePunchInRemarks = false,
    this.punchOutRemarks = false,
    required this.mapWidget,
    this.mapWidgetBuilder,
    required this.locationAccuracy,
    required this.locationError,
    required this.isSearchingBranch,
    this.isSearchingBranchGetter,
    required this.isLocationReady,
    required this.onRefreshLocation,
    required this.onRetryLocation,
    this.onConfirm,
    this.onStandardConfirm,
  });

  @override
  State<AePunchCustomFormScreen> createState() =>
      _AePunchCustomFormScreenState();
}

class _AePunchCustomFormScreenState extends State<AePunchCustomFormScreen>
    with WidgetsBindingObserver {
  final GlobalKey<FormState> _formKey = GlobalKey<FormState>();

  bool _loadingForms = false;
  bool _loadingFields = false;
  bool _isSubmitting = false;
  AutovalidateMode _autoValidateMode = AutovalidateMode.disabled;

  bool _isLocationExpired = false;
  bool _isLocationError = false;
  DateTime? _lastLocationReadyTime;
  bool _isPunchDialogOpen = false;
  VoidCallback? _onPunchTimeout;

  String? _selectedPunchAction;
  List<PunchInOutCustomizeDropdownData> _formDropdownList = [];
  PunchInOutCustomizeDropdownData? _selectedForm;
  PunchCustomFormData? _formData;

  // Dynamic field values and controllers indexed by field ID
  final Map<String, QuillEditorController> _quillControllers = {};
  final Map<String, String> _quillTextValues = {};
  final Map<String, TextEditingController> _textControllers = {};
  final Map<String, String?> _dropdownValues = {};
  final Map<String, String?> _radioValues = {};
  final Map<String, Map<String, bool>> _checkboxValues = {};
  final Map<String, PickedFileResult?> _fileValues = {};

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addObserver(this);

    if (widget.isLocationReady) {
      _lastLocationReadyTime = DateTime.now();
    }

    if (widget.isPunchOut) {
      _selectedPunchAction = "punchOut";
    } else if (!widget.showContinuePunch) {
      _selectedPunchAction = "punchIn";
    } else {
      _selectedPunchAction = null;
    }

    if (_selectedPunchAction != null && _isActionCustomForm(_selectedPunchAction!)) {
      WidgetsBinding.instance.addPostFrameCallback((_) {
        _loadFormDropdown(_selectedPunchAction);
      });
    }
  }

  bool _isActionCustomForm(String action) {
    if (action == "punchIn") {
      return widget.punchInInputType == "custom_form";
    } else if (action == "continuePunchIn") {
      return widget.continuePunchInInputType == "custom_form";
    } else if (action == "punchOut") {
      return widget.punchOutInputType == "custom_form" || widget.isPunchOut;
    }
    return false;
  }

  bool _isActionRemarkRequired(String action) {
    if (action == "punchIn") {
      return widget.punchInRemarks ||
          widget.punchInInputType == "remarks" ||
          widget.punchInInputType == "remark";
    } else if (action == "continuePunchIn") {
      return widget.continuePunchInRemarks ||
          widget.continuePunchInInputType == "remarks" ||
          widget.continuePunchInInputType == "remark";
    } else if (action == "punchOut") {
      return widget.punchOutRemarks ||
          widget.punchOutInputType == "remarks" ||
          widget.punchOutInputType == "remark";
    }
    return false;
  }

  @override
  void dispose() {
    WidgetsBinding.instance.removeObserver(this);
    _clearFieldData();
    super.dispose();
  }

  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    if (Platform.isIOS) {
      if (state == AppLifecycleState.paused ||
          state == AppLifecycleState.hidden) {
        if (_isPunchDialogOpen) {
          _onPunchTimeout?.call();
        }
        _isLocationExpired = true;
        _lastLocationReadyTime = null;
        if (mounted) {
          Provider.of<HomeScreenProvider>(context, listen: false)
              .resetCurrentPosition();
        }
      }
    }
  }

  void _clearFieldData() {
    for (var controller in _quillControllers.values) {
      controller.dispose();
    }
    _quillControllers.clear();
    _quillTextValues.clear();

    for (var controller in _textControllers.values) {
      controller.dispose();
    }
    _textControllers.clear();

    _dropdownValues.clear();
    _radioValues.clear();
    _checkboxValues.clear();
    _fileValues.clear();
    _formData = null;
    _autoValidateMode = AutovalidateMode.disabled;
  }

  void _onSelectPunchAction(String action) {
    if (_selectedPunchAction == action && !_loadingForms) return;
    setState(() {
      _selectedPunchAction = action;
      _formDropdownList = [];
      _selectedForm = null;
      _clearFieldData();
    });
    if (_isActionCustomForm(action)) {
      _loadFormDropdown(action);
    }
  }

  @override
  void didUpdateWidget(AePunchCustomFormScreen old) {
    super.didUpdateWidget(old);
    if (widget.isLocationReady && !old.isLocationReady) {
      _lastLocationReadyTime = DateTime.now();
    }
    if (widget.isLocationReady != old.isLocationReady ||
        widget.locationAccuracy != old.locationAccuracy ||
        widget.locationError != old.locationError) {
      debugPrint(
          "[Location] AePunchCustomFormScreen didUpdateWidget: ready=${widget.isLocationReady}, accuracy=${widget.locationAccuracy}, error=${widget.locationError}");
    }
  }

  Future<void> _loadFormDropdown([String? typeOverride]) async {
    final typeToLoad =
        typeOverride ?? _selectedPunchAction ?? widget.punchType;
    final connected = await checkConnectivity();
    if (!connected) {
      if (mounted) connectionToast(context);
      return;
    }

    setState(() => _loadingForms = true);

    try {
      final url =
          "${AppColors.baseURL}punchInOutCustomize/v1/punchInOutCustomizeFormDropdown";
      final req = {
        "companyMasterID": widget.companyMasterID,
        "type": typeToLoad,
      };

      final response =
          await Network.postRequest<PunchInOutCustomizeDropdownModel>(
        url: url,
        body: jsonEncode(req),
        fromJson: (json) => PunchInOutCustomizeDropdownModel.fromJson(json),
      );

      if (response.status == 200) {
        final list = response.data ?? [];
        if (mounted) {
          setState(() {
            _formDropdownList = list;
            if (list.length == 1) {
              _selectedForm = list.first;
            }
          });
          if (_selectedForm != null) {
            await _loadFormById(_selectedForm!.punchInOutCustomizeFormID!);
          }
        }
      } else if (response.status == sessionTimeout) {
        if (mounted) SessionExpireAlert().show(context);
      }
    } catch (e) {
      debugPrint("Error loading punch custom form dropdown: $e");
    } finally {
      if (mounted) setState(() => _loadingForms = false);
    }
  }

  Future<void> _loadFormById(String formId) async {
    final connected = await checkConnectivity();
    if (!connected) {
      if (mounted) connectionToast(context);
      return;
    }

    setState(() => _loadingFields = true);

    // Clean up previous controllers
    for (var controller in _quillControllers.values) {
      controller.dispose();
    }
    _quillControllers.clear();
    _quillTextValues.clear();
    for (var controller in _textControllers.values) {
      controller.dispose();
    }
    _textControllers.clear();
    _dropdownValues.clear();
    _radioValues.clear();
    _checkboxValues.clear();
    _fileValues.clear();

    try {
      final url =
          "${AppColors.baseURL}punchInOutCustomize/v1/getByIdPunchInOutCustomizeForm";
      final req = {"punchInOutCustomizeFormID": formId};

      final response = await Network.postRequest<PunchCustomFormModel>(
        url: url,
        body: jsonEncode(req),
        fromJson: (json) => PunchCustomFormModel.fromJson(json),
      );

      if (response.status == 200 && response.data != null) {
        if (mounted) {
          setState(() {
            _formData = response.data;
            for (var field in _formData?.fields ?? []) {
              final fieldId = field.punchInOutCustomizeFieldsID ?? "";
              if (field.inputType == "textarea") {
                _quillControllers[fieldId] = QuillEditorController();
                _quillTextValues[fieldId] = "";
              } else if (field.inputType == "number") {
                _textControllers[fieldId] = TextEditingController();
              } else if (field.inputType == "dropdown") {
                _dropdownValues[fieldId] = null;
              } else if (field.inputType == "radio") {
                _radioValues[fieldId] = null;
              } else if (field.inputType == "checkbox") {
                _checkboxValues[fieldId] = {
                  for (var val in field.values ?? []) val: false,
                };
              } else if (field.inputType == "file") {
                _fileValues[fieldId] = null;
              } else {
                _textControllers[fieldId] = TextEditingController();
              }
            }
          });
        }
      } else if (response.status == sessionTimeout) {
        if (mounted) SessionExpireAlert().show(context);
      }
    } catch (e) {
      debugPrint("Error loading form details: $e");
    } finally {
      if (mounted) setState(() => _loadingFields = false);
    }
  }

  Future<void> _onContinue() async {
    FocusScope.of(context).unfocus();

    if (_selectedPunchAction == null) return;
    final action = _selectedPunchAction!;
    final bool isCustom = _isActionCustomForm(action);

    if (isCustom) {
      // Retrieve HTML string from QuillEditorController for all textareas
      for (var entry in _quillControllers.entries) {
        try {
          final html = await entry.value.getText();
          _quillTextValues[entry.key] = html;
        } catch (_) {
          _quillTextValues[entry.key] = "";
        }
      }

      // In-screen FormState inline validation
      final isValid = _formKey.currentState?.validate() ?? false;
      if (!isValid) {
        if (_autoValidateMode != AutovalidateMode.onUserInteraction) {
          setState(() {
            _autoValidateMode = AutovalidateMode.onUserInteraction;
          });
        }
        return;
      }

      // Inline validation for custom field types
      if (_formData?.fields != null) {
        bool customFieldInvalid = false;
        for (var field in _formData!.fields!) {
          final fieldId = field.punchInOutCustomizeFieldsID ?? "";
          final isRequired = field.isRequired == 1;
          if (!isRequired) continue;

          if (field.inputType == "textarea") {
            final htmlVal = _quillTextValues[fieldId]?.trim() ?? "";
            final plain = stripHtmlTags(htmlVal).trim();
            if (plain.isEmpty) {
              customFieldInvalid = true;
            }
          } else if (field.inputType == "file") {
            if (_fileValues[fieldId] == null) {
              customFieldInvalid = true;
            }
          } else if (field.inputType == "checkbox") {
            final checked =
                (_checkboxValues[fieldId] ?? {}).values.any((v) => v);
            if (!checked) {
              customFieldInvalid = true;
            }
          } else if (field.inputType == "radio") {
            if (_radioValues[fieldId] == null || _radioValues[fieldId]!.isEmpty) {
              customFieldInvalid = true;
            }
          }
        }

        if (customFieldInvalid) {
          setState(() {});
          return;
        }
      }

      if (_selectedForm == null) {
        return;
      }
    }

    final isConnected = await checkConnectivity();
    if (!isConnected) {
      if (mounted) connectionToast(context);
      return;
    }

    final serviceEnabled = await Geolocator.isLocationServiceEnabled();
    if (!serviceEnabled) {
      _isLocationExpired = true;
      _lastLocationReadyTime = null;
      await widget.onRetryLocation();
      return;
    }

    final provider = Provider.of<HomeScreenProvider>(context, listen: false);
    final isLocationStale = _lastLocationReadyTime != null &&
        DateTime.now().difference(_lastLocationReadyTime!).inSeconds > 60;

    if (_isLocationExpired ||
        _isLocationError ||
        isLocationStale ||
        provider.locationError != null ||
        provider.currentPosition == null) {
      _isLocationExpired = false;
      _isLocationError = false;
      _lastLocationReadyTime = null;
      widget.onRetryLocation();
    }

    final dialogResult = await _openConfirmationDialog();
    if (dialogResult == 'timeout') {
      _isLocationExpired = true;
      _lastLocationReadyTime = null;
      if (mounted) {
        Provider.of<HomeScreenProvider>(context, listen: false)
            .resetCurrentPosition();
      }
    } else if (dialogResult == 'error') {
      _isLocationError = true;
      _lastLocationReadyTime = null;
    }
  }

  Future<String?> _openConfirmationDialog() async {
    if (_selectedPunchAction == null) return null;
    final action = _selectedPunchAction!;
    final bool isCustom = _isActionCustomForm(action);
    final bool requireRemark = !isCustom && _isActionRemarkRequired(action);

    _isPunchDialogOpen = true;
    try {
      final result = await showDialog<String>(
        context: context,
        barrierDismissible: false,
        builder: (dialogCtx) => Consumer<HomeScreenProvider>(
          builder: (_, providerValue, __) {
            final isBranchSearching = widget.isSearchingBranchGetter != null
                ? widget.isSearchingBranchGetter!()
                : widget.isSearchingBranch;
            final isReady =
                providerValue.currentPosition != null && !isBranchSearching;
            if (isReady && _lastLocationReadyTime == null) {
              _lastLocationReadyTime = DateTime.now();
            }

            return PunchConfirmationDialog(
              isPunchOut: widget.isPunchOut || action == 'punchOut',
              selfieImage: widget.selfieImage,
              showContinuePunch: false,
              selectedPunchAction: action,
              requireRemark: requireRemark,
              mapWidget: widget.mapWidgetBuilder != null
                  ? widget.mapWidgetBuilder!(providerValue)
                  : widget.mapWidget,
              locationAccuracy: providerValue.currentPosition?.accuracy,
              locationError: providerValue.locationError,
              isSearchingBranch: isBranchSearching,
              isLocationReady: isReady,
              onRefreshLocation: widget.onRefreshLocation,
              onRetryLocation: widget.onRetryLocation,
              onRegisterExpire: (expireCb) {
                _onPunchTimeout = expireCb;
              },
              onConfirm: ({
                required bool newPunchIn,
                required String remark,
                String? attachmentFileName,
                dynamic attachment,
              }) async {
                if (isCustom) {
                  await _executeCustomSubmit(newPunchIn: newPunchIn);
                } else {
                  await _executeStandardSubmit(
                    newPunchIn: newPunchIn,
                    remark: remark,
                    attachmentFileName: attachmentFileName,
                    attachment: attachment,
                  );
                }
              },
            );
          },
        ),
      );
      return result;
    } finally {
      _isPunchDialogOpen = false;
      _onPunchTimeout = null;
    }
  }

  Future<void> _executeCustomSubmit({required bool newPunchIn}) async {
    if (_isSubmitting) return;
    setState(() => _isSubmitting = true);

    try {
      final Map<String, dynamic> collectedValues = {};
      for (var field in _formData?.fields ?? []) {
        final fieldId = field.punchInOutCustomizeFieldsID ?? "";
        if (field.inputType == "textarea") {
          collectedValues[fieldId] = _quillTextValues[fieldId] ?? "";
        } else if (field.inputType == "number" || field.inputType == "text") {
          collectedValues[fieldId] = _textControllers[fieldId]?.text ?? "";
        } else if (field.inputType == "dropdown") {
          collectedValues[fieldId] = _dropdownValues[fieldId] ?? "";
        } else if (field.inputType == "radio") {
          collectedValues[fieldId] = _radioValues[fieldId] ?? "";
        } else if (field.inputType == "checkbox") {
          final selected = (_checkboxValues[fieldId] ?? {})
              .entries
              .where((e) => e.value)
              .map((e) => e.key)
              .toList();
          collectedValues[fieldId] = selected;
        } else if (field.inputType == "file") {
          collectedValues[fieldId] = _fileValues[fieldId]?.fileName ?? "";
        }
      }

      if (widget.onConfirm != null) {
        final result = await widget.onConfirm!(
          formId: _selectedForm!.punchInOutCustomizeFormID!,
          newPunchIn: newPunchIn,
          fields: _formData?.fields ?? [],
          fieldValues: collectedValues,
          fileValues: _fileValues,
        );

        if (result.success) {
          customToast(widget.isPunchOut || _selectedPunchAction == 'punchOut'
              ? "Punched out successfully!"
              : "Punched in successfully!");
          if (mounted) Navigator.pop(context, true);
        } else {
          if (mounted) showPunchErrorDialog(context, result.message);
        }
      } else {
        if (mounted) Navigator.pop(context, collectedValues);
      }
    } finally {
      if (mounted) setState(() => _isSubmitting = false);
    }
  }

  Future<void> _executeStandardSubmit({
    required bool newPunchIn,
    required String remark,
    String? attachmentFileName,
    dynamic attachment,
  }) async {
    if (_isSubmitting) return;
    setState(() => _isSubmitting = true);

    try {
      if (widget.onStandardConfirm != null) {
        final result = await widget.onStandardConfirm!(
          newPunchIn: newPunchIn,
          remark: remark,
          attachmentFileName: attachmentFileName,
          attachment: attachment,
        );

        if (result.success) {
          customToast(widget.isPunchOut || _selectedPunchAction == 'punchOut'
              ? "Punched out successfully!"
              : "Punched in successfully!");
          if (mounted) Navigator.pop(context, true);
        } else {
          if (mounted) showPunchErrorDialog(context, result.message);
        }
      } else {
        if (mounted) Navigator.pop(context, true);
      }
    } finally {
      if (mounted) setState(() => _isSubmitting = false);
    }
  }

  Future<void> _handleBackPress() async {
    if (_isSubmitting) return;
    final shouldPop = await _showDiscardConfirmationDialog();
    if (!mounted) return;
    if (shouldPop) {
      Navigator.pop(context);
    }
  }

  Future<bool> _showDiscardConfirmationDialog() async {
    final result = await showDialog<bool>(
      context: context,
      barrierDismissible: false,
      builder: (ctx) {
        final label = widget.isPunchOut ? 'Punch Out' : 'Punch In';
        return AlertDialog(
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(16),
          ),
          contentPadding: const EdgeInsets.fromLTRB(20, 24, 20, 20),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Container(
                padding: const EdgeInsets.all(14),
                decoration: BoxDecoration(
                  color: Colors.amber.shade50,
                  shape: BoxShape.circle,
                  border: Border.all(color: Colors.amber.shade200, width: 2),
                ),
                child: Icon(
                  Icons.warning_amber_rounded,
                  size: 36,
                  color: Colors.amber.shade800,
                ),
              ),
              const SizedBox(height: 16),
              Text(
                'Cancel $label?',
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontSize: 17,
                  fontWeight: FontWeight.w700,
                  color: Colors.grey[800],
                ),
              ),
              const SizedBox(height: 10),
              Text(
                'Are you sure you want to go back? Any details or attachments you have entered in this form will be discarded, and your attendance punch will not be completed.',
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontSize: 13,
                  color: Colors.grey[600],
                  height: 1.4,
                ),
              ),
              const SizedBox(height: 20),
              Row(
                children: [
                  Expanded(
                    child: OutlinedButton(
                      onPressed: () => Navigator.pop(ctx, false),
                      style: OutlinedButton.styleFrom(
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(10),
                        ),
                        padding: const EdgeInsets.symmetric(vertical: 12),
                        side: BorderSide(color: Colors.grey.shade400),
                      ),
                      child: Text(
                        'Keep Editing',
                        style: TextStyle(
                          color: Colors.grey[800],
                          fontSize: 14,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: ElevatedButton(
                      onPressed: () => Navigator.pop(ctx, true),
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.red.shade600,
                        foregroundColor: Colors.white,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(10),
                        ),
                        padding: const EdgeInsets.symmetric(vertical: 12),
                        elevation: 0,
                      ),
                      child: const Text(
                        'Discard & Exit',
                        style: TextStyle(
                          fontSize: 14,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ],
          ),
        );
      },
    );
    return result ?? false;
  }

  @override
  Widget build(BuildContext context) {
    final title = widget.isPunchOut ? "Punch Out" : "Punch In";

    return PopScope(
      canPop: false,
      onPopInvokedWithResult: (didPop, result) async {
        if (didPop) return;
        await _handleBackPress();
      },
      child: Scaffold(
        backgroundColor: const Color(0xFFF6F8FA),
        appBar: AppBar(
          title: Text(title, style: setAppBarStyle(context)),
          centerTitle: true,
          toolbarHeight:
              responsiveUi().adjustHeight(MediaQuery.of(context).size.height) *
                  0.05,
          iconTheme: setIconThemeStyle(context),
          leading: IconButton(
            icon: const Icon(Icons.arrow_back),
            onPressed: _handleBackPress,
          ),
        ),
        bottomNavigationBar: _buildBottomBar(),
        body: Stack(
          children: [
            SingleChildScrollView(
              keyboardDismissBehavior:
                  ScrollViewKeyboardDismissBehavior.onDrag,
              padding: const EdgeInsets.fromLTRB(8, 12, 8, 32),
              child: Form(
                key: _formKey,
                autovalidateMode: _autoValidateMode,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    if (!widget.isPunchOut &&
                        widget.showContinuePunch) ...[
                      _buildPunchActionCard(),
                      const SizedBox(height: 12),
                    ],
                    if (_selectedPunchAction == null &&
                        !widget.isPunchOut &&
                        widget.showContinuePunch) ...[
                      _buildActionPromptCard(),
                    ],
                    if (_selectedPunchAction != null) ...[
                      if (_isActionCustomForm(_selectedPunchAction!)) ...[
                        if (_loadingForms) ...[
                          const SizedBox(height: 32),
                          const Center(
                              child: CircularProgressIndicator()),
                        ] else ...[
                          _buildFormSelectionCard(),
                          if (_loadingFields) ...[
                            const SizedBox(height: 24),
                            const Center(
                                child: CircularProgressIndicator()),
                          ] else if (_formData != null) ...[
                            const SizedBox(height: 16),
                            _buildCustomFieldsCard(),
                          ],
                        ],
                      ] else ...[
                        _buildStandardPunchCard(),
                      ],
                    ],
                    const SizedBox(height: 24),
                  ],
                ),
              ),
            ),
            if (_isSubmitting)
              Positioned.fill(
                child: AbsorbPointer(
                  absorbing: true,
                  child: Container(
                    color: Colors.black26,
                    child: Center(
                      child: Container(
                        padding: const EdgeInsets.all(20),
                        decoration: BoxDecoration(
                          color: Colors.black54,
                          borderRadius: BorderRadius.circular(10),
                        ),
                        child: const CircularProgressIndicator(
                          valueColor:
                              AlwaysStoppedAnimation<Color>(Colors.white),
                        ),
                      ),
                    ),
                  ),
                ),
              ),
          ],
        ),
      ),
    );
  }

  // ---------------------------------------------------------------------------
  // BOTTOM ACTION BAR WITH CONTINUE BUTTON
  // ---------------------------------------------------------------------------

  Widget _buildBottomBar() {
    if (_selectedPunchAction == null) {
      return const SizedBox.shrink();
    }

    final bool isCustom = _isActionCustomForm(_selectedPunchAction!);
    if (isCustom) {
      if (_loadingForms || _formData == null) {
        return const SizedBox.shrink();
      }
    }

    final bool canContinue = !_isSubmitting && !_loadingFields;

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 12),
      decoration: BoxDecoration(
        color: Colors.white,
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.06),
            blurRadius: 10,
            offset: const Offset(0, -4),
          ),
        ],
      ),
      child: SafeArea(
        top: false,
        child: Row(
          children: [
            Expanded(
              child: KElevatedBtn(
                onPressed: canContinue ? _onContinue : null,
                btnText: 'Continue',
              ),
            ),
          ],
        ),
      ),
    );
  }


  // ---------------------------------------------------------------------------
  // PUNCH ACTION SELECTION CARD (New Punch In vs Continued Punch In)
  // ---------------------------------------------------------------------------

  Widget _buildPunchActionCard() {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.04),
            blurRadius: 10,
            offset: const Offset(0, 2),
          ),
        ],
        border: Border.all(color: Colors.grey.shade200),
      ),
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Container(
                padding: const EdgeInsets.all(8),
                decoration: BoxDecoration(
                  color: AppColors.primaryColor.withValues(alpha: 0.12),
                  borderRadius: BorderRadius.circular(10),
                ),
                child: const Icon(
                  Icons.touch_app_outlined,
                  size: 20,
                  color: AppColors.primaryColor,
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      "Punch In Type *",
                      style: setTitleStyle(context).copyWith(
                        fontWeight: FontWeight.w700,
                        fontSize: 15,
                        color: Colors.black87,
                      ),
                    ),
                    const SizedBox(height: 2),
                    Text(
                      "Select whether to record a new or continued punch in",
                      style: TextStyle(
                        fontSize: 12,
                        color: Colors.grey.shade600,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
          const SizedBox(height: 16),
          Row(
            children: [
              Expanded(
                child: _buildActionOptionButton(
                  title: "New Punch In",
                  action: "punchIn",
                  icon: Icons.login_rounded,
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: _buildActionOptionButton(
                  title: "Continued Punch In",
                  action: "continuePunchIn",
                  icon: Icons.replay_rounded,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildActionOptionButton({
    required String title,
    required String action,
    required IconData icon,
  }) {
    final isSelected = _selectedPunchAction == action;
    return Material(
      color: Colors.transparent,
      child: InkWell(
        onTap: _isSubmitting ? null : () => _onSelectPunchAction(action),
        borderRadius: BorderRadius.circular(12),
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 200),
          padding: const EdgeInsets.symmetric(vertical: 14, horizontal: 8),
          decoration: BoxDecoration(
            color: isSelected
                ? AppColors.primaryColor.withValues(alpha: 0.08)
                : Colors.grey.shade50,
            borderRadius: BorderRadius.circular(12),
            border: Border.all(
              color:
                  isSelected ? AppColors.primaryColor : Colors.grey.shade300,
              width: isSelected ? 1.8 : 1.0,
            ),
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Icon(
                icon,
                size: 24,
                color:
                    isSelected ? AppColors.primaryColor : Colors.grey.shade600,
              ),
              const SizedBox(height: 8),
              Text(
                title,
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontSize: 13,
                  fontWeight:
                      isSelected ? FontWeight.w700 : FontWeight.w500,
                  color: isSelected
                      ? AppColors.primaryColor
                      : Colors.grey.shade800,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildActionPromptCard() {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.04),
            blurRadius: 10,
            offset: const Offset(0, 2),
          ),
        ],
        border: Border.all(color: Colors.grey.shade200),
      ),
      padding: const EdgeInsets.all(20),
      child: Row(
        children: [
          Container(
            padding: const EdgeInsets.all(10),
            decoration: BoxDecoration(
              color: AppColors.primaryColor.withValues(alpha: 0.1),
              shape: BoxShape.circle,
            ),
            child: const Icon(
              Icons.touch_app_outlined,
              size: 24,
              color: AppColors.primaryColor,
            ),
          ),
          const SizedBox(width: 14),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  "Choose Punch Option",
                  style: setTitleStyle(context).copyWith(
                    fontWeight: FontWeight.w700,
                    fontSize: 15,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  "Please select either 'New Punch In' or 'Continued Punch In' above to proceed.",
                  style: TextStyle(
                    fontSize: 12,
                    color: Colors.grey.shade600,
                    height: 1.4,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildStandardPunchCard() {
    if (_selectedPunchAction == null) return const SizedBox.shrink();
    final action = _selectedPunchAction!;
    final isContinue = action == "continuePunchIn";
    final isOut = action == "punchOut" || widget.isPunchOut;
    final title = isOut
        ? "Punch Out"
        : (isContinue ? "Continued Punch In" : "New Punch In");
    final isRemark = _isActionRemarkRequired(action);

    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.04),
            blurRadius: 10,
            offset: const Offset(0, 2),
          ),
        ],
        border: Border.all(color: Colors.grey.shade200),
      ),
      padding: const EdgeInsets.all(20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Container(
                padding: const EdgeInsets.all(10),
                decoration: BoxDecoration(
                  color: isRemark
                      ? Colors.amber.shade50
                      : Colors.green.shade50,
                  shape: BoxShape.circle,
                  border: Border.all(
                    color: isRemark
                        ? Colors.amber.shade200
                        : Colors.green.shade200,
                  ),
                ),
                child: Icon(
                  isRemark
                      ? Icons.edit_note_rounded
                      : Icons.check_circle_outline_rounded,
                  size: 26,
                  color: isRemark
                      ? Colors.amber.shade800
                      : Colors.green.shade700,
                ),
              ),
              const SizedBox(width: 14),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      title,
                      style: setTitleStyle(context).copyWith(
                        fontWeight: FontWeight.w700,
                        fontSize: 16,
                      ),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      isRemark
                          ? "Remark & Confirmation"
                          : "Location Confirmation",
                      style: TextStyle(
                        fontSize: 12,
                        fontWeight: FontWeight.w500,
                        color: Colors.grey.shade600,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
          const SizedBox(height: 16),
          Divider(color: Colors.grey.shade200, height: 1),
          const SizedBox(height: 14),
          Text(
            isRemark
                ? "Tap 'Continue' below to open the confirmation dialog, enter your remark, and confirm your punch."
                : "Tap 'Continue' below to verify your GPS location and confirm your punch.",
            style: TextStyle(
              fontSize: 13,
              color: Colors.grey.shade700,
              height: 1.45,
            ),
          ),
        ],
      ),
    );
  }

  // ---------------------------------------------------------------------------
  // FORM SELECTION CARD (USING KDropdown)
  // ---------------------------------------------------------------------------

  Widget _buildFormSelectionCard() {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.04),
            blurRadius: 10,
            offset: const Offset(0, 2),
          ),
        ],
        border: Border.all(color: Colors.grey.shade200),
      ),
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Container(
                padding: const EdgeInsets.all(8),
                decoration: BoxDecoration(
                  color: AppColors.primaryColor.withValues(alpha: 0.12),
                  borderRadius: BorderRadius.circular(10),
                ),
                child: const Icon(
                  Icons.assignment_outlined,
                  size: 20,
                  color: AppColors.primaryColor,
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      "Customize Form",
                      style: setTitleStyle(context).copyWith(
                        fontWeight: FontWeight.w700,
                        fontSize: 15,
                        color: Colors.black87,
                      ),
                    ),
                    const SizedBox(height: 2),
                    Text(
                      "Select a form to fill required fields",
                      style: TextStyle(
                        fontSize: 12,
                        color: Colors.grey.shade600,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
          const SizedBox(height: 16),
          KDropdown<PunchInOutCustomizeDropdownData>(
            selectedItem: _selectedForm,
            items: _formDropdownList,
            label: "Select Customize Form *",
            labelStyle: setTitleStyle(context).copyWith(
              color: Colors.grey.shade700,
              fontWeight: FontWeight.w500,
            ),
            textStyle: setTeamTextStyle(context).copyWith(
              color: Colors.black87,
            ),
            enableSearch: false,
            itemAsString: (item) => item.name ?? "",
            validator: (value) {
              if (value == null) {
                return "This field is required";
              }
              return null;
            },
            onChanged: (value) async {
              if (value != null && value != _selectedForm) {
                setState(() {
                  _selectedForm = value;
                  _clearFieldData();
                });
                await _loadFormById(value.punchInOutCustomizeFormID!);
              }
            },
          ),
        ],
      ),
    );
  }

  // ---------------------------------------------------------------------------
  // CUSTOM FIELDS CARD
  // ---------------------------------------------------------------------------

  Widget _buildCustomFieldsCard() {
    final formName = _formData?.name ?? _selectedForm?.name ?? "Customized";
    final fields = _formData?.fields ?? [];

    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.04),
            blurRadius: 10,
            offset: const Offset(0, 2),
          ),
        ],
        border: Border.all(color: Colors.grey.shade200),
      ),
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Container(
                padding: const EdgeInsets.all(6),
                decoration: BoxDecoration(
                  color: AppColors.primaryColor.withValues(alpha: 0.12),
                  borderRadius: BorderRadius.circular(8),
                ),
                child: const Icon(
                  Icons.edit_note_rounded,
                  size: 18,
                  color: AppColors.primaryColor,
                ),
              ),
              const SizedBox(width: 10),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      "$formName Form",
                      style: setTitleStyle(context).copyWith(
                        fontWeight: FontWeight.w700,
                        fontSize: 13,
                        color: Colors.black87,
                      ),
                    ),
                    const SizedBox(height: 2),
                    Text(
                      "${fields.length} field${fields.length == 1 ? '' : 's'} to complete",
                      style: TextStyle(
                        fontSize: 11,
                        color: Colors.grey.shade600,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
          const SizedBox(height: 12),
          const Divider(height: 1, thickness: 1, color: Color(0xFFEEEEEE)),
          const SizedBox(height: 12),
          _buildCustomFields(),
        ],
      ),
    );
  }

  Widget _buildCustomFields() {
    final fields = _formData?.fields ?? [];
    if (fields.isEmpty) {
      return Padding(
        padding: const EdgeInsets.symmetric(vertical: 16),
        child: Center(
          child: Text(
            "No customized fields available for this form.",
            style: TextStyle(color: Colors.grey.shade600, fontSize: 13),
          ),
        ),
      );
    }

    return ListView.separated(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      itemCount: fields.length,
      separatorBuilder: (_, __) => const SizedBox(height: 14),
      itemBuilder: (context, index) {
        final field = fields[index];
        final indexLabel = "${field.index ?? (index + 1)}";
        return _buildFieldWidget(field, indexLabel);
      },
    );
  }

  Widget _buildFieldHeader(String indexLabel, String labelText, bool isReq) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 6),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 5, vertical: 1.5),
            decoration: BoxDecoration(
              color: AppColors.primaryColor.withValues(alpha: 0.12),
              borderRadius: BorderRadius.circular(4),
            ),
            child: Text(
              indexLabel,
              style: const TextStyle(
                fontSize: 10,
                fontWeight: FontWeight.w700,
                color: AppColors.primaryColor,
              ),
            ),
          ),
          const SizedBox(width: 6),
          Flexible(
            child: Text.rich(
              TextSpan(
                text: labelText,
                style: setTitleStyle(context).copyWith(
                  fontWeight: FontWeight.w600,
                  fontSize: 12.5,
                  color: Colors.black87,
                ),
                children: [
                  if (isReq)
                    const TextSpan(
                      text: " *",
                      style: TextStyle(
                        color: Colors.red,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildFieldWidget(PunchCustomFormField field, String indexLabel) {
    switch (field.inputType) {
      case "textarea":
        return _buildTextareaField(field, indexLabel);
      case "dropdown":
        return _buildDropdownField(field, indexLabel);
      case "radio":
        return _buildRadioField(field, indexLabel);
      case "checkbox":
        return _buildCheckboxField(field, indexLabel);
      case "file":
        return _buildFileField(field, indexLabel);
      case "number":
        return _buildNumberField(field, indexLabel);
      default:
        return _buildDefaultTextField(field, indexLabel);
    }
  }

  // 1. Text Area with Flutter Quill
  Widget _buildTextareaField(PunchCustomFormField field, String indexLabel) {
    final fieldId = field.punchInOutCustomizeFieldsID ?? "";
    final qController = _quillControllers[fieldId];
    final isReq = field.isRequired == true;

    return FormField<String>(
      autovalidateMode: _autoValidateMode,
      initialValue: _quillTextValues[fieldId],
      validator: (val) {
        if (isReq) {
          final text = (val != null && val.isNotEmpty)
              ? val
              : (_quillTextValues[fieldId] ?? "");
          final plain = stripHtmlTags(text).trim();
          if (plain.isEmpty) {
            return "This field is required";
          }
        }
        return null;
      },
      builder: (formFieldState) {
        return Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _buildFieldHeader(indexLabel, field.fieldLabel ?? "Text Area", isReq),
            if (qController != null)
              Container(
                clipBehavior: Clip.antiAlias,
                decoration: BoxDecoration(
                  color: Colors.white,
                  border: Border.all(
                    color: formFieldState.hasError
                        ? Colors.red
                        : Colors.grey.shade300,
                    width: 1.2,
                  ),
                  borderRadius: BorderRadius.circular(12),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withValues(alpha: 0.02),
                      blurRadius: 4,
                      offset: const Offset(0, 1),
                    ),
                  ],
                ),
                child: Column(
                  children: [
                    ToolBar(
                      toolBarColor: Colors.grey.shade100,
                      activeIconColor: AppColors.primaryColor,
                      direction: Axis.horizontal,
                      padding: const EdgeInsets.all(8),
                      iconSize: 20,
                      controller: qController,
                    ),
                    const Divider(
                      height: 1,
                      thickness: 1,
                      color: Color(0xFFEEEEEE),
                    ),
                    QuillHtmlEditor(
                      inputAction: InputAction.newline,
                      controller: qController,
                      isEnabled: true,
                      minHeight: 120,
                      backgroundColor: Colors.white,
                      hintTextAlign: TextAlign.start,
                      padding: const EdgeInsets.only(left: 10, top: 5),
                      hintTextPadding: EdgeInsets.zero,
                      onTextChanged: (text) {
                        _quillTextValues[fieldId] = text;
                        formFieldState.didChange(text);
                      },
                      ensureVisible: false,
                      autoFocus: false,
                    ),
                  ],
                ),
              ),
            if (formFieldState.hasError)
              Padding(
                padding: const EdgeInsets.only(top: 6, left: 4),
                child: Text(
                  formFieldState.errorText!,
                  style: setErrorTextStyle(context),
                ),
              ),
          ],
        );
      },
    );
  }

  // 2. Dropdown Field (Using KDropdown)
  Widget _buildDropdownField(PunchCustomFormField field, String indexLabel) {
    final fieldId = field.punchInOutCustomizeFieldsID ?? "";
    final isReq = field.isRequired == true;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _buildFieldHeader(indexLabel, field.fieldLabel ?? "Dropdown", isReq),
        KDropdown<String>(
          selectedItem: _dropdownValues[fieldId],
          items: field.values ?? [],
          label: field.fieldLabel ?? "Select Option",
          labelStyle: setTitleStyle(context).copyWith(
            color: Colors.grey.shade700,
            fontWeight: FontWeight.w500,
          ),
          textStyle: setTeamTextStyle(context).copyWith(
            color: Colors.black87,
          ),
          enableSearch: false,
          itemAsString: (val) => val,
          validator: (value) {
            if (isReq && (value == null || value.trim().isEmpty)) {
              return "This field is required";
            }
            return null;
          },
          onChanged: (val) {
            setState(() => _dropdownValues[fieldId] = val);
          },
        ),
      ],
    );
  }

  // 3. Radio Field
  Widget _buildRadioField(PunchCustomFormField field, String indexLabel) {
    final fieldId = field.punchInOutCustomizeFieldsID ?? "";
    final isReq = field.isRequired == true;

    return FormField<String>(
      autovalidateMode: _autoValidateMode,
      validator: (val) {
        final current = (val != null && val.isNotEmpty)
            ? val
            : _radioValues[fieldId];
        if (isReq && (current == null || current.isEmpty)) {
          return "Please select an option";
        }
        return null;
      },
      builder: (formFieldState) {
        return Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _buildFieldHeader(indexLabel, field.fieldLabel ?? "Radio", isReq),
            Container(
              decoration: BoxDecoration(
                color: const Color(0xFFFAFAFA),
                borderRadius: BorderRadius.circular(12),
                border: Border.all(
                  color: formFieldState.hasError
                      ? Colors.red
                      : Colors.grey.shade300,
                  width: 1.2,
                ),
              ),
              padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 6),
              child: Column(
                children: (field.values ?? []).map((opt) {
                  final isSelected = _radioValues[fieldId] == opt;
                  return InkWell(
                    onTap: () {
                      setState(() => _radioValues[fieldId] = opt);
                      formFieldState.didChange(opt);
                    },
                    borderRadius: BorderRadius.circular(8),
                    child: Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 8,
                        vertical: 4,
                      ),
                      margin: const EdgeInsets.symmetric(vertical: 2),
                      decoration: BoxDecoration(
                        color: isSelected
                            ? AppColors.primaryColor.withValues(alpha: 0.08)
                            : Colors.transparent,
                        borderRadius: BorderRadius.circular(8),
                      ),
                      child: Row(
                        children: [
                          Radio<String>(
                            value: opt,
                            groupValue: _radioValues[fieldId],
                            activeColor: AppColors.primaryColor,
                            materialTapTargetSize:
                                MaterialTapTargetSize.shrinkWrap,
                            onChanged: (val) {
                              setState(() => _radioValues[fieldId] = val);
                              formFieldState.didChange(val);
                            },
                          ),
                          const SizedBox(width: 6),
                          Flexible(
                            child: Text(
                              opt,
                              style: setTitleStyle(context).copyWith(
                                fontWeight: isSelected
                                    ? FontWeight.w600
                                    : FontWeight.normal,
                                color: Colors.black87,
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  );
                }).toList(),
              ),
            ),
            if (formFieldState.hasError)
              Padding(
                padding: const EdgeInsets.only(top: 6, left: 4),
                child: Text(
                  formFieldState.errorText!,
                  style: setErrorTextStyle(context),
                ),
              ),
          ],
        );
      },
    );
  }

  // 4. Checkbox Field
  Widget _buildCheckboxField(PunchCustomFormField field, String indexLabel) {
    final fieldId = field.punchInOutCustomizeFieldsID ?? "";
    final isReq = field.isRequired == true;
    final map = _checkboxValues[fieldId] ?? {};

    return FormField<bool>(
      autovalidateMode: _autoValidateMode,
      validator: (_) {
        if (isReq) {
          final anySelected = map.values.any((selected) => selected == true);
          if (!anySelected) {
            return "Please select at least one option";
          }
        }
        return null;
      },
      builder: (formFieldState) {
        return Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _buildFieldHeader(indexLabel, field.fieldLabel ?? "Check Box", isReq),
            Container(
              decoration: BoxDecoration(
                color: const Color(0xFFFAFAFA),
                borderRadius: BorderRadius.circular(12),
                border: Border.all(
                  color: formFieldState.hasError
                      ? Colors.red
                      : Colors.grey.shade300,
                  width: 1.2,
                ),
              ),
              padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 6),
              child: Column(
                children: (field.values ?? []).map((opt) {
                  final isChecked = map[opt] ?? false;
                  return InkWell(
                    onTap: () {
                      setState(() {
                        map[opt] = !isChecked;
                      });
                      formFieldState.didChange(!isChecked);
                    },
                    borderRadius: BorderRadius.circular(8),
                    child: Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 8,
                        vertical: 4,
                      ),
                      margin: const EdgeInsets.symmetric(vertical: 2),
                      decoration: BoxDecoration(
                        color: isChecked
                            ? AppColors.primaryColor.withValues(alpha: 0.08)
                            : Colors.transparent,
                        borderRadius: BorderRadius.circular(8),
                      ),
                      child: Row(
                        children: [
                          Checkbox(
                            value: isChecked,
                            activeColor: AppColors.primaryColor,
                            materialTapTargetSize:
                                MaterialTapTargetSize.shrinkWrap,
                            onChanged: (val) {
                              setState(() {
                                map[opt] = val ?? false;
                              });
                              formFieldState.didChange(val);
                            },
                          ),
                          const SizedBox(width: 6),
                          Flexible(
                            child: Text(
                              opt,
                              style: setTitleStyle(context).copyWith(
                                fontWeight: isChecked
                                    ? FontWeight.w600
                                    : FontWeight.normal,
                                color: Colors.black87,
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  );
                }).toList(),
              ),
            ),
            if (formFieldState.hasError)
              Padding(
                padding: const EdgeInsets.only(top: 6, left: 4),
                child: Text(
                  formFieldState.errorText!,
                  style: setErrorTextStyle(context),
                ),
              ),
          ],
        );
      },
    );
  }

  // 5. File Picker Field
  Widget _buildFileField(PunchCustomFormField field, String indexLabel) {
    final fieldId = field.punchInOutCustomizeFieldsID ?? "";
    final isReq = field.isRequired == true;
    final pickedResult = _fileValues[fieldId];

    return FormField<PickedFileResult?>(
      autovalidateMode: _autoValidateMode,
      validator: (val) {
        final current = val ?? _fileValues[fieldId];
        if (isReq && current == null) {
          return "File is required";
        }
        return null;
      },
      builder: (formFieldState) {
        return Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _buildFieldHeader(indexLabel, field.fieldLabel ?? "File Upload", isReq),
            InkWell(
              onTap: () {
                FilePickerWidget.show(
                  context: context,
                  allowedExtensions: const [
                    'jpeg',
                    'jpg',
                    'png',
                    'pdf',
                    'doc',
                    'xlsx',
                    'docx'
                  ],
                  onFilePicked: (result) {
                    setState(() {
                      _fileValues[fieldId] = result;
                    });
                    formFieldState.didChange(result);
                  },
                );
              },
              borderRadius: BorderRadius.circular(12),
              child: Container(
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  color: pickedResult != null
                      ? Colors.white
                      : const Color(0xFFFAFAFA),
                  borderRadius: BorderRadius.circular(12),
                  border: Border.all(
                    color: formFieldState.hasError
                        ? Colors.red
                        : (pickedResult != null
                            ? AppColors.primaryColor
                            : Colors.grey.shade300),
                    width: 1.2,
                  ),
                ),
                child: Row(
                  children: [
                    Container(
                      padding: const EdgeInsets.all(10),
                      decoration: BoxDecoration(
                        color: AppColors.primaryColor.withValues(alpha: 0.12),
                        borderRadius: BorderRadius.circular(10),
                      ),
                      child: Icon(
                        pickedResult != null
                            ? Icons.insert_drive_file_rounded
                            : Icons.cloud_upload_outlined,
                        color: AppColors.primaryColor,
                        size: 24,
                      ),
                    ),
                    const SizedBox(width: 14),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            pickedResult != null
                                ? pickedResult.fileName
                                : "Choose file to upload",
                            style: setTitleStyle(context).copyWith(
                              fontWeight: pickedResult != null
                                  ? FontWeight.w600
                                  : FontWeight.normal,
                              color: pickedResult != null
                                  ? Colors.black87
                                  : Colors.grey.shade700,
                            ),
                          ),
                          const SizedBox(height: 3),
                          Text(
                            pickedResult != null
                                ? "Tap to change file"
                                : "JPEG, JPG, PNG, PDF, DOC, XLSX, DOCX",
                            style: TextStyle(
                              fontSize: 11,
                              color: Colors.grey.shade500,
                            ),
                          ),
                        ],
                      ),
                    ),
                    if (pickedResult != null)
                      IconButton(
                        constraints: const BoxConstraints(),
                        padding: const EdgeInsets.all(4),
                        icon: const Icon(Icons.close_rounded,
                            size: 20, color: Colors.grey),
                        onPressed: () {
                          setState(() => _fileValues[fieldId] = null);
                          formFieldState.didChange(null);
                        },
                      )
                    else
                      Icon(
                        Icons.chevron_right_rounded,
                        color: Colors.grey.shade400,
                      ),
                  ],
                ),
              ),
            ),
            if (formFieldState.hasError)
              Padding(
                padding: const EdgeInsets.only(top: 6, left: 4),
                child: Text(
                  formFieldState.errorText!,
                  style: setErrorTextStyle(context),
                ),
              ),
          ],
        );
      },
    );
  }

  // 6. Number Field
  Widget _buildNumberField(PunchCustomFormField field, String indexLabel) {
    final fieldId = field.punchInOutCustomizeFieldsID ?? "";
    final isReq = field.isRequired == true;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _buildFieldHeader(indexLabel, field.fieldLabel ?? "Number", isReq),
        KFormField(
          controller: _textControllers[fieldId],
          inputType: TextInputType.number,
          inputFormatters: [FilteringTextInputFormatter.digitsOnly],
          hint: "Enter ${field.fieldLabel ?? 'number'}",
          style: setTitleStyle(context).copyWith(color: Colors.black87),
          validator: (val) {
            if (isReq && (val == null || val.trim().isEmpty)) {
              return "This field is required";
            }
            return null;
          },
        ),
      ],
    );
  }

  // Fallback Text Field
  Widget _buildDefaultTextField(PunchCustomFormField field, String indexLabel) {
    final fieldId = field.punchInOutCustomizeFieldsID ?? "";
    final isReq = field.isRequired == true;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _buildFieldHeader(indexLabel, field.fieldLabel ?? "Field", isReq),
        KFormField(
          controller: _textControllers[fieldId],
          hint: "Enter ${field.fieldLabel ?? 'text'}",
          style: setTitleStyle(context).copyWith(color: Colors.black87),
          validator: (val) {
            if (isReq && (val == null || val.trim().isEmpty)) {
              return "This field is required";
            }
            return null;
          },
        ),
      ],
    );
  }
}
