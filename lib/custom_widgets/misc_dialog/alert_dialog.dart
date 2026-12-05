import 'package:flutter/material.dart';
import 'package:hrms/base/app_colors.dart';

class AlertDialogBoxWidget extends StatelessWidget {
  const AlertDialogBoxWidget(
      {Key? key, required this.onPressedNo, required this.text, required this.onPressedYes})
      : super(key: key);

  final VoidCallback onPressedNo, onPressedYes;
  final String text;

  @override
  Widget build(BuildContext context) {
    return Center(
        child: Card(
          elevation: 15.0,
          color: Colors.transparent,
          child: Container(
            height: MediaQuery.of(context).size.height * 0.25,
            width: MediaQuery.of(context).size.width * 0.8,
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(25),
              boxShadow: const [
                BoxShadow(color: Colors.black, spreadRadius: 1.5),
              ],
              color: Colors.white,
              // border:
            ),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                SizedBox(
                  height: 70,
                  width: 70,
                  child: Image.asset("assets/images/alert_icon.png"),
                ),
                Text(
                  text,
                  style: const TextStyle(
                    fontSize: 20.0,
                  ),
                ),
                Row(mainAxisAlignment: MainAxisAlignment.spaceAround, children: [
                  MaterialButton(
                    onPressed: onPressedNo,
                    child: const Text(
                      "No",
                      style: TextStyle(
                        fontSize: 18.0,
                        color: Colors.white,
                      ),
                    ),
                    color: AppColors.primaryColor,
                    elevation: 5.0,
                  ),
                  MaterialButton(
                    onPressed: onPressedYes,
                    child: const Text(
                      "Yes",
                      style: TextStyle(
                        fontSize: 18.0,
                        color: AppColors.primaryColor,
                      ),
                    ),
                    color: Colors.white,
                    elevation: 5.0,
                  ),
                ])
              ],
            ),
          ),
        ),
    );
  }
}

class SingleButtonAlertDialog extends StatelessWidget {
  const SingleButtonAlertDialog(
      {Key? key, required this.onPressed, required this.text, required this.buttonText})
      : super(key: key);
  final VoidCallback onPressed;
  final String text, buttonText;
  @override
  Widget build(BuildContext context) {
    return WillPopScope(
      onWillPop: () async => false,
      child: Center(
        child: Card(
          elevation: 15.0,
          color: Colors.transparent,
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Container(
                width: MediaQuery.of(context).size.width * 0.8,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(25),
                  boxShadow: const [
                    BoxShadow(color: Colors.black, spreadRadius: 1.5),
                  ],
                  color: Colors.white,
                  // border:
                ),
                child: Padding(
                  padding: const EdgeInsets.all(8.0),
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                    crossAxisAlignment: CrossAxisAlignment.center,
                    children: [
                      const SizedBox(
                        height: 10,
                      ),
                      SizedBox(
                        height: 50,
                        child: Image.asset(
                          'assets/images/login_icon.png',
                        ),
                      ),
                      const SizedBox(
                        height: 10,
                      ),
                      const Divider(
                        thickness: 1,
                      ),
                      const SizedBox(
                        height: 30,
                      ),
                      Padding(
                        padding: const EdgeInsets.all(2.0),
                        child: Text(
                          text,
                          style: const TextStyle(
                            fontSize: 20.0,
                          ),
                          textAlign: TextAlign.center,
                        ),
                      ),
                      const SizedBox(
                        height: 30,
                      ),
                      ConstrainedBox(
                        constraints: const BoxConstraints(minWidth: 110, minHeight: 40),
                        child: MaterialButton(
                          shape: const RoundedRectangleBorder(
                              borderRadius: BorderRadius.all(Radius.circular(10))),
                          onPressed: onPressed,
                          child: Text(
                            buttonText,
                            style: const TextStyle(
                              fontSize: 18.0,
                              color: Colors.white,
                            ),
                          ),
                          color: AppColors.primaryColor,
                          elevation: 5.0,
                        ),
                      ),
                      const SizedBox(
                        height: 10,
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
