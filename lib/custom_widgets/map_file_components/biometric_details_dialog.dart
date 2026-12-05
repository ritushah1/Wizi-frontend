import 'package:flutter/material.dart';
import 'package:hrms/base/app_colors.dart';
import 'package:hrms/responsive_ui/responsive_ui.dart';

Future<void> showBiometricDetailsDialog(
  BuildContext context, {
  required String bioMetricCode,
  required String bioMetricSerialNo,
}) {
  return showDialog(
    context: context,
    builder: (context) {
      return AlertDialog(
        shape: ContinuousRectangleBorder(borderRadius: BorderRadius.circular(30)),
        title: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(
              "Biometric Details",
              style: setBigTitleStyle1(context).copyWith(color: AppColors.primaryColor),
            ),
            GestureDetector(
              onTap: () {
                Navigator.pop(context);
              },
              child: Container(
                decoration:
                    BoxDecoration(border: Border.all(color: AppColors.primaryColor), shape: BoxShape.circle),
                child: const Padding(
                  padding: EdgeInsets.all(1.0),
                  child: Icon(
                    Icons.clear,
                    color: AppColors.primaryColor,
                    size: 20,
                  ),
                ),
              ),
            )
          ],
        ),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  "Biometric Code ",
                  style: setGreySub2TitleStyle(context),
                ),
                Text(
                  bioMetricCode,
                  style: setTitleStyle(context),
                ),
              ],
            ),
            const SizedBox(width: 10),
            const Divider(color: Colors.grey),
            const SizedBox(width: 10),
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  "Biometric Serial No.",
                  style: setGreySub2TitleStyle(context),
                ),
                Text(
                  bioMetricSerialNo.replaceAll(',', ', '),
                  style: setTitleStyle(context),
                ),
              ],
            ),
          ],
        ),
      );
    },
  );
}
