import 'dart:convert';
import 'package:hrms/utils/app_format_config.dart';
import 'dart:io';
import 'dart:math';
import 'dart:ui' as ui;
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_image_compress/flutter_image_compress.dart';
import 'package:get/get.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';
import 'package:hrms/network/network.dart';
import 'package:hrms/screens/menu_screens/attendance/extra_day/extra_day_auth/extra_Day_auth.dart';
import 'package:http/http.dart' as http;
import 'package:intl/intl.dart';
import 'package:path_provider/path_provider.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../responsive_ui/responsive_ui.dart';
import '../screens/menu_screens/attendance/Leave Auth/leave_authorization_screen.dart';
import '../screens/menu_screens/attendance/attendance_currection_request/attendance_currection_request.dart';
import '../screens/menu_screens/attendance/comp_off_auth/comp_off_auth.dart';
import '../screens/menu_screens/attendance/short_leave/short_leave_auth/short_leave_auth_screen.dart';
import '../screens/menu_screens/attendance/work_from_home/wfh_auth/wfh_auth_screen.dart';
import 'app_colors.dart';
import 'package:hrms/models/misc/punch_branch_model.dart' as pb;
import 'package:geolocator/geolocator.dart' as ge;
import 'package:image/image.dart' as img;
import 'package:path/path.dart' as path;

Future<String?> getAuthToken() async {
  SharedPreferences prefs = await SharedPreferences.getInstance();
  return prefs.getString("auth_token") ?? "";
}

String getXApiKey() {
  const xAPIkey = "7204ab0f-2239-4f59-9146-917744c741fa";
  return xAPIkey;
}

String getEmployeeWithBracesCode(dynamic details) {
  try {
    var joiningDetails = details?.employeeJoiningDetails;
    if (joiningDetails != null && joiningDetails.isNotEmpty) {
      String code = joiningDetails.first.employeeCode?.toString().trim() ?? '';
      if (code.isNotEmpty) {
        return "( $code )";
      }
    }
  } catch (e) {}
  return '';
}

String getEmployeeCode(dynamic details) {
  try {
    var joiningDetails = details?.employeeJoiningDetails;
    if (joiningDetails != null && joiningDetails.isNotEmpty) {
      return joiningDetails.first.employeeCode?.toString().trim() ?? '';
    }
  } catch (e) {}
  return '';
}

String getEmployeeBranch(dynamic details) {
  try {
    var branches = details?.employeeBranches;
    if (branches != null && branches.isNotEmpty) {
      return branches.first.branchMaster?.branchName?.toString().trim() ?? '';
    }
  } catch (e) {}
  return '';
}

String getEmployeeDesignation(dynamic details) {
  try {
    var designations = details?.employeeDesignations;
    if (designations != null && designations.isNotEmpty) {
      return designations.first.designation?.designationName?.toString().trim() ?? '';
    }
  } catch (e) {}
  return '';
}

String getEmployeeDepartment(dynamic details) {
  try {
    var departments = details?.employeeDepartments;
    if (departments != null && departments.isNotEmpty) {
      return departments.first.department?.departmentName?.toString().trim() ?? '';
    }
  } catch (e) {}
  return '';
}

String getEmployeeWorkingArea(dynamic details) {
  try {
    var workingAreas = details?.employeeWorkingAreas;
    if (workingAreas != null && workingAreas.isNotEmpty) {
      return workingAreas.first.workingArea?.workingAreaName?.toString().trim() ?? '';
    }
  } catch (e) {}
  return '';
}

String getEmployeeDivision(dynamic details) {
  try {
    var divisions = details?.employeeDivisions;
    if (divisions != null && divisions.isNotEmpty) {
      return divisions.first.division?.divisionName?.toString().trim() ?? '';
    }
  } catch (e) {}
  return '';
}

DateTime? _lastConnectionToastTime;

