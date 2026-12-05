import 'dart:io';
import 'package:flutter/material.dart';
import '../../../../../responsive_ui/responsive_ui.dart';

class MyAlertDialog extends StatelessWidget {
  final String title;
  final String message;
  final void Function()? onConfirmPressed;
  final void Function() onCancelPressed;
  final void Function()? onContinuePunchIN;
  final File? photo;
  final String status;
  final bool isContinuePunchIN;

  MyAlertDialog({
    this.isContinuePunchIN = false,
    this.onContinuePunchIN,
    required this.title,
    required this.message,
    required this.onConfirmPressed,
    required this.onCancelPressed,
    required this.photo,
    required this.status,
  });

  @override
  Widget build(BuildContext context) {
    double width = MediaQuery.of(context).size.width;
    double height = MediaQuery.of(context).size.height;

    return Center(
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Stack(clipBehavior: Clip.none, children: [
            AlertDialog(
              shape:
                  const RoundedRectangleBorder(borderRadius: BorderRadius.all(Radius.circular(20))),
              title: Padding(
                padding: const EdgeInsets.only(top: 8.0),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Flexible(
                      child: Text(
                        title,
                        style: setBigTitleStyle(context).copyWith(fontWeight: FontWeight.bold),
                      ),
                    ),
                    GestureDetector(
                      onTap: onCancelPressed,
                      child: Container(
                          decoration: BoxDecoration(
                              border: Border.all(color: Colors.grey), shape: BoxShape.circle),
                          child: Padding(
                            padding: const EdgeInsets.all(8.0),
                            child: Icon(
                              Icons.clear,
                              color: Colors.redAccent,
                            ),
                          )),
                    )
                  ],
                ),
              ),
              actionsAlignment: MainAxisAlignment.center,
              content: Column(
                mainAxisSize: MainAxisSize.min,
                mainAxisAlignment: MainAxisAlignment.center,
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  Container(
                    height: 0.55 * width,
                    width: 0.55 * width,
                    child: photo != null
                        ? ClipRRect(
                            borderRadius: const BorderRadius.all(Radius.circular(15)),
                            child: Image.file(
                              File(photo!.path),
                              fit: BoxFit.contain,
                            ),
                          )
                        : Container(),
                  ),
                  // const Spacer(),
                  SizedBox(
                    height: 20,
                  ),
                  Flexible(
                      child: Text(
                    message,
                    style: setTitleStyle(context),
                  )),
                ],
              ),
              actions: <Widget>[
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: isContinuePunchIN
                      ? [
                          ElevatedButton(
                              style: ElevatedButton.styleFrom(
                                  padding: const EdgeInsets.all(8),
                                  shape: const RoundedRectangleBorder(
                                      borderRadius: BorderRadius.all(Radius.circular(5)))),
                              child: const Text(
                                'New Punch In',
                                style: TextStyle(color: Colors.white),
                              ),
                              onPressed: onConfirmPressed),
                          ElevatedButton(
                              style: ElevatedButton.styleFrom(
                                  padding: const EdgeInsets.all(8),
                                  shape: const RoundedRectangleBorder(
                                      borderRadius: BorderRadius.all(Radius.circular(5)))),
                              child: const Text(
                                'Continued Punch In',
                                style: TextStyle(color: Colors.white),
                              ),
                              onPressed: onContinuePunchIN),
                        ]
                      : [
                          OutlinedButton(
                              style: OutlinedButton.styleFrom(
                                  minimumSize: const Size(100, 40),
                                  side: const BorderSide(color: Colors.black),
                                  backgroundColor: Colors.transparent,
                                  shape: const RoundedRectangleBorder(
                                      borderRadius: BorderRadius.all(Radius.circular(5)))),
                              child: const Padding(
                                padding: EdgeInsets.all(8.0),
                                child: Text('Cancel', style: TextStyle(color: Colors.red)),
                              ),
                              onPressed: onCancelPressed),
                          ElevatedButton(
                              style: ElevatedButton.styleFrom(
                                  minimumSize: const Size(100, 40),
                                  // backgroundColor: ThemeColors.primaryBtnColor,
                                  shape: const RoundedRectangleBorder(
                                      borderRadius: BorderRadius.all(Radius.circular(5)))),
                              child: const Padding(
                                padding: EdgeInsets.all(8.0),
                                child: Text(
                                  'Confirm',
                                ),
                              ),
                              onPressed: onConfirmPressed),
                        ],
                ),
              ],
            ),
            Positioned.fill(
                child: Align(
              alignment: Alignment.topCenter,
              child: Container(
                height: 0.07 * height,
                width: 0.5 * width,
                decoration: BoxDecoration(
                    color: status == "in" ? Colors.red : Colors.green,
                    borderRadius: const BorderRadius.all(Radius.circular(30))),
                child: Center(
                  child: Text(
                    status == "in" ? "Punch Out" : "Punch In",
                    style: const TextStyle(
                        color: Colors.white,
                        fontWeight: FontWeight.bold,
                        fontSize: 19,
                        decoration: TextDecoration.none),
                  ),
                ),
              ),
            )),
          ]),
        ],
      ),
    );
  }
}
