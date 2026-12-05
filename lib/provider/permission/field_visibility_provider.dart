import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

class ProfileFieldsProvider with ChangeNotifier {
  List<String> _visibleFields = [];

  List<String> get visibleFields => _visibleFields;

  Future<void> loadVisibleFields() async {
    final prefs = await SharedPreferences.getInstance();
    final fields = prefs.getStringList('customizeProfileFields');
    if (fields != null) {
      _visibleFields = fields;
    } else {
      _visibleFields = [];
    }
    notifyListeners();
  }

  Future<void> saveVisibleFields(List<String> fields) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setStringList('customizeProfileFields', fields);
    _visibleFields = fields;
    notifyListeners();
  }

  bool shouldShow(String field) {
    if (_visibleFields.contains(ProfileFieldKeys.none)) {
      return false;
    }
    return _visibleFields.isEmpty || _visibleFields.contains(field);
  }
}

class ProfileFieldKeys {
  static const branch = "Branch Name";
  static const company = "Company Name";
  static const contact = "Contact No";
  static const dob = "Date Of Birth";
  static const department = "Department";
  static const designation = "Designation";
  static const email = "Email";
  static const none = "none";
}
