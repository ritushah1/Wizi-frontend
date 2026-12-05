import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:hrms/base/permission_const.dart';
import 'package:hrms/provider/permission/permission_provider.dart';
import 'package:intl/intl.dart';
import 'package:hrms/base/app_colors.dart';
import 'package:hrms/custom_widgets/misc/user_image_alt.dart';
import 'package:provider/provider.dart';

import '../../../../responsive_ui/responsive_ui.dart';
import '../../../base/constants.dart';
import '../../../base/session_expire_alert.dart';
import '../../misc/empty_widget.dart';
import '../../../main.dart';
import '../../../models/WorkAnniversaryModel.dart';
import '../../../network/network.dart';
import 'anniversary_wish_screen.dart';

class WorkAnniversaryScreen extends StatefulWidget {
  @override
  State<WorkAnniversaryScreen> createState() => _WorkAnniversaryScreenState();
}

class _WorkAnniversaryScreenState extends State<WorkAnniversaryScreen> {
  bool _loading = false;
  List<Data> workAnniversaryList = [];
  static const String _anniversaryCacheKey = 'anniversary_data';

  @override
  void initState() {
    WidgetsBinding.instance.addPostFrameCallback((_) {
      Network().setCurrentMenuPermission(
            FromPermissionName.workAnniversaryList,
          );
    });
    getAnniversaryList();
    super.initState();
  }

  Future getAnniversaryList() async {
    if (mounted) {
      setState(() {
        _loading = true;
      });
    }

    var result = await checkConnectivity();
    if (result) {
      try {
        String url = AppColors.baseURL + workAnniversaryUrl;

        await Network().getAnniversaryList(url).then((resp) async {
          if (resp.status == 200) {
            workAnniversaryList.clear();
            if (resp.data!.isEmpty) {
              setState(() {
                _loading = false;
              });
              return;
            }

            resp.data!.forEach((Data data) {
              if (["Today", "Tomorrow", "Yesterday"].contains(data.day)) {
                workAnniversaryList.add(data);
              }
            });

            workAnniversaryList.sort((a, b) {
              final order = ["Yesterday", "Today", "Tomorrow"];
              final comparison = order.indexOf(a.day!) - order.indexOf(b.day!);

              if (comparison == 0) {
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
    final formattedDate = DateFormat('dd-MM-yyyy').format(parsedDate);

    return formattedDate;
  }

  @override
  Widget build(BuildContext context) {
    double height = MediaQuery.of(context).size.height;
    return Scaffold(
      appBar: AppBar(
        title: Text(
          'Work Anniversary',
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
          : workAnniversaryList.isEmpty
              ? const EmptyWidget(msg: 'No data available!')
              : SingleChildScrollView(
                  child: Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 8),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        ListView.builder(
                          physics: const NeverScrollableScrollPhysics(),
                          itemCount: workAnniversaryList.length,
                          shrinkWrap: true,
                          itemBuilder: (context, index) {
                            String currentDate = workAnniversaryList[index].day!;
                            String previousDate = '';
                            if (index != 0) {
                              previousDate = workAnniversaryList[index - 1].day!;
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
              onTap: Provider.of<PermissionProvider>(context, listen: false).sendWorkAnniversaryWishVisible
                  ? () async {
                      var result = await checkConnectivity();
                      if (result) {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (context) => AnniversaryWishScreen(
                              name: workAnniversaryList[index].displayName!,
                              image: workAnniversaryList[index].photo == null ? '' : workAnniversaryList[index].photo!,
                              number: workAnniversaryList[index].userNumber!,
                              dob: workAnniversaryList[index].employeeJoiningDetailsJoiningDate!,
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
              leading: workAnniversaryList[index].photo == null || workAnniversaryList[index].photo!.isEmpty
                  ? UserImageAlt(
                      radius: 25,
                      workAnniversaryList[index].displayName.toString(),
                      MediaQuery.of(context).size.width * 0.04)
                  : CircleAvatar(
                      radius: 25,
                      backgroundImage: NetworkImage(
                        "${AppColors.baseURL}uploads/user/photo/${workAnniversaryList[index].photo!}",
                      ),
                    ),
              title: Text(
                "${workAnniversaryList[index].displayName}",
                style: setMenuTextStyle(context),
              ),
              subtitle: Text("${formatDate(workAnniversaryList[index].employeeJoiningDetailsJoiningDate!)}"),
              trailing: Padding(
                padding: const EdgeInsets.all(2.0),
                child: Column(
                  mainAxisSize: MainAxisSize.max,
                  crossAxisAlignment: CrossAxisAlignment.center,
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    currentDate == "Today"
                        ? Flexible(
                            child: Image.asset(
                              "assets/images/work.png",
                              fit: BoxFit.contain,
                            )
                                .animate(onPlay: (controller) => controller.repeat())
                                .shimmer(duration: 1700.ms, color: Colors.amberAccent)
                                .animate() // this wraps the previous Animate in another Animate
                                .fadeIn(duration: 1200.ms, curve: Curves.easeOutQuad),
                          )
                        : Flexible(
                            child: Image.asset(
                              "assets/images/work.png",
                              fit: BoxFit.contain,
                            ),
                          ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
