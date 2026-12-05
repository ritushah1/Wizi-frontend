import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:flutter/scheduler.dart';
import 'package:hrms/base/app_colors.dart';
import 'package:hrms/base/common_methods.dart';
import 'package:hrms/base/common_ui_methods.dart';
import 'package:hrms/base/constants.dart';
import 'package:hrms/base/session_expire_alert.dart';
import 'package:hrms/custom_widgets/misc/empty_widget.dart';
import 'package:hrms/custom_widgets/custom_elevated_btn.dart';
import 'package:hrms/main.dart';
import 'package:hrms/models/menu/org/auth_replace/auth_list_model.dart' as al;
import 'package:hrms/network/network.dart';
import 'package:hrms/responsive_ui/responsive_ui.dart';
import 'package:hrms/screens/menu_screens/org_menu_screen/replace_authorization/auth_replace_screen.dart';

class AuthListScreen extends StatefulWidget {
  final int? userIds;

  const AuthListScreen({super.key, this.userIds});

  @override
  State<AuthListScreen> createState() => _AuthListScreenState();
}

class _AuthListScreenState extends State<AuthListScreen> {
  bool _loading = true;
  int? totalCount = 0;
  var scrollController = ScrollController();
  List<al.Data> dataList = [];

  @override
  void initState() {
    SchedulerBinding.instance.addPostFrameCallback((_) async {
      setState(() {
        _loading = true;
      });
      var result = await checkConnectivity();
      if (result) {
        await _loadData();
      } else {
        connectionToast(context);
      }
    });
    super.initState();
  }

  _loadData() async {
    setState(() {
      _loading = true;
    });
    var result = await checkConnectivity();
    if (result) {
      String url = AppColors.baseURL + authListUrl;
      Map req = {
        "userMasterID": widget.userIds,
      };

      await Network().getAuthDataList(url, jsonEncode(req)).then((resp) {
        if (resp.status == 200) {
          // if (totalCount == 0) {
          //   dataList.clear();
          //   totalCount = resp.totalcount!;
          // }
          dataList.clear();
          resp.data!.forEach((element) {
            dataList.add(element);
          });
          setState(() {
            _loading = false;
          });
        } else if (resp.status == sessionTimeout) {
          setState(() {
            _loading = false;
          });
          SessionExpireAlert().show(context);
        } else {
          setState(() {
            _loading = false;
          });
        }
      }).catchError((e) {
        if (mounted)
          setState(() {
            _loading = false;
          });
      });
    } else {
      setState(() {
        _loading = false;
      });
      connectionToast(context);
    }
  }

