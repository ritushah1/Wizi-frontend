import 'package:flutter/material.dart';

import '../../responsive_ui/responsive_ui.dart';

class CustomWidget extends StatelessWidget {
  IconData icon;
  String title;
  Color? color, txtcolor;
  VoidCallback onTap;
  bool isVerical;
  int visitCount;
  bool alreadyCheckedIn;
  bool loading;

  CustomWidget(
    this.icon,
    this.title,
    this.color,
    this.txtcolor,
    this.onTap, {
    this.isVerical = true,
    this.alreadyCheckedIn = false,
    this.loading = false,
    this.visitCount = 0,
  });

  @override
  Widget build(BuildContext context) {
    double width = MediaQuery.of(context).size.width;
    return InkWell(
      onTap: onTap,
      child: isVerical
          ? Column(
              crossAxisAlignment: CrossAxisAlignment.center,
              mainAxisAlignment: MainAxisAlignment.center,
              children: <Widget>[
                CircleAvatar(
                  backgroundColor: visitCount > 0 && title == "Check-In"
                      ? Colors.green
                      : title == "Check-Out"
                          ? Colors.red
                          : color,
                  radius: MediaQuery.of(context).size.width >= 600 ? 32.0 : 24.0,
                  child: Icon(
                    icon,
                    color: Colors.white,
                    size: MediaQuery.of(context).size.width >= 600
                        ? responsiveUi().adjustWidth(width) / 20
                        : responsiveUi().adjustWidth(width) / 15,
                  ),
                ),
                Text(
                  title,
                  style: setTitleStyle(context),
                ),
              ],
            )
          : Row(
              children: [
                CircleAvatar(
                  backgroundColor: title == "Check-In" && !alreadyCheckedIn && !loading
                      ? Colors.green
                      : title == "Check-Out"
                          ? Colors.red
                          : color,
                  radius: MediaQuery.of(context).size.width >= 600 ? 32.0 : 24.0,
                  child: Icon(
                    icon,
                    color: Colors.white,
                    size: MediaQuery.of(context).size.width >= 600
                        ? responsiveUi().adjustWidth(width) / 20
                        : responsiveUi().adjustWidth(width) / 15,
                  ),
                ),
                const SizedBox(width: 5),
                Expanded(
                  child: Text(title, style: setTitleStyle(context)),
                ),
              ],
            ),
    );
  }
}
