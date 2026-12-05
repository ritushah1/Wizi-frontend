import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:hrms/base/app_colors.dart';

class responsiveUi {
  // Responsive Width
  double adjustWidth(double width) {
    if (width >= 600) {
      return width *= 0.7;
    } else {
      return width;
    }
  }

  // Responsive Height
  double adjustHeight(double height) {
    if (height >= 900) {
      return height *= 1;
    } else {
      return height;
    }
  }

  // Responsive increase Width
  double IncreaseWidth(double width) {
    if (width > 600) {
      return width *= 1.0;
    } else {
      return width;
    }
  }

  double IncreaseHeight(double height) {
    if (height > 900) {
      return height *= 1.6;
    } else {
      return height;
    }
  }
}

TextStyle setMenuTextStyle(context) {
  if (MediaQuery.of(context).size.width >= 600) {
    return TextStyle(
      fontSize: MediaQuery.of(context).size.width * 0.028,
      color: AppColors.primaryColor,
    );
  } else {
    return TextStyle(
      fontSize: MediaQuery.of(context).size.width * 0.043,
      color: AppColors.primaryColor,
    );
  }
}

TextStyle setTitleStylee(context) {
  if (MediaQuery.of(context).size.width >= 600) {
    return TextStyle(
      color: Colors.white,
      fontSize: MediaQuery.of(context).size.width * 0.028,
    );
  } else {
    return TextStyle(
      color: Colors.white,
      fontSize: MediaQuery.of(context).size.width * 0.031,
    );
  }
}

double setBottomBarTextStyle(context) {
  if (MediaQuery.of(context).size.width >= 600) {
    return MediaQuery.of(context).size.width * 0.028;
  } else {
    return MediaQuery.of(context).size.width * 0.038;
  }
}

TextStyle setHomePunchInPunchOut(context) {
  if (MediaQuery.of(context).size.width >= 600) {
    return TextStyle(
      fontSize: MediaQuery.of(context).size.width * 0.028,
      color: AppColors.secondaryColor,
    );
  } else {
    return TextStyle(
      fontSize: MediaQuery.of(context).size.width * 0.038,
      color: AppColors.secondaryColor,
    );
  }
}

TextStyle setTitleStyle(context) {
  if (MediaQuery.of(context).size.width >= 600) {
    return TextStyle(
      fontSize: MediaQuery.of(context).size.width * 0.028,
    );
  } else {
    return TextStyle(
      fontSize: MediaQuery.of(context).size.width * 0.038,
    );
  }
}

TextStyle setGreyTitleStyle(context) {
  if (MediaQuery.of(context).size.width >= 600) {
    return TextStyle(
      color: Colors.grey[500]!,
      fontSize: MediaQuery.of(context).size.width * 0.028,
    );
  } else {
    return TextStyle(
      color: Colors.grey[500]!,
      fontSize: MediaQuery.of(context).size.width * 0.038,
    );
  }
}

TextStyle setBigTitleStyle(context) {
  if (MediaQuery.of(context).size.width >= 600) {
    return TextStyle(
      fontSize: MediaQuery.of(context).size.width * 0.038,
    );
  } else {
    return TextStyle(
      fontSize: MediaQuery.of(context).size.width * 0.048,
    );
  }
}

TextStyle setBigTitleStyle1(context) {
  if (MediaQuery.of(context).size.width >= 600) {
    return TextStyle(
      fontSize: MediaQuery.of(context).size.width * 0.04,
    );
  } else {
    return TextStyle(
      fontSize: MediaQuery.of(context).size.width * 0.05,
    );
  }
}

TextStyle setBiggerTitleStyle(context) {
  if (MediaQuery.of(context).size.width >= 600) {
    return TextStyle(
      fontSize: MediaQuery.of(context).size.width * 0.045,
    );
  } else {
    return TextStyle(
      fontSize: MediaQuery.of(context).size.width * 0.055,
    );
  }
}

TextStyle setGreySubTitleStyle(context) {
  if (MediaQuery.of(context).size.width >= 600) {
    return TextStyle(
      color: Colors.grey[500]!,
      fontSize: MediaQuery.of(context).size.width * 0.028,
    );
  } else {
    return TextStyle(
      color: Colors.grey[500]!,
      fontSize: MediaQuery.of(context).size.width * 0.035,
    );
  }
}

TextStyle setGreySub2TitleStyle(context) {
  if (MediaQuery.of(context).size.width >= 600) {
    return TextStyle(
      color: Colors.grey[500]!,
      fontSize: MediaQuery.of(context).size.width * 0.024,
    );
  } else {
    return TextStyle(
      color: Colors.grey[500]!,
      fontSize: MediaQuery.of(context).size.width * 0.030,
    );
  }
}

TextStyle setButtonTextStyle(context) {
  if (MediaQuery.of(context).size.width >= 600) {
    return TextStyle(
      color: Colors.white,
      fontSize: MediaQuery.of(context).size.width * 0.028,
    );
  } else {
    return TextStyle(
      color: Colors.white,
      fontSize: MediaQuery.of(context).size.width * 0.038,
    );
  }
}

