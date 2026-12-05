import 'dart:async';
import 'dart:io';

import 'package:flutter/material.dart';
import 'package:hrms/base/app_colors.dart';
import 'package:hrms/base/common_ui_methods.dart';
import 'package:hrms/custom_widgets/custom_elevated_btn.dart';
import 'package:hrms/custom_widgets/custom_form_field.dart';
import 'package:hrms/custom_widgets/map_file_components/punch_attachment_field.dart';
import 'package:lottie/lottie.dart' as le;

/// A self-contained dialog that handles the punch confirmation flow for both
/// punch-in and punch-out. Replaces the two 600-line methods that were
/// identical except for label text.
///
/// The parent [_MapScreenState] passes in pre-wired callbacks; this widget
/// owns only its own local UI state (countdown, form, attachment).
class PunchConfirmationDialog extends StatefulWidget {
  /// true → Punch Out, false → Punch In
  final bool isPunchOut;

  /// Selfie image captured before opening the dialog (null if not required)
  final File? selfieImage;

  /// Whether to show the "Continued Punch In" button
  final bool showContinuePunch;

  /// Specific punch action selected beforehand ("punchIn", "continuePunchIn", "punchOut").
  /// If provided, only this specific punch action button is shown.
  final String? selectedPunchAction;

  /// Whether a remark is mandatory
  final bool requireRemark;

  /// Whether remark is required specifically for New Punch In (null = fallback to requireRemark)
  final bool? requireRemarkForNewPunchIn;

  /// Whether remark is required specifically for Continued Punch In (null = fallback to requireRemark)
  final bool? requireRemarkForContinuePunchIn;

  /// The map widget to embed (getMap(providerValue) from the parent)
  final Widget mapWidget;

  /// GPS accuracy in metres (null while fetching)
  final double? locationAccuracy;

  /// Non-null when the location fetch failed
  final String? locationError;

  /// true while still searching for the nearest branch
  final bool isSearchingBranch;

  /// true when position + map are both ready (timer should start)
  final bool isLocationReady;

  /// Called when user taps "Refresh GPS" on the map overlay
  final Future<void> Function() onRefreshLocation;

  /// Called when user taps "Try Again" on the error state
  final Future<void> Function() onRetryLocation;

  /// Called when user confirms any punch variant.
  /// [newPunchIn] true = New Punch In, false = Continued Punch In.
  final Future<void> Function({
    required bool newPunchIn,
    required String remark,
    String? attachmentFileName,
    dynamic attachment,
  }) onConfirm;
  final void Function(VoidCallback expireCallback)? onRegisterExpire;

  const PunchConfirmationDialog({
    Key? key,
    required this.isPunchOut,
    required this.selfieImage,
    required this.showContinuePunch,
    this.selectedPunchAction,
    required this.requireRemark,
    this.requireRemarkForNewPunchIn,
    this.requireRemarkForContinuePunchIn,
    required this.mapWidget,
    required this.locationAccuracy,
    required this.locationError,
    required this.isSearchingBranch,
    required this.isLocationReady,
    required this.onRefreshLocation,
    required this.onRetryLocation,
    required this.onConfirm,
    this.onRegisterExpire,
  }) : super(key: key);

  @override
  State<PunchConfirmationDialog> createState() =>
      _PunchConfirmationDialogState();
}

