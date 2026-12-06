import 'dart:io';
import 'package:battery_plus/battery_plus.dart';
import 'package:device_info_plus/device_info_plus.dart';
import 'package:flutter/material.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:geocoding/geocoding.dart';
import 'package:geolocator/geolocator.dart';
import 'package:get/get.dart';
import 'package:http/http.dart' as http;
import 'package:intl/intl.dart';
import 'package:path/path.dart' as path;
import 'package:path_provider/path_provider.dart';
import 'package:permission_handler/permission_handler.dart';

import 'common_methods.dart';
import '../utils/device_identifier.dart';
export 'constants.dart';

enum ProjectName {
  tankhwaPatra,
  ecomark,
  pih,
  akarAuto,
  mars,
  rextoneIndustries,
}

class AppColors {
  static const projectName = ProjectName.tankhwaPatra;
  static const Color primaryColor = Color(0xFFfcb63b);
  static const Color iconColor = Color(0xFFfcba4b);
  static const Color menuIconColor = Color(0xFFFF8F00);
  static const Color menuItemIconColor = Color(0xFFEBB104);
  static const Color primaryBtnColor = Color(0xFFfcb63b);
  static const Color infoIconColor = Color(0xFFfcb63b);
  static const Color secondaryColor = Color(0xFFfcb63b);
  static const Color approveBtnColor = Colors.green;
  static const Color rejectBtnColor = Colors.red;
  // Production URLs:
  // static const String baseURL = 'https://apitankhwapatra.tankhwapatra.co.in/';
  // static const String baseURLWOSlash = 'https://apitankhwapatra.tankhwapatra.co.in';
  // Local Wizi-backend (via `adb reverse tcp:3000 tcp:3000` on USB device)
  static const String baseURL = 'http://127.0.0.1:3000/';
  static const String chatURL = 'https://chat.tankhwapatra.co.in';
  static const String serviceURL = 'https://apionlinemehta.onlinemehta.com/';
  static const String privacyPolicyUrl = 'https://tankhwapatra.com/privacy-policy';
  static const String baseURLWOSlash = 'http://127.0.0.1:3000';
  static const String connectError = 'Please Check Your Internet Connection!';
  static const String baseError = 'Something went wrong. Please try again.';
  static const String serverError = 'Having issue while getting data!';
  static const String androidAppId = 'com.mehtasoftech.tankhwapatrapro';
  static const String iOSAppId = '6445912031';
  static const int faceEmbeddingSize = 512;
  static const double faceMatchThreshold = 0.42;
  static const String appName = 'Tankhwa Patra - HCMS';
  static const String assetLoginImg = "assets/images/app_logo.png";
}

const String createPermission = "Create";
const String editPermission = "Edit";
const String viewPermission = "View";
const String deletePermission = "Delete";
const String downloadPermission = "Download";

const List apiText = ["happy", "notSure", "stressed", "sad", "angry", "ok"];
const List keysList = ["Happy", "Not Sure", "Stressed", "Sad", "Angry", "OK"];
const List moodList = ["😊", "🤔", "😩", "😞", "😡", "👌"];

final GlobalKey<ScaffoldMessengerState> rootScaffoldMessengerKey = GlobalKey<ScaffoldMessengerState>();

customToast(String msg) {
  if (msg.contains('ClientException') || msg.contains('setState') || msg.trim().isEmpty) {
    return;
  }

  if (msg == AppColors.connectError && Get.context != null) {
    connectionToast(Get.context!);
    return;
  }

  return Fluttertoast.showToast(
    msg: msg,
    fontSize: Get.width >= 600 ? 26 : 16,
    gravity: ToastGravity.BOTTOM,
    backgroundColor: Colors.white,
    textColor: AppColors.primaryColor,
  );
}

String getTimeFromDateAndTime(String date) {
  DateTime dateTime;
  try {
    dateTime = DateTime.parse(date).toLocal();

    return DateFormat.jm().format(dateTime).toString(); //5:08 PM
  } catch (e) {
    return date;
  }
}

convertMonthData(int month) {
  return DateFormat('MMMM').format(DateTime(0, month));
}

