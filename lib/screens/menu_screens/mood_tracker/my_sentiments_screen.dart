import 'dart:convert';
import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter/scheduler.dart';
import 'package:get/get.dart';
import 'package:hrms/base/app_colors.dart';
import 'package:hrms/base/common_methods.dart';
import 'package:hrms/base/common_ui_methods.dart';
import 'package:hrms/base/req_constants.dart';
import 'package:hrms/custom_widgets/misc/empty_widget.dart';
import 'package:hrms/custom_widgets/misc_dialog/sentiment_filter_dialouge.dart';
import 'package:hrms/main.dart';
import 'package:hrms/models/menu/mood/sentiment_list_model.dart' as se;
import 'package:hrms/network/network.dart';
import 'package:hrms/responsive_ui/responsive_ui.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:intl/intl.dart';

class MySentimentsScreen extends StatefulWidget {
  const MySentimentsScreen({super.key});

  @override
  State<MySentimentsScreen> createState() => _MySentimentsScreenState();
}

class _MySentimentsScreenState extends State<MySentimentsScreen> {
  var startDate;
  var endDate;
  var mood;
  bool _loading = false;
  var scrollController = ScrollController();
  List<se.Data> dataList = [];
  int? totalCount = 0;
  int _page = 1;
  bool hasNextPage = true;
  bool loadMore = false;
  TextEditingController startDateCtrl = TextEditingController();
  TextEditingController endDateCtrl = TextEditingController();

  @override
  void dispose() {
    scrollController.removeListener(pagination);
    scrollController.dispose();
    startDateCtrl.dispose();
    endDateCtrl.dispose();
    super.dispose();
  }

