import 'package:intl/intl.dart';
import 'package:shared_preferences/shared_preferences.dart';

class AppFormatConfig {
  // Default values
  static String dateFormatString = 'dd-MM-yyyy';
  static String timeFormatString = 'hh:mm a';

  // Getters for DateFormat objects
  static DateFormat get dateFormat => DateFormat(dateFormatString);
  static DateFormat get timeFormat => DateFormat(timeFormatString);
  static DateFormat get dateTimeFormat => DateFormat('$dateFormatString $timeFormatString');
  
  // Format used for API (Keep this untouched!)
  static DateFormat get apiDateFormat => DateFormat('yyyy-MM-dd');

  // Load from SharedPreferences on app startup (e.g. in main.dart)
  static Future<void> loadFormats() async {
    final prefs = await SharedPreferences.getInstance();
    dateFormatString = prefs.getString('company_date_format') ?? 'dd-MM-yyyy';
    timeFormatString = prefs.getString('company_time_format') ?? 'hh:mm a';
  }

  // Update formats (when user changes settings)
  static Future<void> updateFormats(String newDateFmt, String newTimeFmt) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString('company_date_format', newDateFmt);
    await prefs.setString('company_time_format', newTimeFmt);
    dateFormatString = newDateFmt;
    timeFormatString = newTimeFmt;
  }
}