Future<int> getBatteryPercentLevel() async {
  var battery = Battery();
  try {
    int? batteryInfo = await battery.batteryLevel;
    return batteryInfo ?? 0;
  } catch (e) {
    debugPrint("Battery level error: $e");
  }
  return 0; // fallback
}

// Future<String> getAddressFromLatLong(double latitude, double longitude) async {
//   String finalAddress = "Address Not Found";
//
//   try {
//     List<Placemark> placemarks =
//         await placemarkFromCoordinates(latitude, longitude).timeout(const Duration(seconds: 60));
//
//     if (placemarks.isNotEmpty) {
//       Placemark place = placemarks[0];
//       print(place);
//       List<String> parts = [];
//
//       void add(String? value) {
//         if (value != null && value.trim().isNotEmpty && !parts.contains(value.trim())) {
//           parts.add(value.trim());
//         }
//       }
//
//       add(place.name);
//       if (place.street != place.name) add(place.street);
//       add(place.subLocality);
//       add(place.thoroughfare);
//       add(place.locality);
//       add(place.administrativeArea);
//       add(place.country);
//       add(place.postalCode);
//
//       finalAddress = parts.join(', ');
//     }
//   } catch (e) {
//     debugPrint("Error in getAddressFromLatLong: ${e.toString()}");
//   }
//
//   return finalAddress;
// }

Future<String> getAddressFromLatLong(double latitude, double longitude) async {
  String finalAddress = "Address Not Found";

  try {
    final placemarks = await placemarkFromCoordinates(
      latitude,
      longitude,
    ).timeout(const Duration(seconds: 60));

    if (placemarks.isNotEmpty) {
      Placemark selectMostConsistentPlacemark(List<Placemark> list) {
        // 🧠 STEP 1: Find majority city & state
        final adminCount = <String, int>{};
        final localityCount = <String, int>{};

        for (final p in list) {
          if (p.administrativeArea != null && p.administrativeArea!.isNotEmpty) {
            adminCount[p.administrativeArea!] = (adminCount[p.administrativeArea!] ?? 0) + 1;
          }
          if (p.locality != null && p.locality!.isNotEmpty) {
            localityCount[p.locality!] = (localityCount[p.locality!] ?? 0) + 1;
          }
        }

        String? majorityAdmin =
            adminCount.isNotEmpty ? adminCount.entries.reduce((a, b) => a.value > b.value ? a : b).key : null;

        String? majorityLocality =
            localityCount.isNotEmpty ? localityCount.entries.reduce((a, b) => a.value > b.value ? a : b).key : null;

        final filtered = list.where((p) {
          return p.administrativeArea == majorityAdmin || p.locality == majorityLocality;
        }).toList();

        final candidates = filtered.isNotEmpty ? filtered : list;

        Placemark? best;
        int bestScore = -9999;

        for (final p in candidates) {
          int score = 0;

          final name = p.name ?? "";
          final street = p.street ?? "";
          final subLocality = p.subLocality ?? "";
          final locality = p.locality ?? "";
          final postal = p.postalCode ?? "";

          // — Field richness —
          if (name.isNotEmpty) score += 2;
          if (street.isNotEmpty) score += 2;
          if (subLocality.isNotEmpty) score += 2;
          if (locality.isNotEmpty) score += 3;
          if (postal.isNotEmpty) score += 3;

          // — Internal consistency —
          if (name.contains(locality)) score += 3;
          if (street.contains(locality)) score += 3;
          if (subLocality.contains(locality)) score += 3;

          // — Penalize messy —
          if (name.split(",").length > 4) score -= 3;
          if (name.split(" ").length > 8) score -= 3;
          if (postal.isNotEmpty && !name.contains(postal)) score -= 1;

          // 🚨 HARD penalty for wrong state
          if (majorityAdmin != null && p.administrativeArea != majorityAdmin) {
            score -= 10;
          }

          if (score > bestScore) {
            best = p;
            bestScore = score;
          }
        }

        return best ?? candidates.first;
      }

      final place = selectMostConsistentPlacemark(placemarks);

      final parts = <String>[];

      void add(String? value) {
        if (value != null && value.trim().isNotEmpty && !parts.contains(value.trim())) {
          parts.add(value.trim());
        }
      }

      add(place.name);
      if (place.street != place.name) add(place.street);
      add(place.subLocality);
      add(place.thoroughfare);
      add(place.locality);
      add(place.administrativeArea);
      add(place.country);
      add(place.postalCode);

      finalAddress = parts.join(', ');
      debugPrint("🏁 Final Address: $finalAddress");
    }
  } catch (e, stackTrace) {
    debugPrint("❌ Geocoding failed: $e");
    debugPrintStack(stackTrace: stackTrace);
  }

  return finalAddress;
}

