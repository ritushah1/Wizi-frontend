import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:hrms/base/permission_const.dart';
import 'package:hrms/provider/permission/permission_provider.dart';
import 'package:intl/intl.dart';
import 'package:lottie/lottie.dart';
import 'package:hrms/base/app_colors.dart';
import 'package:provider/provider.dart';
import '../../../../responsive_ui/responsive_ui.dart';
import '../../../base/constants.dart';
import '../../../base/session_expire_alert.dart';
import '../../misc/empty_widget.dart';
import '../../misc/user_image_alt.dart';
import '../../../main.dart';
import '../../../models/NewBirthdayModel.dart';
import '../../../network/network.dart';
import 'birthday_wish_screen.dart';

class BirthdayScreen extends StatefulWidget {
  @override
  State<BirthdayScreen> createState() => _BirthdayScreenState();
}

class _BirthdayScreenState extends State<BirthdayScreen> {
  bool _loading = false;
  List<Data> birthdayList = [];

  static const String _birthdayCacheKey = 'birthday_data';

  @override
  void initState() {
    WidgetsBinding.instance.addPostFrameCallback((_) {
      Network().setCurrentMenuPermission(
            FromPermissionName.birthdayList,
          );
    });
    getBirthdayList();
    super.initState();
  }

  Future getBirthdayList() async {
    if (mounted) {
      setState(() {
        _loading = true;
      });
    }
    var result = await checkConnectivity();
    if (result) {
      try {
        String messageUrl = AppColors.baseURL + birthdayUrl;

        await Network().getBirthdayList(messageUrl).then((resp) async {
          if (resp.status == 200) {
            birthdayList.clear();
            if (resp.data!.isEmpty) {
              setState(() {
                _loading = false;
              });
              return;
            }

            resp.data!.forEach((Data data) {
              if (["Today", "Tomorrow", "Yesterday"].contains(data.day)) {
                birthdayList.add(data);
              }
            });

            birthdayList.sort((a, b) {
              final order = ["Yesterday", "Today", "Tomorrow"];
              final comparison = order.indexOf(a.day!) - order.indexOf(b.day!);

              if (comparison == 0) {
                // Preserve the original order if "day" values are the same
                return 0;
              }

              return comparison;
            });
            if (mounted) {
              setState(() {
                _loading = false;
              });
            }
          } else if (resp.status == sessionTimeout) {
            setState(() {
              _loading = false;
            });
            SessionExpireAlert().show(context);
          } else {
            if (mounted) {
              setState(() {
                _loading = false;
              });
            }
          }
        }).whenComplete(() {
          if (mounted) {
            setState(() {
              _loading = false;
            });
          }
        });
      } on SocketException {
        if (mounted) {
          setState(() {
            _loading = false;
          });
        }
        ScaffoldMessenger.of(context).showSnackBar(const SnackBar(
          content: Text(
            'Check Your Internet Connection',
            textAlign: TextAlign.center,
          ),
          duration: Duration(seconds: 2),
        ));
      } catch (e) {
        if (mounted) {
          setState(() {
            _loading = false;
          });
        }
        ScaffoldMessenger.of(context).showSnackBar(const SnackBar(
          content: Text(
            'Error occur while loading data!',
            textAlign: TextAlign.center,
          ),
          duration: Duration(seconds: 2),
        ));
      }
    } else {
      if (mounted) {
        setState(() {
          _loading = false;
        });
      }
      customToast(AppColors.connectError);
    }
  }

  String formatDate(String inputDate) {
    // Parse the input date string
    final parsedDate = DateTime.parse(inputDate);

    // Format the date in "dd-MM-yyyy" format
    final formattedDate = DateFormat('dd-MMM').format(parsedDate);

    return formattedDate;
  }

