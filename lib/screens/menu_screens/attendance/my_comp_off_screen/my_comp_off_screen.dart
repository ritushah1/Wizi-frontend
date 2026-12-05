import 'dart:convert';
import 'dart:io';
import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:hrms/base/app_colors.dart';
import 'package:hrms/base/common_methods.dart';
import 'package:hrms/custom_widgets/misc/user_image_alt.dart';
import 'package:hrms/main.dart';
import 'package:hrms/network/network.dart';
import 'package:hrms/responsive_ui/responsive_ui.dart';
import 'package:intl/intl.dart';
import '../../../../base/common_ui_methods.dart';
import '../../../../custom_widgets/misc/empty_widget.dart';
import '../../../../custom_widgets/user_info/user_info_screen.dart';
import '../../../../models/menu/payroll/Compensatory_Off/my_comp_off_model.dart';
import '../comp_off_auth/view_comp_off_auth.dart';
import 'components/comp_off_filter.dart';

class MyCompOffScreen extends StatefulWidget {
  const MyCompOffScreen();
  @override
  State<MyCompOffScreen> createState() => _MyCompOffScreenState();
}

class _MyCompOffScreenState extends State<MyCompOffScreen> {
  bool _loading = false;
  List<Data> dataList = [];
  int _page = 1;
  int totalCount = 0;
  bool hasNextPage = true;
  bool loadMore = false;
  ScrollController? scrollController;
  var FilterUrl;
  var startDate;
  var endDate;
  TextEditingController startDateCtrl = TextEditingController();
  TextEditingController endDateCtrl = TextEditingController();
  List authStatus = [];

  @override
  void dispose() {
    scrollController?.removeListener(pagination);
    scrollController?.dispose();
    endDateCtrl.dispose();
    startDateCtrl.dispose();
    super.dispose();
  }

  @override
  void initState() {
    setState(() {
      _loading = true;
    });
    scrollController = ScrollController()..addListener(pagination);
    checkConnection();
    super.initState();
  }