void connectionToast([BuildContext? _, String? message, IconData? icon]) {
  final messenger = rootScaffoldMessengerKey.currentState;
  if (messenger == null) return;

  final now = DateTime.now();

  // ⏱ Throttle (once every 2 seconds)
  if (_lastConnectionToastTime != null && now.difference(_lastConnectionToastTime!) < const Duration(seconds: 2)) {
    return;
  }

  _lastConnectionToastTime = now;

  messenger.showSnackBar(
    SnackBar(
      behavior: SnackBarBehavior.floating,
      margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(16),
      ),
      backgroundColor: const Color(0xFF1C1B1F), // ✅ static
      duration: const Duration(seconds: 1),
      content: Row(
        children: [
          Icon(
            icon ?? Icons.wifi_off_rounded,
            color: Colors.white,
            size: 20,
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Text(
              message ?? AppColors.connectError,
              style: TextStyle(color: Colors.white),
            ),
          ),
        ],
      ),
    ),
  );
}

String stripHtml(String htmlString) {
  final RegExp htmlTagRegExp = RegExp(r'<[^>]*>', multiLine: true, caseSensitive: true);
  return htmlString.replaceAll(htmlTagRegExp, '');
}

Future<Uint8List> getBytesFromAsset({String? path, int? width}) async {
  ByteData data = await rootBundle.load(path!);
  ui.Codec codec = await ui.instantiateImageCodec(data.buffer.asUint8List(), targetWidth: width);
  ui.FrameInfo fi = await codec.getNextFrame();
  return (await fi.image.toByteData(format: ui.ImageByteFormat.png))!.buffer.asUint8List();
}

final Map<String, InboxItem> inboxItems = {
  'shortLeaveAuthorizations': InboxItem(
    label: 'Short Leave',
    iconPath: 'assets/images/calendar_icon_white.png',
    builder: (ctx, id, empId) => const ShortLeaveAuth(),
    permission: 'ShortLeaveAuthorization',
  ),
  'leaveAuthorizations': InboxItem(
    label: 'Leave',
    iconPath: 'assets/images/calendar_icon_white.png',
    builder: (ctx, id, empId) => Leave_Authorization(id: id),
    permission: 'LeaveAuthRequest',
  ),
  'compensatoryOffAuthorizations': InboxItem(
    label: 'Compensatory Off',
    iconPath: 'assets/images/user_doc_icon.png',
    builder: (ctx, id, empId) => const CompensatoryOffAuthScreen(),
    permission: 'CompensatoryOffAuthorization',
  ),
  'attendancecorrectionauthorizations': InboxItem(
    label: 'Attendance Correction',
    iconPath: 'assets/images/att_correct.png',
    builder: (ctx, id, empId) => const AttendanceCorrectionReqScreen(),
    permission: 'AttendanceCorrectionRequest',
  ),
  'preboardings': InboxItem(
    label: 'Pre boarding',
    iconPath: 'assets/images/advance_icon_white.png',
    builder: (ctx, id, empId) => const SizedBox(),
    permission: '',
  ),
  'gatePasses': InboxItem(
    label: 'GatePass',
    iconPath: 'assets/images/gatepass_icon_white.png',
    builder: (ctx, id, empId) => const SizedBox(),
    permission: '',
  ),
  'gatePassAuthorizations': InboxItem(
    label: 'GatePass',
    iconPath: 'assets/images/gatepass_icon_white.png',
    builder: (ctx, id, empId) => const SizedBox(),
    permission: '',
  ),
  'workFromHomeAuthorizations': InboxItem(
    label: 'Work From Home',
    iconPath: 'assets/images/calendar_icon_white.png',
    builder: (ctx, id, empId) => const WfhAuthScreen(),
    permission: 'WorkFromHomeAuthorization',
  ),
  "extraDaysAuthorizations": InboxItem(
    label: "Extra Days Authorizations",
    iconPath: 'assets/images/calendar_icon_white.png',
    builder: (ctx, id, empId) => const ExtraDayAuthScreen(),
    permission: 'ExtraDaysAuthorization',
  ),
};