  @override
  Widget build(BuildContext context) {
    double height = MediaQuery.of(context).size.height;
    double width = MediaQuery.of(context).size.width;
    return Scaffold(
      appBar: AppBar(
        title: Text(
          "List Authorization",
          style: setAppBarStyle(context),
        ),
        centerTitle: true,
        leadingWidth: MediaQuery.of(context).size.width * 0.10,
        toolbarHeight: responsiveUi().adjustHeight(height) * 0.05,
        iconTheme: IconThemeData(
          size: responsiveUi().adjustWidth(width) * 0.060,
          color: Colors.white,
        ),
        actions: [
          setActionIconStyle(
            context,
            icon: Icons.filter_alt_sharp,
            onTap: () async {
              var result = await checkConnectivity();
              if (result) {
                var data = await showDialog(
                    barrierDismissible: false,
                    context: context,
                    builder: (BuildContext context) => AlertDialog(
                          title: Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Text(
                                "Authorization Filter",
                                style: setFilterTextStyle(context),
                                textAlign: TextAlign.start,
                              ),
                              setCloseIconStyle(context),
                            ],
                          ),
                          insetPadding: setPaddingStyle(context),
                          shape: const RoundedRectangleBorder(
                              borderRadius: const BorderRadius.all(Radius.circular(15.0))),
                          // content: SentimentFilterDialouge(),
                        ));
                if (data != null) {
                  // setState(() {
                  //   startDate = data[paramStartDate];
                  //   endDate = data[paramEndDate];
                  //   mood = data[paramMood];
                  //   startDateCtrl.text = DateFormat("dd-MM-yyyy")
                  //       .format(DateTime.parse(startDate.toString()).toLocal());
                  //   endDateCtrl.text = DateFormat("dd-MM-yyyy")
                  //       .format(DateTime.parse(endDate.toString()).toLocal());
                  //   _page = 1;
                  //   totalCount = 0;
                  //   _loading = true;
                  //   hasNextPage = true;
                  //   loadMore = false;
                  // });
                  await _loadData();
                }
              } else {
                setState(() {
                  _loading = false;
                });
                customToast(AppColors.connectError);
              }
            },
          )
        ],
      ),
      body: Stack(
        children: [
          Visibility(
              visible: !_loading,
              child: dataList.isNotEmpty
                  ? Column(
                      children: [
                        // startDateCtrl.text == null ||
                        //     startDateCtrl.text == "" ||
                        //     endDateCtrl.text == null ||
                        //     endDateCtrl.text == ""
                        //     ? Container()
                        //     : filterCard(),
                        Expanded(
                          child: ListView.builder(
                            shrinkWrap: true,
                            controller: scrollController,
                            itemCount: 1 + dataList.length,
                            itemBuilder: (context, index) {
                              if (_loading == true && index == dataList.length) {
                                return const Padding(
                                  padding: EdgeInsets.only(top: 10.0, bottom: 10),
                                  child: Center(
                                    child: CircularProgressIndicator(),
                                  ),
                                );
                              } else {
                                if (index == 0) {
                                  return Padding(
                                    padding: EdgeInsets.only(
                                        left: MediaQuery.of(context).size.width * 0.02,
                                        right: MediaQuery.of(context).size.width * 0.02,
                                        top: MediaQuery.of(context).size.width * 0.02),
                                    child: Container(
                                      color: Colors.grey[200],
                                      padding: EdgeInsets.all(
                                        MediaQuery.of(context).size.width * 0.02,
                                      ),
                                      child: Padding(
                                        padding: EdgeInsets.all(
                                          MediaQuery.of(context).size.width * 0.02,
                                        ),
                                        child: Row(
                                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                          children: [
                                            Padding(
                                              padding: EdgeInsets.symmetric(
                                                horizontal:
                                                    MediaQuery.of(context).size.width * 0.015,
                                              ),
                                              child: Text(
                                                "Authorization Type",
                                                style: setButtonTextStyle(context)
                                                    .copyWith(color: Colors.black),
                                              ),
                                            ),
                                            // Spacer(),
                                            Padding(
                                              padding: EdgeInsets.only(left: width * 0.02),
                                              child: Align(
                                                alignment: Alignment.centerRight,
                                                child: Text(
                                                  "Authorization Count",
                                                  style: setButtonTextStyle(context)
                                                      .copyWith(color: Colors.black),
                                                  overflow: TextOverflow.fade,
                                                ),
                                              ),
                                            ),
                                          ],
                                        ),
                                      ),
                                    ),
                                  );
                                } else {
                                  int i = index - 1;

                                  return authUIListData(i);
                                }
                              }
                            },
                          ),
                        ),
                      ],
                    )
                  : const EmptyWidget(msg: 'No data available!')),
          Visibility(visible: _loading, child: loadingProgressbar())
        ],
      ),
      bottomNavigationBar: Padding(
        padding: EdgeInsets.symmetric(horizontal: width * 0.04, vertical: height * 0.02),
        child: KElevatedBtn(
          btnText: "Replace",
          onPressed: () {
            Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => const AuthReplaceScreen(),
                )).then((data) async {
              if (data == true) {
                dataList.clear();
                totalCount = 0;
                _loading = true;
                await _loadData();
              }
            });
          },
        ),
      ),
    );
  }

  Widget authUIListData(int i) {
    print("i value : $i");
    return Padding(
      padding: EdgeInsets.symmetric(
        horizontal: MediaQuery.of(context).size.width * 0.02,
      ),
      child: Container(
        decoration: const BoxDecoration(
          border: Border(
            left: BorderSide(
              color: Color(0xFFEEEEEE),
              width: 2.0,
            ),
            right: BorderSide(
              color: Color(0xFFEEEEEE),
              width: 2.0,
            ),
            bottom: BorderSide(
              color: Color(0xFFEEEEEE),
              width: 2.0,
            ),
          ),
        ),
        // decoration: primaryDecoration(),
        padding: EdgeInsets.all(
          MediaQuery.of(context).size.width * 0.02,
        ),
        child: Padding(
          padding: EdgeInsets.all(
            MediaQuery.of(context).size.width * 0.02,
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              getWidget(dataList[i].count!.toString(), dataList[i].name.toString()),
              // SizedBox(height: MediaQuery.of(context).size.height * 0.01),
            ],
          ),
        ),
      ),
    );
  }

  Widget getWidget(String? title, String value) {
    return Row(
      // mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Padding(
          padding: EdgeInsets.symmetric(
            horizontal: MediaQuery.of(context).size.width * 0.015,
          ),
          child: Text(
            "$value",
            style: setTitleStyle(context),
          ),
        ),
        const Spacer(),
        Text(
          title!,
          style: setTitleStyle(context),
          overflow: TextOverflow.fade,
        ),
        // Padding(
        //   padding: EdgeInsets.symmetric(
        //     horizontal: MediaQuery.of(context).size.width * 0.015,
        //   ),
        //   child: Text(
        //     "$icon",
        //     style: setTitleStyle(context),
        //   ),
        // ),
      ],
    );
  }
}
