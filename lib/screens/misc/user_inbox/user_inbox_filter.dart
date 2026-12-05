import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:hrms/base/app_colors.dart';
import 'package:hrms/base/req_constants.dart';
import 'package:hrms/base/common_methods.dart';
import 'package:hrms/custom_widgets/custom_form_field.dart';
import 'package:hrms/custom_widgets/misc/custom_button.dart';
import 'package:hrms/main.dart';
import 'package:hrms/responsive_ui/responsive_ui.dart';

class UserInboxFilter extends StatefulWidget {
  const UserInboxFilter({Key? key}) : super(key: key);

  @override
  _UserInboxFilterState createState() => _UserInboxFilterState();
}

class _UserInboxFilterState extends State<UserInboxFilter> {
  // Controllers
  late TextEditingController _startDateController;
  late TextEditingController _endDateController;

  // Date state variables with proper typing
  DateTime? _selectedStartDate;
  DateTime? _selectedEndDate;

  // Selected type state
  String? _selectedType;
  String? _selectedTypeId;

  // Constants
  static const String _dateFormatDisplay = 'dd-MM-yyyy';
  static const String _dateFormatAPI = 'yyyy-MM-dd';
  static const int _minYear = 2000;
  static const int _maxYear = 2050;

  @override
  void initState() {
    super.initState();
    _startDateController = TextEditingController();
    _endDateController = TextEditingController();
  }

  @override
  void dispose() {
    _startDateController.dispose();
    _endDateController.dispose();
    super.dispose();
  }

  /// Validates date range and returns true if valid
  bool _isValidDateRange() {
    if (_selectedStartDate == null || _selectedEndDate == null) {
      return true; // Both dates optional
    }
    return !_selectedEndDate!.isBefore(_selectedStartDate!);
  }

  /// Handles date selection with validation
  Future<void> _selectDate(bool isStartDate) async {
    final DateTime? picked = await showDatePicker(
      context: context,
      initialDate: DateTime.now(),
      firstDate: DateTime(_minYear),
      lastDate: DateTime(_maxYear),
    );

    if (picked != null) {
      setState(() {
        if (isStartDate) {
          _selectedStartDate = picked;
          _startDateController.text = DateFormat(_dateFormatDisplay).format(picked);
        } else {
          _selectedEndDate = picked;
          _endDateController.text = DateFormat(_dateFormatDisplay).format(picked);
        }
      });

      // Validate date range after selection
      if (!_isValidDateRange()) {
        customToast("End date cannot be before the start date");
        setState(() {
          if (isStartDate) {
            _startDateController.clear();
            _selectedStartDate = null;
          } else {
            _endDateController.clear();
            _selectedEndDate = null;
          }
        });
      }
    }
  }

  /// Builds filter request data with proper null checks
  Map<String, dynamic> _buildFilterData() {
    final Map<String, dynamic> data = {};

    if (_selectedStartDate != null) {
      data[paramStartDate] = DateFormat(_dateFormatAPI).format(_selectedStartDate!);
    }
    if (_selectedEndDate != null) {
      data[paramEndDate] = DateFormat(_dateFormatAPI).format(_selectedEndDate!);
    }
    if (_selectedTypeId != null) {
      data[paramType] = _selectedTypeId;
    }

    return data;
  }

  /// Handles submit action with validation
  Future<void> _handleSubmit() async {
    // Validate type selection
    if (_selectedType == null) {
      customToast("Please select a type");
      return;
    }

    // Check connectivity
    final bool isConnected = await checkConnectivity();
    if (!isConnected) {
      customToast(AppColors.connectError);
      if (mounted) {
        Navigator.pop(context);
      }
      return;
    }

    // Unfocus keyboard
    FocusScope.of(context).unfocus();

    // Build and return filter data
    final Map<String, dynamic> filterData = _buildFilterData();
    if (mounted) {
      Navigator.pop(context, filterData);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Wrap(
      children: [
        _buildTypeDropdown(),
        _buildDateField(_startDateController, "Select Start Date", true),
        _buildDateField(_endDateController, "Select End Date", false),
        _buildSubmitButton(),
      ],
    );
  }

  /// Builds the submit button
  Widget _buildSubmitButton() {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Padding(
          padding: EdgeInsets.symmetric(
            vertical: MediaQuery.of(context).size.height * 0.01,
          ),
          child: CustomButton(
            onPressed: _handleSubmit,
            title: "    SUBMIT",
          ),
        ),
      ],
    );
  }

  /// Builds date input field with improved validation
  Widget _buildDateField(
    TextEditingController controller,
    String hint,
    bool isStartDate,
  ) {
    return Padding(
      padding: const EdgeInsets.all(5),
      child: KFormField(
        controller: controller,
        readOnly: true,
        onTap: () => _selectDate(isStartDate),
        hint: hint,
        suffix: Icon(
          Icons.date_range,
          size: MediaQuery.of(context).size.height * 0.025,
        ),
      ),
    );
  }

  /// Builds type dropdown with improved structure using common_methods inboxItems
  Widget _buildTypeDropdown() {
    // Get list of keys and labels from inboxItems
    final List<MapEntry<String, InboxItem>> sortedItems = inboxItems.entries.toList()
      ..sort((a, b) => a.value.label.compareTo(b.value.label));

    return Visibility(
      child: Padding(
        padding: const EdgeInsets.all(5),
        child: DropdownButtonFormField<String>(
          style: setTeamTextStyle(context),
          icon: const Icon(Icons.arrow_drop_down),
          iconSize: MediaQuery.of(context).size.width / 15,
          decoration: InputDecoration(
            labelText: "Select Type",
            labelStyle: setTitleStyle(context),
            focusedBorder: OutlineInputBorder(
              borderSide: const BorderSide(
                color: AppColors.primaryColor,
                width: 1.5,
              ),
              borderRadius: BorderRadius.circular(12.0),
            ),
            filled: true,
            fillColor: Colors.white,
            border: OutlineInputBorder(
              borderSide: const BorderSide(
                color: Colors.grey,
                width: 1.5,
              ),
              borderRadius: BorderRadius.circular(12.0),
            ),
            isDense: true,
          ),
          isExpanded: true,
          value: _selectedTypeId,
          items: sortedItems
              .map(
                (MapEntry<String, InboxItem> entry) => DropdownMenuItem<String>(
                  value: entry.key,
                  child: Text(entry.value.label),
                ),
              )
              .toList(),
          onChanged: (String? newValue) {
            setState(() {
              _selectedTypeId = newValue;
              _selectedType = newValue != null ? inboxItems[newValue]?.label : null;
            });
          },
        ),
      ),
    );
  }
}
