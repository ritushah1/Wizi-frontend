import 'package:flutter/material.dart';
import 'package:hrms/base/app_colors.dart';
import 'package:hrms/responsive_ui/size_config.dart';

/// Centralized text styles for the HRMS application
/// All text styles are responsive and support dark mode
///
/// Usage: context.headingLarge or context.bodyMedium
extension ResponsiveTextTheme on BuildContext {
  // ============================================================================
  // THEME HELPERS
  // ============================================================================

  bool get isDarkMode => Theme.of(this).brightness == Brightness.dark;

  Color get primaryTextColor => isDarkMode ? Colors.white : const Color(0xFF212121);

  Color get secondaryTextColor => isDarkMode ? Colors.grey[400]! : const Color(0xFF616161);

  Color get tertiaryTextColor => isDarkMode ? Colors.grey[500]! : const Color(0xFF9E9E9E);

  Color get disabledTextColor => isDarkMode ? Colors.grey[600]! : const Color(0xFFBDBDBD);

  // ============================================================================
  // HEADING STYLES (Display & Headlines)
  // ============================================================================

  /// Extra large heading - 28sp, Bold
  /// Use for: Main page titles, splash screens
  TextStyle get headingXLarge => TextStyle(
        fontSize: 28.sp,
        fontWeight: FontWeight.w700,
        color: primaryTextColor,
        fontFamily: 'Inter',
        height: 1.2,
      );

  /// Large heading - 24sp, Bold
  /// Use for: Section titles, dialog titles
  TextStyle get headingLarge => TextStyle(
        fontSize: 24.sp,
        fontWeight: FontWeight.w700,
        color: primaryTextColor,
        fontFamily: 'Inter',
        height: 1.3,
      );

  /// Medium heading - 20sp, SemiBold
  /// Use for: Card titles, subsection headers
  TextStyle get headingMedium => TextStyle(
        fontSize: 20.sp,
        fontWeight: FontWeight.w600,
        color: primaryTextColor,
        fontFamily: 'Inter',
        height: 1.3,
      );

  /// Small heading - 18sp, SemiBold
  /// Use for: List section headers, small card titles
  TextStyle get headingSmall => TextStyle(
        fontSize: 18.sp,
        fontWeight: FontWeight.w600,
        color: primaryTextColor,
        fontFamily: 'Inter',
        height: 1.4,
      );

  // ============================================================================
  // BODY TEXT STYLES
  // ============================================================================

  /// Large body text - 16sp, Regular
  /// Use for: Main content, descriptions
  TextStyle get bodyLarge => TextStyle(
        fontSize: 16.sp,
        fontWeight: FontWeight.w400,
        color: primaryTextColor,
        fontFamily: 'Inter',
        height: 1.5,
      );

  /// Medium body text - 14sp, Regular
  /// Use for: Standard text, form labels
  TextStyle get bodyMedium => TextStyle(
        fontSize: 14.sp,
        fontWeight: FontWeight.w400,
        color: primaryTextColor,
        fontFamily: 'Inter',
        height: 1.5,
      );

  /// Small body text - 12sp, Regular
  /// Use for: Helper text, timestamps
  TextStyle get bodySmall => TextStyle(
        fontSize: 12.sp,
        fontWeight: FontWeight.w400,
        color: secondaryTextColor,
        fontFamily: 'Inter',
        height: 1.4,
      );

  // ============================================================================
  // LABEL STYLES (Medium weight text)
  // ============================================================================

  /// Large label - 16sp, Medium
  /// Use for: Emphasized labels, tab labels
  TextStyle get labelLarge => TextStyle(
        fontSize: 16.sp,
        fontWeight: FontWeight.w500,
        color: primaryTextColor,
        fontFamily: 'Inter',
        height: 1.4,
      );

  /// Medium label - 14sp, Medium
  /// Use for: Form field labels, list item titles
  TextStyle get labelMedium => TextStyle(
        fontSize: 14.sp,
        fontWeight: FontWeight.w500,
        color: primaryTextColor,
        fontFamily: 'Inter',
        height: 1.4,
      );

  /// Small label - 12sp, Medium
  /// Use for: Chips, badges, small buttons
  TextStyle get labelSmall => TextStyle(
        fontSize: 12.sp,
        fontWeight: FontWeight.w500,
        color: secondaryTextColor,
        fontFamily: 'Inter',
        height: 1.3,
      );

  // ============================================================================
  // CAPTION STYLES (Small, secondary text)
  // ============================================================================

  /// Medium caption - 12sp, Regular
  /// Use for: Captions, metadata, hints
  TextStyle get captionMedium => TextStyle(
        fontSize: 12.sp,
        fontWeight: FontWeight.w400,
        color: tertiaryTextColor,
        fontFamily: 'Inter',
        height: 1.3,
      );