  void pagination() async {
    if ((scrollController!.offset == scrollController!.position.maxScrollExtent) &&
        dataList.length < totalCount &&
        _loading == false &&
        loadMore == false &&
        hasNextPage == true) {
      bool result = await checkConnectivity();
      if (result) {
        setState(() {
          loadMore = true;
          _page += 1;
        });
        await loadData();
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

  checkConnection() async {
    var result = await checkConnectivity();
    if (result) {
      await loadData();
    } else {
      setState(() {
        _loading = false;
      });
      customToast(AppColors.connectError);
    }
  }

  Future<void> loadData() async {
    try {
      if (totalCount == 0) {
        if (mounted)
          setState(() {
            _loading = true;
          });
      }

      SharedPreferences prefs = await SharedPreferences.getInstance();
      String? userId = prefs.getString("userid");
      int? companyId = prefs.getInt("companyId");

      String url = AppColors.baseURL + 'coffMaster/v1/getallCoff';
      Map req = {
        "userMasterID": [userId],
        "fromdate": startDate ?? "",
        "todate": endDate ?? "",
        "page": _page,
        "limit": "10",
        "companyMasterID": companyId,
        "authorizationStatus": authStatus
      };

      await Network.postRequest<MyCompOffModel>(
        url: url,
        body: jsonEncode(req),
        fromJson: (json) => MyCompOffModel.fromJson(json),
      ).then((resp) async {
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
        resp.data?.forEach((data) async {
          dataList.add(data);
        });
        if (mounted)
          setState(() {
            _loading = false;
          });
      }).whenComplete(() {
        if (mounted)
          setState(() {
            _loading = false;
          });
      });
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
      ScaffoldMessenger.of(context).showSnackBar(const SnackBar(
        content: Text(
          'Error occur while loading data!',
          textAlign: TextAlign.center,
        ),
        duration: Duration(seconds: 2),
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
          "My Compensatory Off",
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
                    context: context,
                    barrierDismissible: false,
                    builder: (BuildContext context) => AlertDialog(
                          title: Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Text(
                                "Filter",
                                style: setFilterTextStyle(context),
                                textAlign: TextAlign.start,
                              ),
                              setCloseIconStyle(context),
                            ],
                          ),
                          insetPadding: setPaddingStyle(context),
                          shape: const RoundedRectangleBorder(borderRadius: BorderRadius.all(Radius.circular(15.0))),
                          content: const CompOffFilter(),
                        ));
                print(data);
                if (data != null) {
                  if (data['fromdate'] != null) {
                    startDate = data['fromdate'];
                    startDateCtrl.text = DateFormat("dd-MM-yyyy").format(
                      DateTime.parse(
                        startDate.toString(),
                      ),
                    );
                  }
                  if (data['todate'] != null) {
                    endDate = data['todate'];
                    endDateCtrl.text = DateFormat("dd-MM-yyyy").format(
                      DateTime.parse(
                        endDate.toString(),
                      ),
                    );
                  }
                  authStatus = data['status'];
                  if (mounted)
                    setState(() {
                      loadMore = false;
                      hasNextPage = true;
                      _loading = true;
                      _page = 1;
                    });
                  dataList.clear();
                  totalCount = 0;
                  await loadData();
                }
              } else {
                setState(() {
                  _loading = false;
                });
                customToast(AppColors.connectError);
              }
            },
          ),
        ],
      ),
      body: _loading
          ? const Center(
              child: CircularProgressIndicator(),
            )
          : Stack(
              children: [
                dataList.isEmpty && !_loading
                    ? const EmptyWidget(msg: "data not found")
                    : Column(
                        children: [
                          Expanded(
                              child: ListView.builder(
                            controller: scrollController,
                            shrinkWrap: true,
                            itemCount: dataList.length + 1,
                            itemBuilder: (context, index) {
                              if (index == dataList.length) {
                                return loadMore == true
                                    ? const Padding(
                                        padding: EdgeInsets.only(top: 10.0, bottom: 10),
                                        child: Center(
                                          child: CircularProgressIndicator(),
                                        ),
                                      )
                                    : Column(
                                        crossAxisAlignment: CrossAxisAlignment.stretch,
                                        children: [
                                          if (dataList.length == totalCount)
                                            Container(
                                              padding: const EdgeInsets.only(top: 10, bottom: 10),
                                              child: const Center(
                                                child: Text('You have fetched all the data',
                                                    style: TextStyle(color: Colors.grey)),
                                              ),
                                            ),
                                        ],
                                      );
                              }
                              return Column(
                                children: [
                                  countWidget(index, totalCount, context),
                                  Padding(
                                    padding: EdgeInsets.symmetric(
                                      horizontal: MediaQuery.of(context).size.width * 0.02,
                                    ),
                                    child: Container(
                                      padding: EdgeInsets.symmetric(
                                        horizontal: MediaQuery.of(context).size.width * 0.04,
                                      ),
                                      decoration: BoxDecoration(
                                        gradient: const LinearGradient(
                                          stops: [0.03, 0.02],
                                          colors: [
                                            AppColors.primaryColor,
                                            Colors.white,
                                          ],
                                        ),
                                        color: Colors.white,
                                        boxShadow: const [
                                          BoxShadow(
                                            color: Colors.black26,
                                            blurRadius: 8.0,
                                            offset: Offset(0.0, 5.0),
                                          ),
                                        ],
                                        borderRadius: BorderRadius.circular(10),
                                      ),
                                      child: Padding(
                                        padding: const EdgeInsets.symmetric(vertical: 8.0, horizontal: 4),
                                        child: Column(
                                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                          crossAxisAlignment: CrossAxisAlignment.start,
                                          children: [
                                            headerItem(height, width, dataList[index]),
                                            const Divider(
                                              thickness: 1,
                                            ),
                                            _getField(
                                              'assets/images/date.png',
                                              "Coff Created Data ",
                                              "${convertYYYYToDD(dataList[index].leaveCreatedDate)}",
                                            ),
                                            _getField(
                                              "assets/images/asset.png",
                                              "Balance ",
                                              dataList[index].leaveAddNew!,
                                            ),
                                            Column(
                                              children: [
                                                _getField(
                                                  "assets/images/clock.png",
                                                  "In Time ",
                                                  dataList[index].userMaster?.attendanceTransactions != null &&
                                                          dataList[index].userMaster!.attendanceTransactions!.isNotEmpty
                                                      ? formatIndianDateAndTime(dataList[index]
                                                              .userMaster
                                                              ?.attendanceTransactions
                                                              ?.first
                                                              .inDatetime ??
                                                          '')
                                                      : '',
                                                ),
                                              ],
                                            ),
                                            _getField(
                                              "assets/images/clock.png",
                                              "Out Time ",
                                              dataList[index].userMaster?.attendanceTransactions != null &&
                                                      dataList[index].userMaster!.attendanceTransactions!.isNotEmpty
                                                  ? formatIndianDateAndTime(dataList[index]
                                                          .userMaster
                                                          ?.attendanceTransactions
                                                          ?.first
                                                          .outDateTime ??
                                                      '')
                                                  : '',
                                            ),
                                            _getFieldAlt(
                                                image: "assets/images/Admin.png",
                                                title: "Created By",
                                                value: dataList[index].createdByUser?.displayName ?? '',
                                                isInfo: true,
                                                id: int.parse(dataList[index].createBy!)),
                                            const Divider(thickness: 1.5),
                                            Row(
                                              mainAxisAlignment: MainAxisAlignment.end,
                                              children: [
                                                GestureDetector(
                                                  onTap: () async {
                                                    Navigator.push(
                                                        context,
                                                        MaterialPageRoute(
                                                          builder: (context) => ViewCompOffAuth(
                                                            id: dataList[index].coffMasterID!,
                                                          ),
                                                        ));
                                                  },
                                                  child: Container(
                                                    decoration: BoxDecoration(
                                                      borderRadius: BorderRadius.circular(30),
                                                      color: AppColors.primaryBtnColor,
                                                    ),
                                                    child: Padding(
                                                      padding:
                                                          const EdgeInsets.symmetric(horizontal: 14.0, vertical: 8.0),
                                                      child: Text(
                                                        'Show Data',
                                                        style: setTitleStyle(context).copyWith(color: Colors.white),
                                                      ),
                                                    ),
                                                  ),
                                                ),
                                              ],
                                            ),
                                          ],
                                        ),
                                      ),
                                    ),
                                  ),
                                  paddingWidget(index, totalCount)
                                ],
                              );
                            },
                          ))
                        ],
                      ),
              ],
            ),
    );
  }

  Widget _getFieldAlt(
      {required String image, required String title, required String value, bool isInfo = false, int? id}) {
    double height = MediaQuery.of(context).size.height;
    double width = MediaQuery.of(context).size.width;
    return Padding(
      padding: EdgeInsets.symmetric(
        horizontal: responsiveUi().adjustWidth(width) * 0.015,
        vertical: responsiveUi().adjustHeight(height) * 0.01,
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.center,
        mainAxisAlignment: MainAxisAlignment.start,
        children: [
          Image.asset(
            image,
            width: responsiveUi().IncreaseWidth(width) * 0.05,
            fit: BoxFit.cover,
            errorBuilder: (context, obj, stacktrace) {
              return const Icon(Icons.error);
            },
          ),
          Padding(
            padding: EdgeInsets.symmetric(
              horizontal: MediaQuery.of(context).size.width * 0.015,
            ),
            child: Text(
              "$title :",
              style: setTitleStyle(context),
            ),
          ),
          Flexible(
            child: Text(
              value,
              style: setTitleStyle(context),
              overflow: TextOverflow.fade,
            ),
          ),
          isInfo
              ? InkWell(
                  onTap: () async {
                    var result = await checkConnectivity();
                    if (result) {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) => UserInfoScreen(
                            userId: id,
                          ),
                        ),
                      );
                    } else {
                      connectionToast(context);
                    }
                  },
                  child: Padding(
                    padding: EdgeInsets.symmetric(horizontal: width * 0.01),
                    child: const Icon(
                      Icons.info_outline,
                      color: AppColors.infoIconColor,
                      // size: MediaQuery.of(context).size.width * 0.05,
                    ),
                  ),
                )
              : Container()
        ],
      ),
    );
  }

  Widget headerItem(height, width, Data dataList) => Row(
        children: [
          UserImageAlt(
            dataList.userMaster?.displayName ?? '',
            MediaQuery.of(context).size.width * 0.05,
            radius: MediaQuery.of(context).size.width * 0.07,
          ),
          const SizedBox(
            width: 5,
          ),
          Expanded(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.start,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        Flexible(
                          child: Text(
                            dataList.userMaster?.displayName ?? '',
                            style: setTitleStyle(context),
                            overflow: TextOverflow.fade,
                          ),
                        ),
                        InkWell(
                          onTap: () async {
                            var result = await checkConnectivity();
                            if (result) {
                              Navigator.push(
                                context,
                                MaterialPageRoute(
                                  builder: (context) => UserInfoScreen(
                                    userId: dataList.userMaster?.userMasterID,
                                  ),
                                ),
                              );
                            } else {
                              connectionToast(context);
                            }
                          },
                          child: Padding(
                            padding: EdgeInsets.symmetric(horizontal: width * 0.01),
                            child: const Icon(
                              Icons.info_outline,
                              color: AppColors.infoIconColor,
                              // size: MediaQuery.of(context).size.width * 0.05,
                            ),
                          ),
                        ),
                      ],
                    ),
                    Text(
                      "${dataList.userMaster?.userNumber != null && dataList.userMaster?.userNumber != '' ? '(${dataList.userMaster?.userNumber})' : ''}",
                      style: setTitleStyle(context),
                      overflow: TextOverflow.fade,
                    ),
                  ],
                ),
              ],
            ),
          ),
          if (dataList.authorizationStatus == 4)
            Padding(
              padding: EdgeInsets.symmetric(vertical: 4, horizontal: 8),
              child: Container(
                padding: EdgeInsets.symmetric(vertical: 4, horizontal: 8),
                decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(5),
                    color: const Color(0xFFFFC3BF),
                    border: Border.all(color: Color(0xFFF64D43))),
                child: Text(
                  "Rejected",
                  style: setLeaveApplicationTextStyle(context, Color(0xFFF64D43)),
                ),
              ),
            ),
          if (dataList.authorizationStatus == 3)
            Padding(
              padding: EdgeInsets.symmetric(vertical: 4, horizontal: 8),
              child: Container(
                padding: EdgeInsets.symmetric(vertical: 4, horizontal: 8),
                decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(5),
                    color: const Color(0xFFDBF9E8),
                    border: Border.all(color: Color(0xFF4FA365))),
                child: Text(
                  "Approved",
                  style: setLeaveApplicationTextStyle(context, Color(0xFF4FA365)),
                ),
              ),
            ),
          if (dataList.authorizationStatus == 0 ||
              dataList.authorizationStatus == 1 ||
              dataList.authorizationStatus == 2)
            Padding(
              padding: EdgeInsets.symmetric(vertical: 4, horizontal: 8),
              child: Container(
                padding: EdgeInsets.symmetric(vertical: 4, horizontal: 8),
                decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(5),
                    color: const Color(0xFFFFE5B7),
                    border: Border.all(color: Color(0xFFFCB63B))),
                child: Text(
                  "Pending",
                  style: setLeaveApplicationTextStyle(
                    context,
                    Color(0xFFFCB63B),
                  ),
                ),
              ),
            ),
        ],
      );

  Widget _getField(String image, String title, String value) {
    double height = MediaQuery.of(context).size.height;
    double width = MediaQuery.of(context).size.width;
    return Padding(
      padding: EdgeInsets.symmetric(
        vertical: responsiveUi().adjustHeight(height) * 0.01,
      ),
      child: Row(
        children: [
          Image.asset(
            image,
            width: responsiveUi().IncreaseWidth(width) * 0.05,
            fit: BoxFit.cover,
            errorBuilder: (context, obj, stacktrace) {
              return const Icon(Icons.error);
            },
          ),
          Padding(
            padding: EdgeInsets.symmetric(
              horizontal: MediaQuery.of(context).size.width * 0.015,
            ),
            child: Text(
              "$title :",
              style: setTitleStyle(context),
            ),
          ),
          Expanded(
              child: Text(
            "$value",
            style: setTitleStyle(context),
            overflow: TextOverflow.fade,
          )),
        ],
      ),
    );
  }
}