List<Widget> inboxHeader(String title, BuildContext context, {bool homeScreenFont = false}) {
  final matched = inboxItems.entries.firstWhere(
    (e) => e.key.toLowerCase() == title.toLowerCase(),
    orElse: () =>
        MapEntry('', InboxItem(label: '', iconPath: '', builder: (_, __, ___) => const SizedBox(), permission: '')),
  );

  final item = matched.value;

  return [
    Image.asset(
      item.iconPath,
      height: MediaQuery.of(context).size.width * 0.045,
      width: MediaQuery.of(context).size.width * 0.045,
      errorBuilder: (context, error, stackTrace) => Icon(
        Icons.error,
        color: Colors.grey,
        size: MediaQuery.of(context).size.width * 0.043,
      ),
    ),
    const SizedBox(width: 2),
    homeScreenFont
        ? ConstrainedBox(
            constraints: BoxConstraints(maxWidth: MediaQuery.of(context).size.width * 0.18),
            child: Text(
              item.label,
              style: setSubTitleStyle(context).copyWith(
                fontSize: MediaQuery.of(context).size.width * 0.025,
              ),
            ),
          )
        : Text(
            item.label,
            style: setSubTitleStyle(context),
          ),
  ];
}

Widget getActivityRow(String title, String id, int? userMasterId, bool fromMapFile, BuildContext context,
    Function refresh, List<String> permissionList) {
  final matched = inboxItems.entries.firstWhere(
    (e) => e.key.toLowerCase() == title.toLowerCase(),
    orElse: () =>
        MapEntry('', InboxItem(label: '', iconPath: '', builder: (_, __, ___) => const SizedBox(), permission: '')),
  );

  final item = matched.value;

  if (item.label.isEmpty) return const SizedBox.shrink();

  if (permissionList.contains(item.permission) || item.permission == 'default') {
    return Row(
      mainAxisAlignment: MainAxisAlignment.end,
      children: [
        GestureDetector(
          onTap: () {
            Network().setCurrentMenuPermission(item.permission == 'default' ? "" : item.permission);
            Navigator.push(
              context,
              MaterialPageRoute(builder: (_) => item.builder(context, id, userMasterId)),
            ).then((_) => refresh());
          },
          child: fromMapFile ? _buildSmallViewButton(context) : _buildLargeViewButton(context),
        ),
      ],
    );
  }

  return const SizedBox.shrink();
}

Widget _buildSmallViewButton(BuildContext context) {
  return Padding(
    padding: const EdgeInsets.all(4.0),
    child: Container(
      decoration: BoxDecoration(borderRadius: BorderRadius.circular(25), color: Colors.white),
      child: Padding(
        padding: const EdgeInsets.all(2.0),
        child: Container(
          height: MediaQuery.of(context).size.width * 0.09,
          width: MediaQuery.of(context).size.width * 0.17,
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(25),
            color: AppColors.primaryBtnColor,
          ),
          child: Center(
            child: Text(
              "View",
              style: TextStyle(
                fontSize: MediaQuery.of(context).size.width * 0.032,
                color: Colors.white,
              ),
            ),
          ),
        ),
      ),
    ),
  );
}

Widget _buildLargeViewButton(BuildContext context) {
  return Padding(
    padding: const EdgeInsets.only(right: 8.0, top: 8, bottom: 8),
    child: Container(
      decoration: BoxDecoration(borderRadius: BorderRadius.circular(25), color: Colors.white),
      child: Padding(
        padding: const EdgeInsets.all(2.0),
        child: Container(
          height: MediaQuery.of(context).size.width * 0.12,
          width: MediaQuery.of(context).size.width * 0.25,
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(25),
            color: AppColors.primaryBtnColor,
          ),
          child: Center(
            child: Text(
              "View",
              style: setTitleStyle(context).copyWith(color: Colors.white),
            ),
          ),
        ),
      ),
    ),
  );
}

