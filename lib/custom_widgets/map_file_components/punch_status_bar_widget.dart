import 'dart:ui' as ui;

import 'package:flutter/material.dart';
import 'package:hrms/base/app_colors.dart';
import 'package:hrms/responsive_ui/responsive_ui.dart';
import 'package:skeletonizer/skeletonizer.dart';

/// Bottom bar displayed on the home screen that shows:
/// - Location label + punch in/out times
/// - Biometric card (when isBiometric == "1")
/// - Animated punch button (when isBiometric == "0")
class PunchStatusBar extends StatelessWidget {
  final String? punchInOutLocation;
  final dynamic punchInTime;
  final dynamic punchOutTime;

  /// "0" = mobile punch, "1" = biometric, "-1" = default
  final String isBiometric;
  final String bioMetricCode;
  final String bioMetricSerialNo;
  final bool isInternetEnable;

  /// Animation value 0.0 → 1.0 driving the punch button colour/icon.
  final double animValue;

  final Color onColor;
  final Color offColor;
  final IconData onIcon;
  final IconData offIcon;

  final VoidCallback onPunchButtonTap;
  final VoidCallback onBiometricTap;

  const PunchStatusBar({
    Key? key,
    required this.punchInOutLocation,
    required this.punchInTime,
    required this.punchOutTime,
    required this.isBiometric,
    required this.bioMetricCode,
    required this.bioMetricSerialNo,
    required this.isInternetEnable,
    required this.animValue,
    required this.onColor,
    required this.offColor,
    required this.onIcon,
    required this.offIcon,
    required this.onPunchButtonTap,
    required this.onBiometricTap,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    double height = MediaQuery.of(context).size.height;
    double width = MediaQuery.of(context).size.width;

    return SizedBox(
      width: width,
      child: Column(
        children: [
          // ─── Location & Punch Times ───────────────────────────────
          Container(
            color: Colors.white,
            width: width,
            padding: EdgeInsets.symmetric(
              horizontal: 0.030 * responsiveUi().IncreaseWidth(width),
              vertical: 0.020 * responsiveUi().IncreaseHeight(height),
            ),
            child: Column(
              children: [
                Text(
                  "Location",
                  style: setTitleStyle(context),
                ),
                Text(
                  punchInOutLocation ?? "",
                  textAlign: TextAlign.center,
                  style: setLocationTextStyle(context),
                ),
              ],
            ),
          ),

          // ─── Punch In / Punch Out Times + Button ─────────────────
          Container(
            color: Colors.white,
            padding: const EdgeInsets.fromLTRB(8.0, 8.0, 8.0, 5.0),
            width: width,
            child: Column(
              children: [
                Row(
                  crossAxisAlignment: CrossAxisAlignment.center,
                  mainAxisAlignment: MainAxisAlignment.spaceAround,
                  children: [
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.center,
                      children: [
                        Text("Punch In", style: setTitleStyle(context)),
                        (punchInTime == null || punchInTime == '')
                            ? Text("-- : --", style: setHomePunchInPunchOut(context))
                            : Text(punchInTime, style: setHomePunchInPunchOut(context)),
                      ],
                    ),
                    Column(
                      children: [
                        Text("Punch Out", style: setTitleStyle(context)),
                        (punchOutTime == null || punchOutTime == '')
                            ? Text("-- : --", style: setHomePunchInPunchOut(context))
                            : Text(punchOutTime, style: setHomePunchInPunchOut(context)),
                      ],
                    ),
                  ],
                ),

                // ─── Biometric Card ───────────────────────────────
                Visibility(
                  visible: isBiometric == "1",
                  child: Padding(
                    padding: EdgeInsets.symmetric(vertical: height * 0.01),
                    child: GestureDetector(
                      onTap: onBiometricTap,
                      child: Container(
                        decoration: BoxDecoration(
                          color: Colors.green,
                          borderRadius: BorderRadius.circular(15.0),
                        ),
                        margin: EdgeInsets.symmetric(
                            horizontal: MediaQuery.of(context).size.width * 0.09),
                        padding: const EdgeInsets.all(8),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            IntrinsicHeight(
                              child: Row(
                                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                                children: [
                                  Expanded(
                                    child: Column(
                                      crossAxisAlignment: CrossAxisAlignment.start,
                                      children: [
                                        Text(
                                          "Biometric Code ",
                                          style: setGreySub2TitleStyle(context)
                                              .copyWith(color: Colors.white70),
                                        ),
                                        Text(
                                          bioMetricCode,
                                          overflow: TextOverflow.ellipsis,
                                          style: setButtonTextStyle(context),
                                        ),
                                      ],
                                    ),
                                  ),
                                  const SizedBox(width: 5),
                                  const VerticalDivider(color: Colors.white),
                                  const SizedBox(width: 5),
                                  Expanded(
                                    flex: 2,
                                    child: Column(
                                      crossAxisAlignment: CrossAxisAlignment.start,
                                      children: [
                                        Text(
                                          "Biometric Serial No.",
                                          style: setGreySub2TitleStyle(context)
                                              .copyWith(color: Colors.white70),
                                        ),
                                        Text(
                                          bioMetricSerialNo.replaceAll(',', ', '),
                                          overflow: TextOverflow.ellipsis,
                                          style: setButtonTextStyle(context),
                                        ),
                                      ],
                                    ),
                                  ),
                                ],
                              ),
                            )
                          ],
                        ),
                      ),
                    ),
                  ),
                ),

                // ─── Animated Punch Button (mobile attendance) ────
                Visibility(
                  visible: isInternetEnable && isBiometric == "0",
                  child: Center(
                    child: GestureDetector(
                      onTap: onPunchButtonTap,
                      child: Container(
                        padding: const EdgeInsets.all(5),
                        margin: const EdgeInsets.all(8),
                        width: width >= 600 ? 200 : 120,
                        height: width >= 600 ? 70 : null,
                        decoration: BoxDecoration(
                          color: Color.lerp(offColor, onColor, animValue),
                          borderRadius: BorderRadius.circular(50),
                        ),
                        child: Stack(
                          children: <Widget>[
                            Transform.translate(
                              offset: Offset(10 * (1 - animValue), 1),
                              child: Opacity(
                                opacity: animValue.clamp(0.0, 1.0),
                                child: Text("out", style: setPunchInOutButtonStyle(context)),
                              ),
                            ),
                            Transform.translate(
                              offset: Offset(10 * animValue, 0),
                              child: Opacity(
                                opacity: (1 - animValue).clamp(0.0, 1.0),
                                child: Container(
                                  padding: const EdgeInsets.only(right: 10),
                                  alignment: Alignment.centerRight,
                                  height: width >= 600 ? 60 : 30,
                                  child: Text("in", style: setPunchInOutButtonStyle(context)),
                                ),
                              ),
                            ),
                            Transform.translate(
                              offset: width >= 600
                                  ? Offset(130 * animValue, 0)
                                  : Offset(80 * animValue, 0),
                              child: Transform.rotate(
                                angle: ui.lerpDouble(0, 2 * 3.14, animValue)!,
                                child: Container(
                                  height: width >= 600 ? 60 : 30,
                                  width: width >= 600 ? 60 : 30,
                                  alignment: Alignment.center,
                                  decoration: const BoxDecoration(
                                    shape: BoxShape.circle,
                                    color: Colors.white,
                                  ),
                                  child: Stack(
                                    children: <Widget>[
                                      Opacity(
                                        opacity: animValue.clamp(0.0, 1.0),
                                        child: Icon(
                                          offIcon,
                                          color: onColor,
                                          size: width >= 600 ? 52 : 26,
                                        ),
                                      ),
                                      Opacity(
                                        opacity: (1 - animValue).clamp(0.0, 1.0),
                                        child: Icon(
                                          onIcon,
                                          color: offColor,
                                          size: width >= 600 ? 52 : 26,
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

/// Loading skeleton shown while attendance data is being fetched.
class PunchStatusBarSkeleton extends StatelessWidget {
  final bool wasOffline;
  final bool loading;

  const PunchStatusBarSkeleton({
    Key? key,
    required this.wasOffline,
    required this.loading,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    double height = MediaQuery.of(context).size.height;
    double width = MediaQuery.of(context).size.width;

    return Column(
      children: [
        Skeletonizer(
          child: SizedBox(
            width: width,
            child: Column(
              children: [
                Container(
                  color: Colors.white,
                  width: width,
                  padding: EdgeInsets.symmetric(
                    horizontal: 0.030 * responsiveUi().IncreaseWidth(width),
                    vertical: 0.020 * responsiveUi().IncreaseHeight(height),
                  ),
                  child: Column(
                    children: [
                      Skeleton.keep(
                        child: Text("Location", style: setTitleStyle(context)),
                      ),
                      Text(
                        'sssssssssssssssssssssssssss'
                        '\nssssssssssssssssss',
                        style: setLocationTextStyle(context),
                        textAlign: TextAlign.center,
                      ),
                    ],
                  ),
                ),
                Container(
                  color: Colors.white,
                  padding: const EdgeInsets.fromLTRB(8.0, 8.0, 8.0, 5.0),
                  width: width,
                  child: Column(
                    children: [
                      Row(
                        crossAxisAlignment: CrossAxisAlignment.center,
                        mainAxisAlignment: MainAxisAlignment.spaceAround,
                        children: [
                          Column(
                            crossAxisAlignment: CrossAxisAlignment.center,
                            children: [
                              Skeleton.keep(
                                child: Text("Punch In", style: setTitleStyle(context)),
                              ),
                              Text("-- : --", style: setHomePunchInPunchOut(context)),
                            ],
                          ),
                          Column(
                            children: [
                              Skeleton.keep(
                                child: Text("Punch Out", style: setTitleStyle(context)),
                              ),
                              Text("-- : --", style: setHomePunchInPunchOut(context)),
                            ],
                          ),
                        ],
                      ),
                      Padding(
                        padding: const EdgeInsets.all(8),
                        child: Bone.text(
                          width: 120,
                          style: const TextStyle(fontSize: 40),
                          borderRadius: BorderRadius.circular(50),
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
        if (wasOffline && !loading)
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
            decoration: const BoxDecoration(color: Color(0xFF1C1B1F)),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.center,
              mainAxisAlignment: MainAxisAlignment.center,
              children: const [
                Icon(Icons.wifi_off_rounded, color: Colors.white, size: 20),
                SizedBox(width: 12),
                Flexible(
                  child: Text(
                    AppColors.connectError,
                    style: TextStyle(color: Colors.white),
                  ),
                ),
              ],
            ),
          ),
      ],
    );
  }
}