  @override
  void initState() {
    SchedulerBinding.instance.addPostFrameCallback((_) async {
      scrollController.addListener(pagination);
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

  Future<void> pagination() async {
    if ((scrollController.offset == scrollController.position.maxScrollExtent) &&
        dataList.length < totalCount! &&
        _loading == false &&
        loadMore == false &&
        hasNextPage == true) {
      var result = await checkConnectivity();
      if (result) {
        setState(() {
          loadMore = true;
          _page += 1;
        });
        await _loadData();
        setState(() {
          loadMore = false;
        });
      } else {
        connectionToast(context);
      }
    } else {
      if (dataList.length == totalCount) {
        setState(() {
          hasNextPage = false;
        });
      }
    }
  }

  _loadData() async {
    try {
      var result = await checkConnectivity();
      if (result) {
        SharedPreferences prefs = await SharedPreferences.getInstance();
        String? userId = prefs.getString("userid");
        String url = AppColors.baseURL + 'sentimentPunchIn/v1/getdata';

        Map req = {};
        if (startDate != null || endDate != null || mood != null) {
          req = {
            "page": _page,
            "limit": 15,
            "searchQuery": "",
            "sortByField": "",
            "sortByValue": "ASC",
            "mood": mood ?? '',
            "startdate": startDate ?? '',
            "enddate": endDate,
            "userMasterId": userId
          };
        } else {
          req = {
            "page": _page,
            "limit": 15,
            "searchQuery": "",
            "sortByField": "",
            "sortByValue": "ASC",
            "mood": "",
            "startdate": "",
            "enddate": "",
            "userMasterId": userId
          };
        }

        await Network.postRequest<se.SentimentListModel>(
          url: url,
          body: jsonEncode(req),
          fromJson: (json) => se.SentimentListModel.fromJson(json),
        ).then((resp) {
          if (resp.data == null && resp.data!.isEmpty) {
            setState(() {
              _loading = false;
            });
            return;
          }

          if (totalCount == 0) {
            dataList.clear();
            totalCount = resp.totalcount!;
          }
          resp.data?.forEach((se.Data data) async {
            dataList.add(data);
          });
          if (mounted)
            setState(() {
              _loading = false;
            });
        });
      }
    } on SocketException {
      if (mounted)
        setState(() {
          _loading = false;
        });
      ScaffoldMessenger.of(context).showSnackBar(const SnackBar(
        content: Text(
          'Check Your Internet Connection',
          textAlign: TextAlign.center,
        ),
        duration: Duration(seconds: 2),
      ));
    } catch (e) {
      if (mounted)
        setState(() {
          _loading = false;
        });
      ScaffoldMessenger.of(context).showSnackBar(SnackBar(
        content: Text(
          'Error occur $e',
          textAlign: TextAlign.center,
        ),
        duration: const Duration(seconds: 2),
      ));
    }
  }

  @override
  Widget build(BuildContext context) {
    double height = MediaQuery.of(context).size.height;
    double width = MediaQuery.of(context).size.width;
    return Scaffold(
      appBar: AppBar(
        title: Text(
          "Sentiments Report",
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
                                "Sentiments Filter",
                                style: setFilterTextStyle(context),
                                textAlign: TextAlign.start,
                              ),
                              setCloseIconStyle(context),
                            ],
                          ),
                          insetPadding: setPaddingStyle(context),
                          shape: const RoundedRectangleBorder(borderRadius: BorderRadius.all(Radius.circular(15.0))),
                          content: const SentimentFilterDialouge(),
                        ));
                if (data != null) {
                  setState(() {
                    startDate = data[paramStartDate];
                    endDate = data[paramEndDate];
                    mood = data[paramMood];
                    startDateCtrl.text =
                        DateFormat("dd-MM-yyyy").format(DateTime.parse(startDate.toString()).toLocal());
                    endDateCtrl.text = DateFormat("dd-MM-yyyy").format(DateTime.parse(endDate.toString()).toLocal());
                    _page = 1;
                    totalCount = 0;
                    _loading = true;
                    hasNextPage = true;
                    loadMore = false;
                  });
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
                  ? RefreshIndicator(
                      onRefresh: refresh,
                      child: Column(
                        children: [
                          startDateCtrl.text.isEmpty ||
                                  startDateCtrl.text == "" ||
                                  endDateCtrl.text.isEmpty ||
                                  endDateCtrl.text == ""
                              ? Container()
                              : filterCard(),
                          Expanded(
                            child: ListView.builder(
                              shrinkWrap: true,
                              controller: scrollController,
                              itemCount: 1 + dataList.length,
                              itemBuilder: (context, index) {
                                if (loadMore == true && index == dataList.length) {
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
                                                  horizontal: MediaQuery.of(context).size.width * 0.015,
                                                ),
                                                child: Text(
                                                  "Date",
                                                  style: setButtonTextStyle(context).copyWith(color: Colors.black),
                                                ),
                                              ),
                                              // Spacer(),
                                              Padding(
                                                padding: EdgeInsets.only(left: width * 0.02),
                                                child: Align(
                                                  alignment: Alignment.centerRight,
                                                  child: Text(
                                                    "Mood (Reaction)",
                                                    style: setButtonTextStyle(context).copyWith(color: Colors.black),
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

                                    return sentimentsData(i);
                                  }
                                }
                              },
                            ),
                          ),
                        ],
                      ),
                    )
                  : const EmptyWidget(msg: 'No data available!')),
          Visibility(visible: _loading, child: loadingProgressbar())
        ],
      ),
    );
  }

  //
  // List apiText = ["happy", "notSure", "stressed", "sad", "angry", "ok"];
  // List keysList = ["Happy", "Not Sure", "Stressed", "Sad", "Angry", "OK"];
  // List moodList = ["😊", "🤔", "😩", "😞", "😡", "👌"];

  getMoodIcon(String mood) {
    if (mood == "happy") {
      return ("😊");
    } else if (mood == "notSure") {
      return ("🤔");
    } else if (mood == "stressed") {
      return ("😩");
    } else if (mood == "sad") {
      return ("😞");
    } else if (mood == "angry") {
      return ("😡");
    } else if (mood == "ok") {
      return ("👌");
    }
  }

  Future refresh() async {
    if (mounted)
      setState(() {
        loadMore = false;
        hasNextPage = true;
        _loading = true;
        _page = 1;
      });
    dataList.clear();
    _loadData();
  }

  Widget sentimentsData(int i) {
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
              getWidget(
                getMoodIcon(dataList[i].mood!),
                dataList[i].mood!.capitalize.toString(),
                DateFormat("dd-MM-yyyy").format(
                  DateTime.parse(dataList[i].createdAt.toString()),
                ),
              ),
              // SizedBox(height: MediaQuery.of(context).size.height * 0.01),
            ],
          ),
        ),
      ),
    );
  }

  Widget filterCard() {
    return Padding(
      padding: EdgeInsets.symmetric(
        vertical: MediaQuery.of(context).size.height * 0.01,
        horizontal: MediaQuery.of(context).size.width * 0.02,
      ),
      child: Container(
        width: double.infinity,
        decoration: primaryDecoration(),
        padding: const EdgeInsets.all(5),
        child: Padding(
          padding: EdgeInsets.symmetric(
            horizontal: MediaQuery.of(context).size.width * 0.03,
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  TextFormField(
                    readOnly: true,
                    controller: startDateCtrl,
                    style: setTitleStyle(context),
                    decoration: InputDecoration(
                      isDense: true,
                      labelText: 'From Date',
                      labelStyle: setTitleStyle(context),
                      constraints: BoxConstraints.tight(Size(
                        MediaQuery.of(context).size.width >= 600 ? 270 : 150,
                        MediaQuery.of(context).size.height >= 1000 ? 90 : 45,
                      )),
                    ),
                  ),
                  const SizedBox(width: 10),
                  TextFormField(
                    readOnly: true,
                    controller: endDateCtrl,
                    style: setTitleStyle(context),
                    decoration: InputDecoration(
                      isDense: true,
                      labelText: 'To Date',
                      labelStyle: setTitleStyle(context),
                      constraints: BoxConstraints.tight(Size(
                        MediaQuery.of(context).size.width >= 600 ? 270 : 150,
                        MediaQuery.of(context).size.height >= 1000 ? 90 : 45,
                      )),
                    ),
                  ),
                ],
              ),
              SizedBox(
                height: MediaQuery.of(context).size.height * 0.01,
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget getWidget(String icon, String? title, String value) {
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
        Padding(
          padding: EdgeInsets.symmetric(
            horizontal: MediaQuery.of(context).size.width * 0.015,
          ),
          child: Text(
            "$icon",
            style: setTitleStyle(context),
          ),
        ),
      ],
    );
  }
}