String formatIndianDate(String? inputString) {
  if (inputString == null || inputString.isEmpty || inputString == '-') {
    return '';
  }
  try {
    // Parse the input string into a DateTime object
    DateTime dateTime = DateTime.parse(inputString);

    // Convert to Indian time zone
    DateTime indianDateTime = dateTime.toLocal();

    // Format the DateTime object to the desired string format
    String formattedDateTime = AppFormatConfig.dateFormat.format(indianDateTime);

    return formattedDateTime;
  } catch (e) {
    return inputString;
  }
}

// ----------------------------------------------------------------------
// NEW CENTRALIZED UTILITY METHODS FOR DYNAMIC DATE FORMATTING
// ----------------------------------------------------------------------

/// Formats a raw DateTime object to the company's dynamic UI display format.
String formatDateTimeToDisplay(DateTime date) {
  return AppFormatConfig.dateFormat.format(date);
}

/// Formats a raw DateTime object strictly to 'yyyy-MM-dd' for the API.
String formatDateTimeToApi(DateTime date) {
  return AppFormatConfig.apiDateFormat.format(date);
}

/// Parses a UI text string back into a DateTime object using the dynamic UI display format.
DateTime parseDisplayDateToDateTime(String displayDateStr) {
  return AppFormatConfig.dateFormat.parse(displayDateStr);
}

/// Formats a raw DateTime object to the company's dynamic UI Date + Time display format.
String formatDateTimeAndTimeToDisplay(DateTime date) {
  return AppFormatConfig.dateTimeFormat.format(date);
}

String formatIndianTime(String? inputString) {
  if (inputString == null || inputString.isEmpty || inputString == '-') {
    return '';
  }
  // Parse the input string into a DateTime object
  DateTime? dateTime = DateTime.tryParse(inputString);
  if (dateTime == null) {
    return '';
  }
  // Convert to Indian time zone
  DateTime indianDateTime = dateTime.toLocal();

  // Format the DateTime object to the desired string format
  String formattedDateTime = AppFormatConfig.timeFormat.format(indianDateTime);

  return formattedDateTime;
}

String formatIndianDateAndTime(String? inputString) {
  if (inputString == null || inputString.isEmpty) {
    return '';
  }
  try {
    // Parse the input string into a DateTime object
    DateTime dateTime = DateTime.parse(inputString);

    // Convert to Indian time zone
    DateTime indianDateTime = dateTime.toLocal();

    // Format the DateTime object to the desired string format
    String formattedDateTime = AppFormatConfig.dateTimeFormat.format(indianDateTime);

    return formattedDateTime;
  } catch (e) {
    return inputString;
  }
}

String convertYYYYToDD(String? date) {
  if (date == null || date.isEmpty) {
    return '';
  }

  try {
    DateTime parsedDate = DateTime.parse(date);
    return formatDateTimeToDisplay(parsedDate);
  } catch (e) {
    return ''; // Return empty string for invalid formats
  }
}

String convertDDtoYYYY(String? date) {
  if (date == null || date.isEmpty) {
    return '';
  }

  try {
    // Parse the date in 'dd-MM-yyyy' format
    DateTime parsedDate = parseDisplayDateToDateTime(date);
    // Format the parsed date to 'yyyy-MM-dd'
    return formatDateTimeToApi(parsedDate);
  } catch (e) {
    return ''; // Return empty string for invalid formats
  }
}

// ----------------------------------------------------------------------
// EXCLUSIVE API FORMATTING METHODS (STATIC FORMATS)
// ----------------------------------------------------------------------

String formatIndianDateForApi(String? inputString) {
  if (inputString == null || inputString.isEmpty || inputString == '-') return '';
  try {
    DateTime dateTime = DateTime.parse(inputString);
    return DateFormat('dd-MM-yyyy').format(dateTime.toLocal());
  } catch (e) {
    return inputString;
  }
}

String formatIndianTimeForApi(String? inputString) {
  if (inputString == null || inputString.isEmpty || inputString == '-') return '';
  DateTime? dateTime = DateTime.tryParse(inputString);
  if (dateTime == null) return '';
  return DateFormat('hh:mm a').format(dateTime.toLocal());
}

