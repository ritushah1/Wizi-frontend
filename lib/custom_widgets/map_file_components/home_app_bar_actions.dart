import 'package:flutter/material.dart';
import 'package:hrms/base/common_methods.dart';
import 'package:hrms/main.dart' show checkConnectivity;
import 'package:hrms/responsive_ui/responsive_ui.dart';
import 'package:hrms/screens/misc/notification_screen.dart';
import 'package:hrms/screens/misc/privacyPolicyScreen.dart';
import 'package:hrms/screens/misc/user_inbox/user_inbox_widget.dart';

class HomeAppBarActions extends StatelessWidget {
  final String inboxCount;
  final int totalNotifications;
  final bool isInternetEnable;
  final VoidCallback onNotificationClear;

  const HomeAppBarActions({
    Key? key,
    required this.inboxCount,
    required this.totalNotifications,
    required this.isInternetEnable,
    required this.onNotificationClear,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    double height = MediaQuery.of(context).size.height;
    double width = MediaQuery.of(context).size.width;

    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceEvenly,
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        PopupMenuButton(
          position: PopupMenuPosition.under,
          itemBuilder: (context) => [
            const PopupMenuItem(
              value: 0,
              child: Text(
                "Privacy Policy",
                textAlign: TextAlign.start,
              ),
            ),
          ],
          onSelected: (result) async {
            if (result == 0) {
              var hasConnection = await checkConnectivity();
              if (!hasConnection) {
                connectionToast(context);
                return;
              }
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => const PrivacyPolicy(),
                ),
              );
            }
          },
          child: const Icon(Icons.more_vert),
        ),
        const SizedBox(width: 15),
        InkWell(
          onTap: () {
            final double topPadding =
                MediaQuery.of(context).padding.top + responsiveUi().adjustHeight(height) * 0.06;
            showGeneralDialog(
              context: context,
              barrierDismissible: true,
              barrierLabel: 'Inbox',
              barrierColor: Colors.black.withOpacity(0.05),
              transitionDuration: const Duration(milliseconds: 150),
              pageBuilder: (context, anim1, anim2) {
                return Align(
                  alignment: Alignment.topRight,
                  child: Padding(
                    padding: EdgeInsets.only(top: topPadding, right: 4.0),
                    child: Material(
                      color: Colors.transparent,
                      child: UserInboxWidget(),
                    ),
                  ),
                );
              },
            );
          },
          child: Stack(
            children: [
              const Icon(Icons.inbox),
              Visibility(
                visible: inboxCount != "0",
                child: Positioned(
                  right: 0,
                  top: 0,
                  child: Container(
                    height: responsiveUi().adjustWidth(width) * 0.04,
                    width: responsiveUi().adjustWidth(width) * 0.04,
                    decoration: const BoxDecoration(
                      shape: BoxShape.circle,
                      color: Colors.black,
                    ),
                    child: Center(
                      child: Padding(
                        padding: const EdgeInsets.all(2.0),
                        child: FittedBox(
                          child: Text(inboxCount),
                        ),
                      ),
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
        const SizedBox(width: 15),
        InkWell(
          onTap: () async {
            var hasConnection = await checkConnectivity();
            if (!hasConnection) {
              connectionToast(context);
              return;
            }
            Navigator.push(
              context,
              MaterialPageRoute(
                builder: (context) => const NotificationScreen(fromNotification: false),
              ),
            ).then((_) {
              onNotificationClear();
            });
          },
          child: Stack(
            children: [
              const Icon(Icons.notifications),
              Visibility(
                visible: totalNotifications > 0,
                child: Positioned(
                  right: 0,
                  top: 0,
                  child: Container(
                    height: responsiveUi().adjustWidth(width) * 0.04,
                    width: responsiveUi().adjustWidth(width) * 0.04,
                    decoration: const BoxDecoration(
                      shape: BoxShape.circle,
                      color: Colors.black,
                    ),
                    child: Center(
                      child: Padding(
                        padding: const EdgeInsets.all(2.0),
                        child: FittedBox(
                          child: Text("$totalNotifications"),
                        ),
                      ),
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
        const SizedBox(width: 15),
      ],
    );
  }
}
