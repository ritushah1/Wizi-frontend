import 'package:flutter/widgets.dart';

class SizeConfig {
  static final SizeConfig _instance = SizeConfig._internal();
  factory SizeConfig() => _instance;
  SizeConfig._internal();

  static MediaQueryData? _mediaQueryData;

  static double screenWidth = 0;
  static double screenHeight = 0;

  static double blockSizeHorizontal = 0;
  static double blockSizeVertical = 0;

  static double _safeAreaHorizontal = 0;
  static double _safeAreaVertical = 0;
  static double safeBlockHorizontal = 0;
  static double safeBlockVertical = 0;

  static bool isTablet = false;

  // 🔹 Base design width (standard mobile width)
  static const double _designWidth = 375.0;

  void init(BuildContext context) {
    _mediaQueryData = MediaQuery.of(context);

    screenWidth = _mediaQueryData!.size.width;
    screenHeight = _mediaQueryData!.size.height;

    blockSizeHorizontal = screenWidth / 100;
    blockSizeVertical = screenHeight / 100;

    _safeAreaHorizontal = _mediaQueryData!.padding.left + _mediaQueryData!.padding.right;
    _safeAreaVertical = _mediaQueryData!.padding.top + _mediaQueryData!.padding.bottom;

    safeBlockHorizontal = (screenWidth - _safeAreaHorizontal) / 100;
    safeBlockVertical = (screenHeight - _safeAreaVertical) / 100;

    isTablet = screenWidth >= 600;
  }

  /// 🔹 Controlled font scale factor
  /// Prevents fonts from exploding on tablets
  static double get fontScale {
    final rawScale = screenWidth / _designWidth;

    // Clamp keeps scaling subtle and professional
    return rawScale.clamp(0.85, 1.18);
  }
}

/// Extensions for ultra-concise sizing syntax
extension SizeConfigExtension on num {
  /// Percent of screen height
  double get h => this * SizeConfig.blockSizeVertical;

  /// Percent of screen width (use for spacing/layout only)
  double get w => this * SizeConfig.blockSizeHorizontal;

  /// Percent of safe screen width
  double get sh => this * SizeConfig.safeBlockHorizontal;

  /// Percent of safe screen height
  double get sv => this * SizeConfig.safeBlockVertical;

  /// 🔹 Improved SP scaling (design-based, not percentage-based)
  double get sp => this * SizeConfig.fontScale;
}