  /// Small caption - 10sp, Regular
  /// Use for: Very small text, legal text
  TextStyle get captionSmall => TextStyle(
        fontSize: 10.sp,
        fontWeight: FontWeight.w400,
        color: tertiaryTextColor,
        fontFamily: 'Inter',
        height: 1.2,
      );

  // ============================================================================
  // BUTTON STYLES
  // ============================================================================

  /// Large button text - 16sp, SemiBold
  TextStyle get buttonLarge => TextStyle(
        fontSize: 16.sp,
        fontWeight: FontWeight.w600,
        color: Colors.white,
        fontFamily: 'Inter',
        letterSpacing: 0.5,
      );

  /// Medium button text - 14sp, SemiBold
  TextStyle get buttonMedium => TextStyle(
        fontSize: 14.sp,
        fontWeight: FontWeight.w600,
        color: Colors.white,
        fontFamily: 'Inter',
        letterSpacing: 0.5,
      );

  /// Small button text - 12sp, SemiBold
  TextStyle get buttonSmall => TextStyle(
        fontSize: 12.sp,
        fontWeight: FontWeight.w600,
        color: Colors.white,
        fontFamily: 'Inter',
        letterSpacing: 0.3,
      );

  // ============================================================================
  // APP BAR STYLES
  // ============================================================================

  /// App bar title - 20sp, SemiBold, White
  TextStyle get appBarTitle => TextStyle(
        fontSize: 20.sp,
        fontWeight: FontWeight.w600,
        color: Colors.white,
        fontFamily: 'Inter',
      );

  /// App bar subtitle - 14sp, Regular, White
  TextStyle get appBarSubtitle => TextStyle(
        fontSize: 14.sp,
        fontWeight: FontWeight.w400,
        color: Colors.white.withOpacity(0.9),
        fontFamily: 'Inter',
      );

  // ============================================================================
  // MENU STYLES
  // ============================================================================

  /// Menu category header - 16sp, SemiBold, Gray, Uppercase
  /// Uses Plus Jakarta Sans font with letter spacing
  TextStyle get menuCategoryHeader => TextStyle(
        fontSize: 13.sp,
        fontWeight: FontWeight.w700,
        color: const Color(0xFF444651),
        letterSpacing: 0.8,
        fontFamily: 'PlusJakartaSans',
        height: 1.5, // 24px line height / 16px font size
      );

  /// Menu list item title - 15sp, Bold
  TextStyle get menuListItemTitle => TextStyle(
        fontSize: 15.sp,
        fontWeight: FontWeight.w700,
        color: primaryTextColor,
        letterSpacing: 0,
        fontFamily: 'Inter',
      );

  /// Menu grid item title - 11sp, Bold
  TextStyle get menuGridItemTitle => TextStyle(
        fontSize: 11.sp,
        fontWeight: FontWeight.w700,
        color: const Color(0xFF424242),
        letterSpacing: 0,
        fontFamily: 'Inter',
      );

  // ============================================================================
  // FORM STYLES
  // ============================================================================

  /// Form field text - 14sp, Regular
  TextStyle get formFieldText => TextStyle(
        fontSize: 14.sp,
        fontWeight: FontWeight.w400,
        color: primaryTextColor,
        fontFamily: 'Inter',
      );

  /// Form field label - 14sp, Medium
  TextStyle get formFieldLabel => TextStyle(
        fontSize: 14.sp,
        fontWeight: FontWeight.w500,
        color: secondaryTextColor,
        fontFamily: 'Inter',
      );

  /// Form field hint - 14sp, Regular, Light gray
  TextStyle get formFieldHint => TextStyle(
        fontSize: 14.sp,
        fontWeight: FontWeight.w400,
        color: tertiaryTextColor,
        fontFamily: 'Inter',
      );

  /// Form field error - 12sp, Regular, Red
  TextStyle get formFieldError => TextStyle(
        fontSize: 12.sp,
        fontWeight: FontWeight.w400,
        color: Colors.red.shade700,
        fontFamily: 'Inter',
      );

  // ============================================================================
  // STATUS & NOTIFICATION STYLES
  // ============================================================================

  /// Success text - 14sp, Medium, Green
  TextStyle get successText => TextStyle(
        fontSize: 14.sp,
        fontWeight: FontWeight.w500,
        color: Colors.green.shade700,
        fontFamily: 'Inter',
      );

