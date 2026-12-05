import 'dart:io';
import 'package:device_info_plus/device_info_plus.dart';
import 'package:android_id/android_id.dart';

class DeviceIdentifier {
  static Future<String> getUniqueDeviceId() async {
    try {
      if (Platform.isAndroid) {
        const androidIdPlugin = AndroidId();
        final id = await androidIdPlugin.getId();
        return id ?? '';
      } else if (Platform.isIOS) {
        final deviceInfo = DeviceInfoPlugin();
        final iosInfo = await deviceInfo.iosInfo;
        return iosInfo.identifierForVendor ?? '';
      }

      return '';
    } catch (e) {
      return '';
    }
  }

  /// Returns device ID formatted as " (deviceId)" or empty string if unavailable
  static Future<String> getFormattedDeviceId() async {
    try {
      final deviceId = await getUniqueDeviceId();

      if (deviceId.isNotEmpty) {
        return ' ($deviceId)';
      }

      return '';
    } catch (e) {
      return '';
    }
  }
}