String formatIndianDateAndTimeForApi(String? inputString) {
  if (inputString == null || inputString.isEmpty) return '';
  try {
    DateTime dateTime = DateTime.parse(inputString);
    return DateFormat('dd-MM-yyyy hh:mm a').format(dateTime.toLocal());
  } catch (e) {
    return inputString;
  }
}

String convertYYYYToDDForApi(String? date) {
  if (date == null || date.isEmpty) return '';
  try {
    DateTime parsedDate = DateTime.parse(date);
    return DateFormat('dd-MM-yyyy').format(parsedDate);
  } catch (e) {
    return '';
  }
}

String convertDDtoYYYYForApi(String? date) {
  if (date == null || date.isEmpty) return '';
  try {
    DateTime parsedDate = DateFormat('dd-MM-yyyy').parse(date);
    return DateFormat('yyyy-MM-dd').format(parsedDate);
  } catch (e) {
    return '';
  }
}

String convertDateFormatForApi(String? date) {
  if (date == null || date.isEmpty) return '';
  try {
    DateFormat inputFormat = DateFormat("MMMM-yyyy");
    DateTime parsedDate = inputFormat.parse(date);
    DateFormat outputFormat = DateFormat("yyyyMM");
    return outputFormat.format(parsedDate);
  } catch (e) {
    return date;
  }
}

double calculateDistance(lat1, lon1, lat2, lon2) {
  var p = 0.017453292519943295;
  var c = cos;
  var a = 0.5 - c((lat2 - lat1) * p) / 2 + c(lat1 * p) * c(lat2 * p) * (1 - c((lon2 - lon1) * p)) / 2;
  return 12742 * asin(sqrt(a));
}

String convertTo12HourFormat(String time24Hour) {
  final inputFormat = DateFormat('HH:mm'); // Define input format
  final outputFormat = DateFormat('h:mm a'); // Define output format
  final time24 = inputFormat.parse(time24Hour); // Parse input time
  return outputFormat.format(time24); // Format and return time in 12-hour format
}

extension EmailValidator on String {
  bool isValidEmail() {
    return RegExp(
            r'^(([^<>()[\]\\.,;:\s@\"]+(\.[^<>()[\]\\.,;:\s@\"]+)*)|(\".+\"))@((\[[0-9]{1,3}\.[0-9]{1,3}\.[0-9]{1,3}\.[0-9]{1,3}\])|(([a-zA-Z\-0-9]+\.)+[a-zA-Z]{2,}))$')
        .hasMatch(this);
  }
}

String convertToIso8601Format(String date) {
  DateTime parsedDate = DateTime.parse(date);
  // Set the time to 04:59:01.515
  DateTime dateTimeWithTime = DateTime(parsedDate.year, parsedDate.month, parsedDate.day, 4, 59, 1, 515);
  // Convert to ISO 8601 string
  String iso8601String = dateTimeWithTime.toUtc().toIso8601String();
  return iso8601String;
}

String addHyphenAfterYear(String text) {
  if (text.length == 6) {
    return text.substring(0, 4) + '-' + text.substring(4);
  }
  return text;
}

String convertToMonthYearFormat(String date) {
  DateFormat inputFormat = DateFormat('yyyy-MM');
  DateFormat outputFormat = DateFormat('MMMM-yyyy');

  DateTime parsedDate = inputFormat.parse(date);
  return outputFormat.format(parsedDate);
}

String convertToYearMonthFormat(String date) {
  DateFormat inputFormat = DateFormat('MMMM-yyyy');
  DateFormat outputFormat = DateFormat('yyyy-MM');

  DateTime parsedDate = inputFormat.parse(date);
  return outputFormat.format(parsedDate);
}

Future<File?> compressFile(File file) async {
  final filePath = file.absolute.path;

  // Compress the file
  final compressedImage = await FlutterImageCompress.compressAndGetFile(
    filePath,
    filePath.replaceFirst('.jpg', '_compressed.jpg'), // Change extension if necessary
    quality: 50, // Adjust quality between 0-100
  );

  // Convert XFile to File if compression succeeds
  return compressedImage != null ? File(compressedImage.path) : null;
}