  @override
  Widget build(BuildContext context) {
    double height = MediaQuery.of(context).size.height;
    return Scaffold(
      appBar: AppBar(
        title: Text(
          'Birthdays List',
          style: setAppBarStyle(context),
        ),
        leadingWidth: MediaQuery.of(context).size.width * 0.10,
        centerTitle: true,
        toolbarHeight: responsiveUi().adjustHeight(height) * 0.05,
        iconTheme: setIconThemeStyle(context),
      ),
      body: _loading
          ? const Center(
              child: CircularProgressIndicator(),
            )
          : birthdayList.isEmpty
              ? const EmptyWidget(msg: 'No data available!')
              : SingleChildScrollView(
                  child: Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 8),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        ListView.builder(
                          physics: const NeverScrollableScrollPhysics(),
                          itemCount: birthdayList.length,
                          shrinkWrap: true,
                          itemBuilder: (context, index) {
                            String currentDate = birthdayList[index].day!;
                            String previousDate = '';
                            if (index != 0) {
                              previousDate = birthdayList[index - 1].day!;
                            }
                            if (currentDate != previousDate) {
                              return Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Padding(
                                    padding: const EdgeInsets.only(left: 16.0, top: 20),
                                    child: Text(
                                      "$currentDate",
                                      style: const TextStyle(fontSize: 17, color: Colors.grey),
                                    ),
                                  ),
                                  WidgetListTile(index, currentDate),
                                ],
                              );
                            } else {
                              return Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  WidgetListTile(index, currentDate),
                                ],
                              );
                            }
                          },
                        )
                      ],
                    ),
                  ),
                ),
    );
  }

  WidgetListTile(int index, String currentDate) {
    return Padding(
      padding: const EdgeInsets.only(top: 8),
      child: Material(
        borderRadius: BorderRadius.circular(10),
        elevation: 3,
        child: Stack(
          children: [
            ListTile(
              onTap: Provider.of<PermissionProvider>(context, listen: false).sendBirthdayWishVisible
                  ? () async {
                      var result = await checkConnectivity();
                      if (result) {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (context) => BirthdayMessageScreen(
                              name: birthdayList[index].displayName!,
                              image: birthdayList[index].photo == null ? '' : birthdayList[index].photo!,
                              number: birthdayList[index].userNumber!,
                              dob: birthdayList[index].employeeJoiningDetailsDob!,
                            ),
                          ),
                        );
                      } else {
                        customToast(AppColors.connectError);
                      }
                    }
                  : null,
              shape: RoundedRectangleBorder(
                  side: const BorderSide(width: 1.5, color: AppColors.primaryBtnColor),
                  borderRadius: BorderRadius.circular(10)),
              leading: birthdayList[index].photo == null || birthdayList[index].photo!.isEmpty
                  ? UserImageAlt(
                      radius: 25, birthdayList[index].displayName.toString(), MediaQuery.of(context).size.width * 0.04)
                  : CircleAvatar(
                      radius: 25,
                      backgroundImage: NetworkImage(
                        "${AppColors.baseURL}uploads/user/photo/${birthdayList[index].photo!}",
                      ),
                    ),
              title: Text(
                "${birthdayList[index].displayName}",
                style: setMenuTextStyle(context),
              ),
              subtitle: Text("${formatDate(birthdayList[index].employeeJoiningDetailsDob!)}"),
              trailing: Padding(
                padding: const EdgeInsets.all(5.0),
                child: Column(
                  mainAxisSize: MainAxisSize.max,
                  crossAxisAlignment: CrossAxisAlignment.center,
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    currentDate == "Today"
                        ? Flexible(
                            child: Image.asset(
                              "assets/images/Group 375.png",
                              fit: BoxFit.contain,
                            )
                                .animate(onPlay: (controller) => controller.repeat())
                                .shimmer(duration: 1700.ms, color: Colors.amberAccent)
                                .animate() // this wraps the previous Animate in another Animate
                                .fadeIn(duration: 1200.ms, curve: Curves.easeOutQuad),
                          )
                        : Flexible(
                            child: Image.asset(
                              "assets/images/Group 375.png",
                              fit: BoxFit.contain,
                            ),
                          ),
                  ],
                ),
              ),
            ),
            Visibility(
              visible: currentDate == 'Today',
              child: Positioned(
                bottom: -5,
                left: 0,
                child: Lottie.network('https://lottie.host/d5eda878-922a-42b3-8847-49587b4e1ea9/xlLzeNA8QA.json',
                    height: MediaQuery.of(context).size.width * 0.1, width: MediaQuery.of(context).size.width * 0.1),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