  /// Warning text - 14sp, Medium, Orange
  TextStyle get warningText => TextStyle(
        fontSize: 14.sp,
        fontWeight: FontWeight.w500,
        color: Colors.orange.shade700,
        fontFamily: 'Inter',
      );

  /// Error text - 14sp, Medium, Red
  TextStyle get errorText => TextStyle(
        fontSize: 14.sp,
        fontWeight: FontWeight.w500,
        color: Colors.red.shade700,
        fontFamily: 'Inter',
      );

  /// Info text - 14sp, Medium, Blue
  TextStyle get infoText => TextStyle(
        fontSize: 14.sp,
        fontWeight: FontWeight.w500,
        color: Colors.blue.shade700,
        fontFamily: 'Inter',
      );

  // ============================================================================
  // CARD STYLES
  // ============================================================================

  /// Card title - 16sp, SemiBold
  TextStyle get cardTitle => TextStyle(
        fontSize: 16.sp,
        fontWeight: FontWeight.w600,
        color: primaryTextColor,
        fontFamily: 'Inter',
      );

  /// Card subtitle - 14sp, Regular
  TextStyle get cardSubtitle => TextStyle(
        fontSize: 14.sp,
        fontWeight: FontWeight.w400,
        color: secondaryTextColor,
        fontFamily: 'Inter',
      );

  /// Card caption - 12sp, Regular
  TextStyle get cardCaption => TextStyle(
        fontSize: 12.sp,
        fontWeight: FontWeight.w400,
        color: tertiaryTextColor,
        fontFamily: 'Inter',
      );

  // ============================================================================
  // LIST STYLES
  // ============================================================================

  /// List item title - 16sp, Medium
  TextStyle get listItemTitle => TextStyle(
        fontSize: 16.sp,
        fontWeight: FontWeight.w500,
        color: primaryTextColor,
        fontFamily: 'Inter',
      );

  /// List item subtitle - 14sp, Regular
  TextStyle get listItemSubtitle => TextStyle(
        fontSize: 14.sp,
        fontWeight: FontWeight.w400,
        color: secondaryTextColor,
        fontFamily: 'Inter',
      );

  /// List item trailing - 12sp, Medium
  TextStyle get listItemTrailing => TextStyle(
        fontSize: 12.sp,
        fontWeight: FontWeight.w500,
        color: tertiaryTextColor,
        fontFamily: 'Inter',
      );

  // ============================================================================
  // SPECIAL PURPOSE STYLES
  // ============================================================================

  /// Punch in/out text - 14sp, Medium, Primary color
  TextStyle get punchInOutText => TextStyle(
        fontSize: 14.sp,
        fontWeight: FontWeight.w500,
        color: AppColors.primaryColor,
        fontFamily: 'Inter',
      );

  /// Location text - 14sp, SemiBold, Gray
  TextStyle get locationText => TextStyle(
        fontSize: 14.sp,
        fontWeight: FontWeight.w600,
        color: const Color(0xFF757575),
        fontFamily: 'Inter',
      );

  /// Badge text - 10sp, Bold, White
  TextStyle get badgeText => TextStyle(
        fontSize: 10.sp,
        fontWeight: FontWeight.w700,
        color: Colors.white,
        fontFamily: 'Inter',
      );

  /// Link text - 14sp, Medium, Primary color, Underline
  TextStyle get linkText => TextStyle(
        fontSize: 14.sp,
        fontWeight: FontWeight.w500,
        color: AppColors.primaryColor,
        fontFamily: 'Inter',
        decoration: TextDecoration.underline,
      );

  // ============================================================================
  // UTILITY METHODS
  // ============================================================================

  /// Create a custom text style with specific properties
  TextStyle customStyle({
    required double fontSize,
    FontWeight? fontWeight,
    Color? color,
    double? height,
    double? letterSpacing,
    String fontFamily = 'Inter',
  }) {
    return TextStyle(
      fontSize: fontSize.sp,
      fontWeight: fontWeight ?? FontWeight.w400,
      color: color ?? primaryTextColor,
      height: height,
      letterSpacing: letterSpacing,
      fontFamily: fontFamily,
    );
  }

  /// Apply primary color to any text style
  TextStyle withPrimaryColor(TextStyle style) {
    return style.copyWith(color: AppColors.primaryColor);
  }

  /// Apply secondary color to any text style
  TextStyle withSecondaryColor(TextStyle style) {
    return style.copyWith(color: secondaryTextColor);
  }

  /// Make any text style bold
  TextStyle toBold(TextStyle style) {
    return style.copyWith(fontWeight: FontWeight.w700);
  }

  /// Make any text style italic
  TextStyle toItalic(TextStyle style) {
    return style.copyWith(fontStyle: FontStyle.italic);
  }
}