void showMessage(String title, String message) {
  Get.snackbar(
    title,
    message,
    snackPosition: SnackPosition.BOTTOM,
    backgroundColor: AppColors.primaryColor.withOpacity(0.8),
    colorText: Colors.white,
  );
}

String add5HoursTimeToDate(String isoDate) {
  // Parse the ISO date string into a DateTime object
  DateTime parsedDate = DateTime.parse(isoDate);

  // Add 5 hours and 30 minutes to the parsed date
  DateTime updatedDate = parsedDate.add(const Duration(hours: 5, minutes: 30));

  // Format the updated date into 'dd-MM-yyyy HH:mm' (24-hour format)
  String formattedDate = DateFormat('dd-MM-yyyy HH:mm').format(updatedDate);
  return formattedDate;
}

String convertTo12HourFormatDate(String dateIn24Hour) {
  // Parse the 24-hour formatted date string into DateTime object
  DateTime parsedDate = DateFormat('dd-MM-yyyy HH:mm').parse(dateIn24Hour);

  // Convert it into 12-hour format with AM/PM
  String formattedDate = formatDateTimeAndTimeToDisplay(parsedDate);
  return formattedDate;
}

String stripHtmlTagss(String htmlString) {
  RegExp exp = RegExp(r"<[^>]*>", multiLine: true, caseSensitive: true);
  return htmlString.replaceAll(exp, '');
}

Future showBox(text, title, BuildContext context) {
  return showDialog(
    context: context,
    builder: (BuildContext context) {
      return AlertDialog(
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(20),
        ),
        title: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(
              "$title",
              style: setAppBarStyle(context).copyWith(color: Colors.black),
            ),
            setCloseIconStyle(context),
          ],
        ),
        content: SingleChildScrollView(
          child: Text(
            // stripHtmlTags(text),
            stripHtmlTagss(text),
            style: setTitleStyle(context),
            textAlign: TextAlign.center,
          ),
        ),
      );
    },
  );
}

String stripHtmlTags(String htmlString) {
  RegExp exp = RegExp(r"<(?!br\s*/?)[^>]*>", multiLine: true);
  return htmlString.replaceAll(exp, "\n");
}

class InboxItem {
  final String label;
  final String iconPath;
  final Widget Function(BuildContext context, String id, int? userMasterId) builder;
  final String permission;

  InboxItem({
    required this.label,
    required this.iconPath,
    required this.builder,
    required this.permission,
  });
}

class AttachmentsToSend {
  var attachment;
  var filename;
  bool fromCamera;
  bool fromInit;
  bool newAttachment;
  bool isRemoved;
  String fileType;
  bool isS3;
  String? signedUrl;
  AttachmentsToSend(
      {this.attachment,
      this.filename,
      this.fromCamera = false,
      this.fromInit = false,
      this.newAttachment = false,
      this.isRemoved = false,
      this.fileType = '',
      this.isS3 = false,
      this.signedUrl});
}

String getFileType(String? fileName) {
  if (fileName == null) {
    return 'unknown';
  }
  final extension = fileName.split('.').last.toLowerCase();

  if (['jpg', 'jpeg', 'png', 'gif', 'bmp', 'webp'].contains(extension)) {
    return 'image';
  } else if (['xls', 'xlsx', 'csv'].contains(extension)) {
    return 'excel';
  } else if (extension == 'pdf') {
    return 'pdf';
  }

  return 'unknown';
}

Future<List<String>> getCustomizeProfileFields() async {
  final prefs = await SharedPreferences.getInstance();
  return prefs.getStringList('customizeProfileFields') ?? [];
}

class Branch {
  final double latitude;
  final double longitude;
  final double radius;

  Branch({
    required this.latitude,
    required this.longitude,
    required this.radius,
  });

  LatLng get location => LatLng(latitude, longitude);

  Map<String, dynamic> toJson() => {
        'latitude': latitude,
        'longitude': longitude,
        'radius': radius,
      };

