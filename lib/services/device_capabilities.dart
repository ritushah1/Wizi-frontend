import 'dart:io';
import 'package:device_info_plus/device_info_plus.dart';
import 'package:flutter/foundation.dart';

class DeviceCapabilities {
  static bool? _isLowEnd;

  static Future<bool> isLowEndDevice() async {
    if (_isLowEnd != null) return _isLowEnd!;
    if (!Platform.isAndroid) return _isLowEnd = false;

    final info = await DeviceInfoPlugin().androidInfo;

    // 🔹 Log physical RAM once
    debugPrint('[DeviceCapabilities] Physical RAM: '
        '${info.physicalRamSize} MB');

    // 1️⃣ Android system classification
    if (info.isLowRamDevice == true) {
      debugPrint('[DeviceCapabilities] Classified as LOW END '
          '(Android low-RAM device)');
      return _isLowEnd = true;
    }

    // 2️⃣ OEM hardware flag
    if (info.systemFeatures.contains('android.hardware.ram.low')) {
      debugPrint('[DeviceCapabilities] Classified as LOW END '
          '(OEM ram.low flag)');
      return _isLowEnd = true;
    }

    // 3️⃣ Physical RAM fallback
    if (info.physicalRamSize != null && info.physicalRamSize <= 3072) {
      debugPrint('[DeviceCapabilities] Classified as LOW END '
          '(≤ 3 GB physical RAM)');
      return _isLowEnd = true;
    }

    // 4️⃣ Older Android
    if (info.version.sdkInt <= 29) {
      debugPrint('[DeviceCapabilities] Classified as LOW END '
          '(Android ≤ 10)');
      return _isLowEnd = true;
    }

    debugPrint('[DeviceCapabilities] Classified as NORMAL / HIGH END');
    return _isLowEnd = false;
  }
}