TextStyle setSubTitleStyle(context) {
  if (MediaQuery.of(context).size.width >= 600) {
    return TextStyle(
      color: Colors.grey,
      fontSize: MediaQuery.of(context).size.width * 0.028,
    );
  } else {
    return TextStyle(
      color: Colors.grey,
      fontSize: MediaQuery.of(context).size.width * 0.038,
    );
  }
}

TextStyle setTeamTextStyle(context) {
  if (MediaQuery.of(context).size.width >= 600) {
    return TextStyle(
      fontSize: MediaQuery.of(context).size.width * 0.028,
      color: Colors.black,
      fontFamily: 'NunitoSans',
    );
  } else {
    return TextStyle(
      fontSize: MediaQuery.of(context).size.width * 0.038,
      color: Colors.black,
      fontFamily: 'NunitoSans',
    );
  }
}

TextStyle setAppBarStyle(context) {
  if (MediaQuery.of(context).size.width >= 600) {
    return TextStyle(
      fontSize: MediaQuery.of(context).size.width * 0.035,
    );
  } else {
    return TextStyle(
      fontSize: MediaQuery.of(context).size.width * 0.053,
    );
  }
}

TextStyle setAppBarColoredStyle(context) {
  if (MediaQuery.of(context).size.width >= 600) {
    return TextStyle(
      fontSize: MediaQuery.of(context).size.width * 0.035,
      color: Colors.black,
    );
  } else {
    return TextStyle(
      fontSize: MediaQuery.of(context).size.width * 0.053,
      color: Colors.black,
    );
  }
}

TextStyle setChangePasswordTitleStyle(context) {
  if (MediaQuery.of(context).size.width >= 600) {
    return TextStyle(
      fontSize: MediaQuery.of(context).size.width * 0.050,
      color: AppColors.secondaryColor,
    );
  } else {
    return TextStyle(
      fontSize: MediaQuery.of(context).size.width * 0.063,
      color: AppColors.secondaryColor,
    );
  }
}

IconButton setIconStyle(context, {IconData? icon, VoidCallback? onTap}) {
  if (MediaQuery.of(context).size.width >= 600) {
    return IconButton(
      padding: EdgeInsets.symmetric(
        horizontal: MediaQuery.of(context).size.width * 0.035,
        vertical: MediaQuery.of(context).size.height * 0.006,
      ),
      icon: Icon(
        icon,
        size: MediaQuery.of(context).size.width / 20,
      ),
      onPressed: onTap,
    );
  } else {
    return IconButton(
      padding: EdgeInsets.symmetric(horizontal: MediaQuery.of(context).size.width * 0.038),
      icon: Icon(
        icon,
        size: MediaQuery.of(context).size.width / 15,
      ),
      onPressed: onTap,
    );
  }
}

IconThemeData setIconThemeStyle(context) {
  if (MediaQuery.of(context).size.width >= 600) {
    return IconThemeData(
      size: MediaQuery.of(context).size.width / 26,
      color: Colors.white,
    );
  } else {
    return const IconThemeData(
      color: Colors.white,
    );
  }
}

TextStyle homeTitleFont(context) {
  if (MediaQuery.of(context).size.width >= 600) {
    return TextStyle(fontSize: MediaQuery.of(context).size.width * 0.028, fontWeight: FontWeight.w900);
  } else {
    return TextStyle(fontSize: MediaQuery.of(context).size.width * 0.030, fontWeight: FontWeight.w900);
  }
}

Widget setActionIconStyle(
  BuildContext context, {
  IconData? icon,
  VoidCallback? onTap,
  bool isLoading = false,
}) {
  final width = MediaQuery.sizeOf(context).width;
  final height = MediaQuery.sizeOf(context).height;

  final isTablet = width >= 600;

  final radius = isTablet ? 30.0 : 25.0;
  final iconSize = isTablet ? width / 20 : width / 15;
  final horizontalPadding = isTablet ? width * 0.02 : 0.0;
  final verticalPadding = isTablet ? height * 0.002 : height * 0.004;

  Widget iconWidget = Icon(
    icon,
    size: iconSize,
    color: AppColors.iconColor,
  );

  if (isLoading) {
    iconWidget = iconWidget
        .animate(onPlay: (controller) => controller.repeat())
        .shimmer(duration: const Duration(milliseconds: 500));
  }

  return Padding(
    padding: EdgeInsets.symmetric(
      horizontal: horizontalPadding,
      vertical: verticalPadding,
    ),
    child: Material(
      color: Colors.white,
      shape: const CircleBorder(),
      child: InkWell(
        customBorder: const CircleBorder(),
        onTap: isLoading ? null : onTap,
        child: SizedBox(
          width: radius * 2,
          height: radius * 2,
          child: Center(child: iconWidget),
        ),
      ),
    ),
  );
}

TextStyle setLeaveApplicationTextStyle(context, Color color) {
  if (MediaQuery.of(context).size.width >= 600) {
    return TextStyle(fontSize: MediaQuery.of(context).size.width * 0.030, color: color);
  } else {
    return TextStyle(fontSize: MediaQuery.of(context).size.width * 0.030, color: color);
  }
}