  factory Branch.fromJson(Map<String, dynamic> json) => Branch(
        latitude: json['latitude'],
        longitude: json['longitude'],
        radius: json['radius'],
      );
}

Future<String?> checkUserLocationAgainstBranches(LatLng currentLocation) async {
  try {
    final prefs = await SharedPreferences.getInstance();
    final List<String>? encodedList = prefs.getStringList('branches');

    // ✅ case 1 → no branches from API
    if (encodedList == null || encodedList.isEmpty) {
      return 'branch not found';
    }

    final branches = encodedList.map((e) => pb.Data.fromJson(jsonDecode(e))).toList();

    bool hasValidLatLong = false;

    for (final branch in branches) {
      final lat = double.tryParse(branch.latitude ?? '');
      final lng = double.tryParse(branch.longitude ?? '');
      final radius = double.tryParse(branch.radius ?? '');

      if (lat == null || lng == null || radius == null) {
        continue;
      }

      hasValidLatLong = true;

      final distance = ge.Geolocator.distanceBetween(
        currentLocation.latitude,
        currentLocation.longitude,
        lat,
        lng,
      );

      if (distance <= radius + 50) {
        return 'in';
      }
    }

    // ✅ case 2 → branches exist but none had lat/long
    if (!hasValidLatLong) {
      return 'branch lat long not found';
    }

    // ✅ case 3 → valid branches exist but user outside
    return 'out';
  } catch (e, stackTrace) {
    print(stackTrace);
    return null;
  }
}

bool isValidLatLong(String? lat, String? long) {
  if (lat == null || long == null) return false;
  if (lat.trim().isEmpty || long.trim().isEmpty) return false;
  if (lat == 'not found' || long == 'not found') return false;
  if (double.tryParse(lat) == null || double.tryParse(long) == null) return false;
  return true;
}

String formatAmount(String? amountString) {
  if (amountString == null) {
    return "";
  }
  try {
    // Parse the amount string to double
    double amount = double.parse(amountString);

    // Formatting the amount to Indian currency format
    final indianFormat = NumberFormat.currency(locale: 'en_IN', symbol: '₹');

    // Return the formatted amount
    return indianFormat.format(amount);
  } catch (e) {
    return "";
  }
}

Future<File> convertToSupportedFormat(File file) async {
  final path = file.path.toLowerCase();

  // Immediate pass-through for supported formats
  if (path.endsWith(".jpg") || path.endsWith(".jpeg") || path.endsWith(".png") || path.endsWith(".pdf")) {
    return file;
  }

  // Decode ANY image format using the 'image' package
  final bytes = await file.readAsBytes();
  final decoded = img.decodeImage(bytes);

  if (decoded == null) {
    throw Exception("Unsupported image format");
  }

  // Convert everything else → JPG
  final jpgBytes = img.encodeJpg(decoded, quality: 90);

  final newPath = file.path.replaceAll(RegExp(r'\.[^\.]+$'), ".jpg");

  final newFile = await File(newPath).writeAsBytes(jpgBytes);

  return newFile;
}

enum UiState {
  initializing,
  loading,
  ready,
  refreshing,
  empty,
}

class PDFApi {
  static Future<File> loadNetwork(String url) async {
    final response = await http.get(Uri.parse(url));
    final bytes = response.bodyBytes;
    return _storeFile(url, bytes);
  }

  static Future<File> _storeFile(String url, List<int> bytes) async {
    String filename;
    try {
      final uri = Uri.parse(url);
      filename = path.basename(uri.path.isNotEmpty ? uri.path : url);
    } catch (_) {
      filename = path.basename(url);
    }
    final dir = await getTemporaryDirectory();
    final file = File('${dir.path}/$filename');
    await file.writeAsBytes(bytes, flush: true);
    return file;
  }
}

class WorkerCategory {
  static const company = 'company';
  static const contract = 'contract';
  static const apprentice = 'apprentice';
  static const commission = 'commission';
}

class WorkerType {
  final String name;
  final String value;
  final String category;