getDeviceName() async {
  DeviceInfoPlugin deviceInfo = DeviceInfoPlugin();
  String deviceName = '';

  if (Platform.isAndroid) {
    AndroidDeviceInfo androidInfo = await deviceInfo.androidInfo;
    deviceName = androidInfo.model;
  } else if (Platform.isIOS) {
    IosDeviceInfo iosInfo = await deviceInfo.iosInfo;
    deviceName = iosInfo.utsname.machine;
  }

  // Append formatted device ID
  String formattedId = await DeviceIdentifier.getFormattedDeviceId();
  return deviceName + formattedId;
}

int daysBetween(DateTime from, DateTime to) {
  from = DateTime(from.year, from.month, from.day);
  to = DateTime(to.year, to.month, to.day);
  return ((to.difference(from).inHours / 24) + 1).round();
}

checkLocationAccuracy() async {
  bool locationPermission = await Permission.locationWhenInUse.isGranted;
  if (!locationPermission) {
    return false;
  }
  final status = await Geolocator.getLocationAccuracy();
  bool locationaccuracyflag = true;
  switch (status) {
    case LocationAccuracyStatus.reduced:
      locationaccuracyflag = false;
      break;
    case LocationAccuracyStatus.precise:
      locationaccuracyflag = true;
      break;
    case LocationAccuracyStatus.unknown:
      locationaccuracyflag = false;
      break;
  }
  return locationaccuracyflag;
}

class Failure {
  final String message;

  Failure([this.message = 'An unexpected error occurred']);
}

class LeaveListData {
  DateTime fromDate = DateTime.now();
  DateTime toDate = DateTime.now();
  TextEditingController reason = TextEditingController();
  String days = "0";
  String dropdownvalue = 'Full Day';
}

class ShareFile {
  static final Map<String, File> _cache = {};

  static Future<File> loadNetwork(String url) async {
    if (_cache.containsKey(url)) return _cache[url]!;

    final response = await http.get(Uri.parse(url));
    if (response.statusCode != 200) {
      throw Exception('Failed to load file: $url');
    }

    final bytes = response.bodyBytes;
    final file = await _storeFile(url, bytes);
    _cache[url] = file;
    return file;
  }

  static Future<File> _storeFile(String url, List<int> bytes) async {
    String filename;
    try {
      final uri = Uri.parse(url);
      filename = path.basename(uri.path.isNotEmpty ? uri.path : url);
    } catch (_) {
      filename = path.basename(url);
    }
    final dir = await getApplicationDocumentsDirectory();
    final file = File('${dir.path}/$filename');
    await file.writeAsBytes(bytes, flush: true);
    return file;
  }
}

double getSafeRadius(String? radius) {
  final value = double.tryParse(radius ?? '');
  if (value == null || value.isNaN || value <= 0) {
    return 50.0; // fallback radius
  }
  return value;
}

Future<String> getBatteryOptimizationStatus() async {
  try {
    // Battery optimization is Android-only concept
    if (!Platform.isAndroid) return 'off';

    var status = await Permission.ignoreBatteryOptimizations.status;
    return status.isGranted ? 'off' : 'on';
  } catch (e) {
    debugPrint('Error getting battery optimization status: $e');
    return 'unknown';
  }
}

Future<String> getBatterySaverStatus() async {
  try {
    final Battery battery = Battery();
    bool isInBatterySaveMode = await battery.isInBatterySaveMode;
    return isInBatterySaveMode ? 'on' : 'off';
  } catch (e) {
    debugPrint('Error getting battery saver status: $e');
    // Return 'off' as default on error (common on iOS if not supported)
    return 'off';
  }
}