TextStyle setLocationTextStyle(context) {
  if (MediaQuery.of(context).size.width >= 600) {
    return TextStyle(
      color: Colors.grey[600],
      fontWeight: FontWeight.w600,
      fontSize: MediaQuery.of(context).size.width * 0.030,
    );
  } else {
    return TextStyle(
      color: Colors.grey[600],
      fontWeight: FontWeight.w600,
      fontSize: MediaQuery.of(context).size.width * 0.043,
    );
  }
}

TextStyle setPunchInOutButtonStyle(context) {
  if (MediaQuery.of(context).size.width >= 600) {
    return const TextStyle(
      color: Colors.white,
      fontWeight: FontWeight.bold,
      fontSize: 40,
    );
  } else {
    return const TextStyle(
      color: Colors.white,
      fontWeight: FontWeight.bold,
      fontSize: 20,
    );
  }
}

Color onColor = Colors.green;
Color offColor = Colors.red;

Widget PunchInOutButton(context, {Widget? child}) {
  var value = 0.0;
  if (MediaQuery.of(context).size.width >= 600) {
    return Container(
      height: 70,
      width: 200,
      padding: const EdgeInsets.all(5),
      decoration: BoxDecoration(color: Color.lerp(offColor, onColor, value), borderRadius: BorderRadius.circular(50)),
      child: child,
    );
  } else {
    return Container(
      height: null,
      width: 120,
      padding: const EdgeInsets.all(5),
      decoration: BoxDecoration(color: Color.lerp(offColor, onColor, value), borderRadius: BorderRadius.circular(50)),
      child: child,
    );
  }
}

TextStyle setFilterTextStyle(context) {
  if (MediaQuery.of(context).size.width >= 600) {
    return const TextStyle(
      color: Colors.black,
      fontSize: 36,
    );
  } else {
    return const TextStyle(
      color: Colors.black,
      fontSize: 20,
    );
  }
}

IconButton setCloseIconStyle(context) {
  if (MediaQuery.of(context).size.width >= 600) {
    return IconButton(
      onPressed: () {
        Navigator.pop(context);
      },
      // alignment: Alignment.center,
      icon: const Icon(Icons.close, size: 50),
    );
  } else {
    return IconButton(
      onPressed: () {
        Navigator.pop(context);
      },
      // alignment: Alignment.center,
      icon: const Icon(Icons.close),
    );
  }
}

EdgeInsets setPaddingStyle(context) {
  if (MediaQuery.of(context).size.width >= 600) {
    return EdgeInsets.symmetric(
      horizontal: MediaQuery.of(context).size.width * 0.22,
    );
  } else {
    return const EdgeInsets.all(40);
  }
}

EdgeInsets setTextFormPaddingStyle(context) {
  if (MediaQuery.of(context).size.width >= 600) {
    return const EdgeInsets.symmetric(horizontal: 5, vertical: 15);
  } else {
    return const EdgeInsets.symmetric(vertical: 5);
  }
}

IconButton setRefreshIconStyle(context, {IconData? icon, VoidCallback? onTap}) {
  if (MediaQuery.of(context).size.width >= 600) {
    return IconButton(
      padding: EdgeInsets.symmetric(
        horizontal: MediaQuery.of(context).size.width * 0.050,
        vertical: MediaQuery.of(context).size.height * 0.002,
      ),
      alignment: Alignment.center,
      icon: Icon(
        icon,
        color: AppColors.iconColor,
        size: MediaQuery.of(context).size.width / 20,
      ),
      onPressed: onTap,
    );
  } else {
    return IconButton(
      padding: EdgeInsets.symmetric(horizontal: MediaQuery.of(context).size.width * 0.035),
      alignment: Alignment.center,
      icon: Icon(
        icon,
        color: AppColors.iconColor,
        size: MediaQuery.of(context).size.width / 15,
      ),
      onPressed: onTap,
    );
  }
}

TextStyle setBirthdaynameStyle(context) {
  if (MediaQuery.of(context).size.width >= 600) {
    return TextStyle(
      color: Colors.black,
      fontSize: MediaQuery.of(context).size.width * 0.026,
    );
  } else {
    return TextStyle(
      color: Colors.black,
      fontSize: MediaQuery.of(context).size.width * 0.032,
    );
  }
}

TextStyle setChatNotificationStyle(context) {
  if (MediaQuery.of(context).size.width >= 600) {
    return TextStyle(
      color: Colors.white,
      fontSize: MediaQuery.of(context).size.width * 0.026,
    );
  } else {
    return TextStyle(
      color: Colors.white,
      fontSize: MediaQuery.of(context).size.width * 0.034,
    );
  }
}

TextStyle setErrorTextStyle(context) {
  if (MediaQuery.of(context).size.width >= 600) {
    return TextStyle(
      color: Colors.red.shade700,
      fontSize: MediaQuery.of(context).size.width * 0.028,
    );
  } else {
    return TextStyle(
      color: Colors.red.shade700,
      fontSize: MediaQuery.of(context).size.width * 0.0335,
    );
  }
}
