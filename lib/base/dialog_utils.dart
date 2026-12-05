import 'dart:io';

import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:hrms/base/constants.dart';
import 'package:hrms/responsive_ui/responsive_ui.dart';

import 'app_colors.dart';

void showOkCancelAlertDialog({
  required BuildContext context,
  String? message,
  String okButtonTitle = "Ok",
  String cancelButtonTitle = "Cancel",
  Function? cancelButtonAction,
  Function? okButtonAction,
  bool isCancelEnable = true,
}) {
  showDialog(
    barrierDismissible: isCancelEnable,
    context: context,
    builder: (context) {
      if (Platform.isIOS) {
        return _showOkCancelCupertinoAlertDialog(
            context, message!, okButtonTitle, cancelButtonTitle, okButtonAction!, isCancelEnable, cancelButtonAction!);
      } else {
        return _showOkCancelMaterialAlertDialog(
            context, message!, okButtonTitle, cancelButtonTitle, okButtonAction!, isCancelEnable, cancelButtonAction!);
      }
    },
  );
}

AlertDialog _showOkCancelMaterialAlertDialog(BuildContext context, String message, String okButtonTitle,
    String cancelButtonTitle, Function okButtonAction, bool isCancelEnable, Function cancelButtonAction) {
  return AlertDialog(
      title: const Text(AppColors.appName),
      content: Text(message),
      actions: isCancelEnable
          ? _okCancelActions(
              context: context,
              okButtonTitle: okButtonTitle,
              cancelButtonTitle: cancelButtonTitle,
              okButtonAction: okButtonAction,
              isCancelEnable: isCancelEnable,
              cancelButtonAction: cancelButtonAction,
            )
          : _okAction(context: context, okButtonAction: okButtonAction, okButtonTitle: okButtonTitle));
}

CupertinoAlertDialog _showOkCancelCupertinoAlertDialog(
  BuildContext context,
  String message,
  String okButtonTitle,
  String cancelButtonTitle,
  Function okButtonAction,
  bool isCancelEnable,
  Function cancelButtonAction,
) {
  return CupertinoAlertDialog(
      title: const Text(AppColors.appName),
      content: Text(message),
      actions: isCancelEnable
          ? _okCancelActions(
              context: context,
              okButtonTitle: okButtonTitle,
              cancelButtonTitle: cancelButtonTitle,
              okButtonAction: okButtonAction,
              isCancelEnable: isCancelEnable,
              cancelButtonAction: cancelButtonAction,
            )
          : _okAction(context: context, okButtonAction: okButtonAction, okButtonTitle: okButtonTitle));
}

List<Widget> _okCancelActions({
  required BuildContext context,
  String? okButtonTitle,
  String? cancelButtonTitle,
  Function? okButtonAction,
  bool isCancelEnable = true,
  Function? cancelButtonAction,
}) {
  return <Widget>[
    Platform.isIOS
        ? CupertinoDialogAction(
            isDestructiveAction: true,
            child: Text(cancelButtonTitle!),
            onPressed: cancelButtonAction == null
                ? () {
                    Navigator.of(context).pop();
                  }
                : () {
                    Navigator.of(context).pop();
                    cancelButtonAction();
                  },
          )
        : TextButton(
            child: Text(cancelButtonTitle!),
            onPressed: cancelButtonAction == null
                ? () {
                    Navigator.of(context).pop();
                  }
                : () {
                    Navigator.of(context).pop();
                    cancelButtonAction();
                  },
          ),
    Platform.isIOS
        ? CupertinoDialogAction(
            child: Text(okButtonTitle!),
            onPressed: () {
              Navigator.of(context).pop();
              okButtonAction!();
            },
          )
        : TextButton(
            child: Text(okButtonTitle!),
            onPressed: () {
              Navigator.of(context).pop();
              okButtonAction!();
            },
          ),
  ];
}

List<Widget> _okAction({required BuildContext context, String? okButtonTitle, Function? okButtonAction}) {
  return <Widget>[
    Platform.isIOS
        ? CupertinoDialogAction(
            child: Text(okButtonTitle!),
            onPressed: () {
              Navigator.of(context).pop();
              okButtonAction!();
            },
          )
        : TextButton(
            child: Text(okButtonTitle!),
            onPressed: () {
              Navigator.of(context).pop();
              okButtonAction!();
            },
          ),
  ];
}

class MyInternetDialog extends StatefulWidget {
  final VoidCallback? onRetryPressed;

  const MyInternetDialog({
    super.key,
    required this.onRetryPressed,
  });

  @override
  State<MyInternetDialog> createState() => _InternetDialogState();
}

class _InternetDialogState extends State<MyInternetDialog> {
  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.all(Radius.circular(20)),
      ),
      title: Center(
        child: Column(
          children: [
            SizedBox(
              height: 50,
              child: Image.asset('assets/images/login_icon.png'),
            ),
            const Padding(
              padding: EdgeInsets.symmetric(vertical: 5.0),
              child: Divider(thickness: 1),
            ),
          ],
        ),
      ),
      content: Column(
        mainAxisSize: MainAxisSize.min,
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Text(
            "No Internet !",
            style: setMenuTextStyle(context).copyWith(
              color: Colors.red,
              fontSize: 18,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 4),
          const Text(
            "Please enable your Internet",
            style: TextStyle(fontSize: 17),
          ),
        ],
      ),
      actionsAlignment: MainAxisAlignment.center,
      actions: [
        Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            TextButton(
              onPressed: () {
                Navigator.of(context).pop();
              },
              child: const Text('Close'),
            ),
            const SizedBox(width: 12),
            ElevatedButton(
              style: ElevatedButton.styleFrom(
                minimumSize: const Size(60, 40),
                shape: const RoundedRectangleBorder(
                  borderRadius: BorderRadius.all(Radius.circular(10)),
                ),
              ),
              onPressed: widget.onRetryPressed,
              child: const Padding(
                padding: EdgeInsets.all(8.0),
                child: Text('Retry'),
              ),
            ),
          ],
        ),
      ],
    );
  }
}
