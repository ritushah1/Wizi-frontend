import 'package:app_settings/app_settings.dart';
import 'package:flutter/material.dart';
import 'package:hrms/custom_widgets/custom_elevated_btn.dart';
import 'package:hrms/responsive_ui/responsive_ui.dart';

class LocationPermissionWidgte extends StatefulWidget {
  const LocationPermissionWidgte({super.key});

  @override
  State<LocationPermissionWidgte> createState() => _LocationPermissionWidgteState();
}

class _LocationPermissionWidgteState extends State<LocationPermissionWidgte> {
  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.end,
      children: [
        Text(
          "Please check your location permission. And try again.",
          style: setTitleStyle(context),
        ),
        const SizedBox(height: 10),
        KElevatedBtn(
          onPressed: () async {
            AppSettings.openAppSettings(type: AppSettingsType.location);
            Navigator.pop(context);
          },
          btnText: "Continue",
        )
      ],
    );
  }
}