class _PunchConfirmationDialogState extends State<PunchConfirmationDialog>
    with WidgetsBindingObserver {
  // ── Countdown ────────────────────────────────────────────────────────────
  Timer? _timer;
  int _countdown = 60;
  bool _timerExpired = false;
  DateTime? _backgroundedAt;

  // ── Map loader ───────────────────────────────────────────────────────────
  bool _isRefreshing = false;

  // ── Remark form ──────────────────────────────────────────────────────────
  final _remarkController = TextEditingController();
  final _remarkFormKey = GlobalKey<FormState>();

  // ── Attachment ───────────────────────────────────────────────────────────
  String? _attachmentFileName;
  dynamic _attachment;

  // ── Submit guard ─────────────────────────────────────────────────────────
  bool _isSubmitted = false;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addObserver(this);
    widget.onRegisterExpire?.call(_expireDialog);
  }

  @override
  void dispose() {
    WidgetsBinding.instance.removeObserver(this);
    _timer?.cancel();
    _remarkController.dispose();
    super.dispose();
  }

  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    if (Platform.isIOS) {
      if (state == AppLifecycleState.paused ||
          state == AppLifecycleState.hidden) {
        _backgroundedAt = DateTime.now();
        _expireDialog();
      } else if (state == AppLifecycleState.resumed) {
        if (_backgroundedAt != null) {
          _expireDialog();
          _backgroundedAt = null;
        } else if (_timerExpired && mounted) {
          setState(() {});
        }
      }
    }
  }

  void _expireDialog() {
    if (!_isSubmitted && !_timerExpired) {
      _timer?.cancel();
      if (mounted) {
        setState(() {
          _timerExpired = true;
        });
      } else {
        _timerExpired = true;
      }
    }
  }

  @override
  void didUpdateWidget(PunchConfirmationDialog old) {
    super.didUpdateWidget(old);
    widget.onRegisterExpire?.call(_expireDialog);
    // Start the countdown the moment location becomes ready
    if (widget.isLocationReady && _timer == null && !_timerExpired) {
      _startCountdown();
    }
  }

  void _startCountdown() {
    _timer = Timer.periodic(const Duration(seconds: 1), (_) {
      if (!mounted) return;
      if (_countdown <= 1) {
        _timer?.cancel();
        setState(() => _timerExpired = true);
      } else {
        setState(() => _countdown--);
      }
    });
  }

  bool get _showTimer =>
      _timer != null && _timer!.isActive && !_timerExpired;

  bool get _shouldShowRemarkField =>
      widget.requireRemark ||
      (widget.requireRemarkForNewPunchIn ?? false) ||
      (widget.requireRemarkForContinuePunchIn ?? false);

  void _submit({required bool newPunchIn}) {
    if (_isSubmitted) return;
    final bool isRemarkRequired = newPunchIn
        ? (widget.requireRemarkForNewPunchIn ?? widget.requireRemark)
        : (widget.requireRemarkForContinuePunchIn ?? widget.requireRemark);

    if (isRemarkRequired) {
      final valid = _remarkFormKey.currentState?.validate() ?? false;
      if (!valid) return;
    }
    _isSubmitted = true;
    _timer?.cancel();
    Navigator.pop(context);

    widget.onConfirm(
      newPunchIn: newPunchIn,
      remark: _remarkController.text,
      attachmentFileName: _attachmentFileName,
      attachment: _attachment,
    );
  }

  // ── Build ─────────────────────────────────────────────────────────────────

  @override
  Widget build(BuildContext context) {
    // Start timer if location is already ready when dialog first builds
    if (widget.isLocationReady && _timer == null && !_timerExpired) {
      _startCountdown();
    }

    return PopScope(
      canPop: false,
      child: AlertDialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
        contentPadding: const EdgeInsets.fromLTRB(20, 20, 20, 16),
        content: SingleChildScrollView(
          keyboardDismissBehavior: ScrollViewKeyboardDismissBehavior.onDrag,
          child: Stack(
            clipBehavior: Clip.none,
            children: [
              _buildBody(),
              if (_showTimer) _buildCountdownBadge(),
            ],
          ),
        ),
        actionsPadding: const EdgeInsets.fromLTRB(16, 0, 16, 12),
        actions: _buildActions(),
      ),
    );
  }

  // ── Body states ───────────────────────────────────────────────────────────

  Widget _buildBody() {
    if (_timerExpired) return _buildTimeoutState();
    if (!widget.isLocationReady) {
      return widget.locationError != null
          ? _buildErrorState()
          : _buildFetchingState();
    }
    return _buildConfirmState();
  }

  // 1. Timer expired
  Widget _buildTimeoutState() {
    final String label;
    final String action;
    if (widget.isPunchOut || widget.selectedPunchAction == 'punchOut') {
      label = 'punch-out';
      action = 'punching out';
    } else if (widget.selectedPunchAction == 'continuePunchIn') {
      label = 'continued punch-in';
      action = 'punching in';
    } else {
      label = 'punch-in';
      action = 'punching in';
    }
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        const SizedBox(height: 10),
        Container(
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(
            color: Colors.amber.shade50,
            shape: BoxShape.circle,
            border: Border.all(color: Colors.amber.shade100, width: 2),
          ),
          child: Icon(Icons.timer_outlined,
              size: 40, color: Colors.amber.shade700),
        ),
        const SizedBox(height: 16),
        Text('Time Expired',
            style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.w700,
                color: Colors.grey[800])),
        const SizedBox(height: 10),
        Text(
          'The allowed time for $label has ended. Please retry $action.',
          textAlign: TextAlign.center,
          style: TextStyle(fontSize: 14, color: Colors.grey[600], height: 1.4),
        ),
        const SizedBox(height: 24),
        SizedBox(
          width: double.infinity,
          child: ElevatedButton(
            onPressed: () => Navigator.pop(context, 'timeout'),
            style: ElevatedButton.styleFrom(
              backgroundColor: AppColors.primaryColor,
              shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(10)),
              padding: const EdgeInsets.symmetric(vertical: 12),
              elevation: 0,
            ),
            child: const Text('Close',
                style: TextStyle(
                    color: Colors.white,
                    fontSize: 15,
                    fontWeight: FontWeight.w600)),
          ),
        ),
      ],
    );
  }

  // 2. Location error
  Widget _buildErrorState() {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        Align(
          alignment: Alignment.centerRight,
          child: IconButton(
            constraints: const BoxConstraints(),
            padding: EdgeInsets.zero,
            icon: const Icon(Icons.close, color: Colors.grey),
            onPressed: () => Navigator.pop(context, 'error'),
          ),
        ),
        Container(
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(
            color: Colors.red.shade50,
            shape: BoxShape.circle,
            border: Border.all(color: Colors.red.shade100, width: 2),
          ),
          child: Icon(Icons.location_off_rounded,
              size: 40, color: Colors.red.shade600),
        ),
        const SizedBox(height: 16),
        Text('Location Unavailable',
            style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.w700,
                color: Colors.grey[800])),
        const SizedBox(height: 10),
        Text(
          widget.locationError ?? 'Unable to fetch location. Please try again.',
          textAlign: TextAlign.center,
          style: TextStyle(fontSize: 14, color: Colors.grey[600], height: 1.4),
        ),
        const SizedBox(height: 24),
        SizedBox(
          width: double.infinity,
          child: ElevatedButton.icon(
            icon: const Icon(Icons.refresh_rounded, color: Colors.white, size: 18),
            label: const Text('Try Again',
                style: TextStyle(
                    color: Colors.white,
                    fontSize: 15,
                    fontWeight: FontWeight.w600)),
            style: ElevatedButton.styleFrom(
              backgroundColor: AppColors.primaryColor,
              shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(10)),
              padding: const EdgeInsets.symmetric(vertical: 12),
              elevation: 0,
            ),
            onPressed: widget.onRetryLocation,
          ),
        ),
      ],
    );
  }

  // 3. Fetching GPS
  Widget _buildFetchingState() {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Expanded(
              child: Text(
                'Fetching user\'s current location',
                style: TextStyle(
                    fontWeight: FontWeight.w600,
                    fontSize: 15,
                    color: Colors.grey[800]),
              ),
            ),
            IconButton(
              constraints: const BoxConstraints(),
              padding: EdgeInsets.zero,
              icon: const Icon(Icons.close, color: Colors.grey),
              onPressed: () {
                _timer?.cancel();
                Navigator.pop(context, 'cancel');
              },
            ),
          ],
        ),
        const SizedBox(height: 12),
        SizedBox(
          height: MediaQuery.of(context).size.height * 0.50,
          width: MediaQuery.of(context).size.width * 0.7,
          child: le.Lottie.asset('assets/images/location_fetching_lottie.json'),
        ),
      ],
    );
  }

  // 4. Map ready — confirm punch
  Widget _buildConfirmState() {
    final String label;
    if (widget.isPunchOut || widget.selectedPunchAction == 'punchOut') {
      label = 'punch out';
    } else if (widget.selectedPunchAction == 'continuePunchIn') {
      label = 'continue punch in';
    } else {
      label = 'punch in';
    }
    final accuracy = widget.locationAccuracy;
    final isBadAccuracy = accuracy != null && accuracy > 80;

    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        // ── Header ──────────────────────────────────────────────────────
        Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Are you sure you want to $label?',
                    style: TextStyle(
                        fontWeight: FontWeight.w600,
                        fontSize: 15,
                        color: Colors.grey[800]),
                  ),
                  const SizedBox(height: 8),
                  // Accuracy badge
                  if (accuracy != null)
                    Container(
                      padding: const EdgeInsets.symmetric(
                          horizontal: 8, vertical: 4),
                      decoration: BoxDecoration(
                        color: isBadAccuracy
                            ? Colors.amber.shade50
                            : Colors.green.shade50,
                        borderRadius: BorderRadius.circular(6),
                        border: Border.all(
                          color: isBadAccuracy
                              ? Colors.amber.shade200
                              : Colors.green.shade200,
                        ),
                      ),
                      child: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Icon(
                            isBadAccuracy
                                ? Icons.gpp_maybe_rounded
                                : Icons.verified_user_rounded,
                            size: 10,
                            color: isBadAccuracy
                                ? Colors.amber.shade800
                                : Colors.green.shade700,
                          ),
                          const SizedBox(width: 4),
                          Text(
                            'GPS Accuracy: ${accuracy.toStringAsFixed(1)} m',
                            style: TextStyle(
                              fontSize: 8,
                              fontWeight: FontWeight.w600,
                              color: isBadAccuracy
                                  ? Colors.amber.shade900
                                  : Colors.green.shade800,
                            ),
                          ),
                        ],
                      ),
                    ),
                ],
              ),
            ),
            IconButton(
              constraints: const BoxConstraints(),
              padding: EdgeInsets.zero,
              icon: const Icon(Icons.close, color: Colors.grey),
              onPressed: () {
                _timer?.cancel();
                Navigator.pop(context, 'cancel');
              },
            ),
          ],
        ),
        const SizedBox(height: 12),

        // ── Map + Selfie overlay ─────────────────────────────────────────
        Stack(
          clipBehavior: Clip.none,
          children: [
            Container(
              padding: const EdgeInsets.only(top: 20),
              height: MediaQuery.of(context).size.height *
                  (_shouldShowRemarkField ? 0.25 : 0.50),
              width: MediaQuery.of(context).size.width * 0.75,
              child: ClipRRect(
                borderRadius: BorderRadius.circular(8),
                child: widget.mapWidget,
              ),
            ),

            // Selfie thumbnail
            if (widget.selfieImage != null)
              Positioned(
                top: 0,
                left: 0,
                right: 0,
                child: Align(
                  alignment: Alignment.topCenter,
                  child: Container(
                    width: 50,
                    height: 50,
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      color: Colors.white,
                      boxShadow: const [
                        BoxShadow(color: Colors.black12, blurRadius: 4)
                      ],
                      border: Border.all(color: Colors.white, width: 2),
                    ),
                    child: ClipOval(
                      child: Image.file(widget.selfieImage!, fit: BoxFit.cover),
                    ),
                  ),
                ),
              ),

            // Refresh GPS button
            Positioned(
              bottom: 12,
              right: 12,
              child: _buildRefreshButton(isBadAccuracy),
            ),

            // Map loading overlay
            if (_isRefreshing)
              Positioned.fill(
                child: Container(
                  color: Colors.black12,
                  child: const Center(child: CircularProgressIndicator()),
                ),
              ),
          ],
        ),

        // ── Remark + Attachment ──────────────────────────────────────────
        if (_shouldShowRemarkField) ...[
          const SizedBox(height: 12),
          Form(
            key: _remarkFormKey,
            child: KFormField(
              controller: _remarkController,
              minLines: 2,
              maxLines: 3,
              label: 'Remark *',
              validator: (val) {
                if (val == null || val.trim().isEmpty) {
                  return 'This field is required';
                }
                return null;
              },
            ),
          ),
          const SizedBox(height: 12),
          PunchAttachmentField(
            attachmentFileName: _attachmentFileName,
            attachment: _attachment,
            dialogState: setState,
            onAttachmentPicked: (fileName, file) {
              setState(() {
                _attachmentFileName = fileName;
                _attachment = file;
              });
            },
            onAttachmentRemoved: () {
              setState(() {
                _attachmentFileName = null;
                _attachment = null;
              });
            },
          ),
        ],
      ],
    );
  }

  Widget _buildRefreshButton(bool isBadAccuracy) {
    return AnimatedContainer(
      duration: const Duration(milliseconds: 200),
      child: InkWell(
        onTap: () async {
          setState(() => _isRefreshing = true);
          await widget.onRefreshLocation();
          if (mounted) setState(() => _isRefreshing = false);
        },
        borderRadius: BorderRadius.circular(24),
        child: Container(
          padding: EdgeInsets.symmetric(
            horizontal: isBadAccuracy ? 14 : 10,
            vertical: isBadAccuracy ? 8 : 10,
          ),
          decoration: BoxDecoration(
            color: isBadAccuracy ? AppColors.primaryColor : Colors.white,
            borderRadius: BorderRadius.circular(24),
            boxShadow: [
              BoxShadow(
                color: isBadAccuracy
                    ? AppColors.primaryColor.withOpacity(0.4)
                    : Colors.black12,
                blurRadius: 6,
                offset: const Offset(0, 2),
              )
            ],
            border: Border.all(
              color: isBadAccuracy
                  ? Colors.amber.shade600
                  : Colors.grey.shade200,
            ),
          ),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Icon(
                isBadAccuracy
                    ? Icons.sync_problem_rounded
                    : Icons.my_location_rounded,
                size: 16,
                color: isBadAccuracy ? Colors.white : AppColors.primaryColor,
              ),
              if (isBadAccuracy) ...[
                const SizedBox(width: 6),
                const Text(
                  'Refresh GPS',
                  style: TextStyle(
                      fontSize: 12,
                      fontWeight: FontWeight.w700,
                      color: Colors.white,
                      letterSpacing: 0.2),
                ),
              ],
            ],
          ),
        ),
      ),
    );
  }

  // ── Countdown badge (floats above dialog) ──────────────────────────────

  Widget _buildCountdownBadge() {
    return Positioned(
      top: -42,
      left: 0,
      right: 0,
      child: Align(
        alignment: Alignment.topCenter,
        child: Container(
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            color: Colors.white,
            boxShadow: const [
              BoxShadow(
                  color: Colors.black12, blurRadius: 3, offset: Offset(0, 1))
            ],
            border: Border.all(color: AppColors.primaryBtnColor, width: 2),
          ),
          padding: const EdgeInsets.all(8),
          child: Text(
            '$_countdown',
            style: TextStyle(
              fontSize: 14,
              fontWeight: FontWeight.bold,
              color: AppColors.primaryBtnColor,
            ),
          ),
        ),
      ),
    );
  }

  // ── Dialog actions ────────────────────────────────────────────────────────

  List<Widget>? _buildActions() {
    // Timeout + error states embed their buttons inside the body
    if (_timerExpired || widget.locationError != null) return null;

    // Still fetching location - show bottom circular progress loader just like old dialog
    if (!widget.isLocationReady) {
      return [
        const Padding(
          padding: EdgeInsets.symmetric(vertical: 8.0),
          child: Center(child: CircularProgressIndicator()),
        ),
      ];
    }

    // Ready — show confirm buttons matching the exact layout of the old dialog
    if (widget.isPunchOut || widget.selectedPunchAction == 'punchOut') {
      // Old Punch Out: Right-aligned "Punch Out" + "No"
      return [
        Row(
          mainAxisAlignment: MainAxisAlignment.end,
          children: [
            KElevatedBtn(
              onPressed: () => _submit(newPunchIn: true),
              btnText: 'Punch Out',
            ),
            const SizedBox(width: 8),
            dialogPrimaryNoBtn(onPressed: () {
              _timer?.cancel();
              Navigator.pop(context, 'cancel');
            }),
          ],
        ),
      ];
    }

    // Specific punch action selected beforehand (e.g. from custom form)
    if (widget.selectedPunchAction != null) {
      final isNew = widget.selectedPunchAction != 'continuePunchIn';
      final btnText = isNew ? 'New Punch In' : 'Continued Punch In';
      return [
        Row(
          mainAxisAlignment: MainAxisAlignment.end,
          children: [
            KElevatedBtn(
              onPressed: () => _submit(newPunchIn: isNew),
              btnText: btnText,
            ),
            const SizedBox(width: 8),
            dialogPrimaryNoBtn(onPressed: () {
              _timer?.cancel();
              Navigator.pop(context, 'cancel');
            }),
          ],
        ),
      ];
    }

    // Old Punch In: spaceEvenly "New Punch In" + optional "Continued Punch In"
    return [
      Row(
        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          KElevatedBtn(
            onPressed: () => _submit(newPunchIn: true),
            btnText: 'New Punch In',
          ),
          if (widget.showContinuePunch)
            KElevatedBtn(
              onPressed: () => _submit(newPunchIn: false),
              btnText: 'Continued Punch In',
            ),
        ],
      ),
    ];
  }
}