  const WorkerType({
    required this.name,
    required this.value,
    required this.category,
  });
}

const List<WorkerType> listWorkerTypes = [
  WorkerType(name: 'Company Worker', value: 'cmp_worker', category: WorkerCategory.company),
  WorkerType(name: 'Company Staff', value: 'cmp_staff', category: WorkerCategory.company),
  WorkerType(name: 'Company Manager', value: 'cmp_manager', category: WorkerCategory.company),
  WorkerType(name: 'Company Apprentice', value: 'cmp_apprentice', category: WorkerCategory.apprentice),
  WorkerType(name: 'Contractual Worker', value: 'cnt_worker', category: WorkerCategory.contract),
  WorkerType(name: 'Contractual Security', value: 'cnt_security', category: WorkerCategory.contract),
  WorkerType(name: 'Contractual Apprentice', value: 'cnt_apprentice', category: WorkerCategory.contract),
  WorkerType(name: 'Commission', value: 'commission', category: WorkerCategory.commission),
];

class EmploymentType {
  final String key;
  final String value;
  final String category;

  const EmploymentType({
    required this.key,
    required this.value,
    required this.category,
  });
}

const List<EmploymentType> employmentTypeList = [
  EmploymentType(key: 'Probation', value: 'Probation', category: WorkerCategory.company),
  EmploymentType(key: 'Confirm', value: 'Confirm', category: WorkerCategory.company),
  EmploymentType(key: 'Apprenticeship', value: 'Apprenticeship', category: WorkerCategory.apprentice),
  EmploymentType(key: 'Trainee', value: 'Trainee', category: WorkerCategory.apprentice),
  EmploymentType(key: 'Contract', value: 'Contract', category: WorkerCategory.contract),
  EmploymentType(key: 'Locum', value: 'Locum', category: WorkerCategory.company),
  EmploymentType(key: 'On Commission', value: 'On Commission', category: WorkerCategory.commission),
];

class EmployeeSkillCategoryEnum {
  static const skilled = 'skilled';
  static const semiSkilled = 'semiskilled';
  static const unSkilled = 'unskilled';
  static const notApplicable = 'NA';
}

class EmployeeSkillCategory {
  final String label;
  final String value;

  const EmployeeSkillCategory({
    required this.label,
    required this.value,
  });
}

const employeeSkillCategoryList = [
  EmployeeSkillCategory(
    label: 'Skilled',
    value: EmployeeSkillCategoryEnum.skilled,
  ),
  EmployeeSkillCategory(
    label: 'SemiSkilled',
    value: EmployeeSkillCategoryEnum.semiSkilled,
  ),
  EmployeeSkillCategory(
    label: 'UnSkilled',
    value: EmployeeSkillCategoryEnum.unSkilled,
  ),
  EmployeeSkillCategory(
    label: 'Not Applicable',
    value: EmployeeSkillCategoryEnum.notApplicable,
  ),
];

Future<void> showPunchErrorDialog(BuildContext context, String message) async {
  return showDialog(
    context: context,
    barrierDismissible: false,
    builder: (context) {
      return AlertDialog(
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(20),
        ),
        contentPadding: const EdgeInsets.fromLTRB(24, 24, 24, 16),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Container(
              height: 56,
              width: 56,
              decoration: BoxDecoration(
                color: Colors.amber.withOpacity(0.1),
                shape: BoxShape.circle,
              ),
              child: const Icon(
                Icons.info_outline,
                color: Colors.amber,
                size: 30,
              ),
            ),
            const SizedBox(height: 18),
            const Text(
              "Cannot Mark Attendance",
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.w600,
              ),
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 10),
            Text(
              message,
              style: const TextStyle(
                fontSize: 14,
                color: Colors.black87,
              ),
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 24),
            SizedBox(
              width: double.infinity,
              child: FilledButton(
                onPressed: () {
                  Navigator.pop(context);
                },
                child: const Text("OK"),
              ),
            ),
          ],
        ),
      );
    },
  );
}
