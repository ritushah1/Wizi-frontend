import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:flutter/scheduler.dart';
import 'package:hrms/custom_widgets/common_filter/common_filter_with_date_and_auth.dart';
import 'package:hrms/custom_widgets/user_info/user_info_card.dart';
import 'package:intl/intl.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:hrms/screens/home_screen.dart';
import '../../../../../base/app_colors.dart';
import '../../../../../base/common_methods.dart';
import '../../../../../base/common_ui_methods.dart';
import '../../../../../base/constants.dart';
import '../../../../../base/image_constants.dart';
import '../../../../../base/session_expire_alert.dart';
import '../../../../../custom_widgets/misc/empty_widget.dart';
import '../../../../../main.dart';
import '../../../../../network/network.dart';
import '../../../../../responsive_ui/responsive_ui.dart';
import 'models/admin_s_l_auth_list_model.dart';
import 'admin_short_leave_auth_detail.dart';

class AdminShortLeaveAuthListScreen extends StatefulWidget {
  final bool fromNotification;

  const AdminShortLeaveAuthListScreen({
    super.key,
    this.fromNotification = false,
  });

  @override
  State<AdminShortLeaveAuthListScreen> createState() => _AdminShortLeaveAuthListScreenState();
}

class _AdminShortLeaveAuthListScreenState extends State<AdminShortLeaveAuthListScreen> {
  bool _loading = true;
  List<Data> dataList = [];
  int _page = 1;
  int totalCount = 0;
  List<int?> userIds = [];
  var scrollController = ScrollController();
  var startDate = "", endDate = "";
  TextEditingController startDateCtrl = TextEditingController();
  TextEditingController endDateCtrl = TextEditingController();
  int? reqStatus;
  String? _selectedCompany;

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
    super.initState();
    setState(() {
      _loading = true;
    });
    SchedulerBinding.instance.addPostFrameCallback((_) async {
      SharedPreferences prefs = await SharedPreferences.getInstance();
      _selectedCompany = prefs.getInt("companyId").toString();
      scrollController.addListener(pagination);
      await _loadData();
    });
  }

  Future<void> pagination() async {
    if ((scrollController.position.pixels == scrollController.position.maxScrollExtent) &&
        (dataList.length < totalCount)) {
      var result = await checkConnectivity();
      if (result) {
        setState(() {
          _loading = true;
          _page += 1;
        });
        _loadData();
      } else {
        connectionToast(context);
      }
    }
  }

  _loadData() async {
    setState(() {
      _loading = true;
    });
    var result = await checkConnectivity();
    if (result) {
      String url = '${AppColors.baseURL}shortLeaveAuthorization/v1/getAllShortLeaveAuthAdmin';
      Map req = {
        "page": _page,
        "limit": 10,
        "startdate": startDate,
        "enddate": endDate,
        "authorizationstatus": reqStatus ?? "",
        "userMasterID": userIds,
        "companyMasterID": _selectedCompany,
      };

      await Network.postRequest<AdminShortLeaveAuthListModel>(
        url: url,
        body: jsonEncode(req),
        fromJson: (json) => AdminShortLeaveAuthListModel.fromJson(json),
      ).then((resp) {
        if (resp.status == 200) {
          if (_page == 1) {
            dataList.clear();
          }
          totalCount = resp.totalcount ?? 0;

          resp.data?.forEach((element) {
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
        setState(() {
          _loading = false;
        });
        customToast(AppColors.baseError);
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
    return WillPopScope(
      onWillPop: widget.fromNotification
          ? () async {
              Navigator.pushAndRemoveUntil(
                  context,
                  MaterialPageRoute(
                    builder: (context) => const HomeScreen(navIndex: 0),
                  ),
                  (route) => false);
              return true;
            }
          : null,
      child: Scaffold(
        appBar: AppBar(
          leading: widget.fromNotification
              ? IconButton(
                  icon: const Icon(Icons.arrow_back_ios_new),
                  onPressed: () {
                    Navigator.pushAndRemoveUntil(
                        context,
                        MaterialPageRoute(
                          builder: (context) => const HomeScreen(navIndex: 0),
                        ),
                        (route) => false);
                  },
                )
              : null,
          title: Text(
            "Admin Short Leave Authorization",
            style: setAppBarStyle(context),
          ),
          centerTitle: true,
          leadingWidth: MediaQuery.of(context).size.width * 0.10,
          toolbarHeight: responsiveUi().adjustHeight(height) * 0.05,
          iconTheme: setIconThemeStyle(context),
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
                                  "Filter",
                                  style: setFilterTextStyle(context),
                                  textAlign: TextAlign.start,
                                ),
                                setCloseIconStyle(context),
                              ],
                            ),
                            insetPadding: setPaddingStyle(context),
                            shape: const RoundedRectangleBorder(borderRadius: BorderRadius.all(Radius.circular(15.0))),
                            content: const CommonFilterWithDateAndAuth(),
                          ));
                  if (data != null) {
                    userIds = (data['user'] as List).cast<int?>();
                    _selectedCompany = data['company'];
                    reqStatus = data['status'];
                    if (data['startdate'] != null && data['startdate'] != '') {
                      startDate = data['startdate'];
                      startDateCtrl.text =
                          DateFormat("dd-MM-yyyy").format(DateTime.parse(startDate.toString()).toLocal());
                    }
                    if (data['enddate'] != null && data['enddate'] != '') {
                      endDate = data['enddate'];
                      endDateCtrl.text = DateFormat("dd-MM-yyyy").format(DateTime.parse(endDate.toString()).toLocal());
                    }

                    _page = 1;
                    totalCount = 0;
                    setState(() {
                      _loading = true;
                      _loadData();
                    });
                  }
                } else {
                  customToast(AppColors.connectError);
                }
              },
            )
          ],
        ),
        body: Stack(
          children: [
            Visibility(
              visible: !_loading || dataList.isNotEmpty,
              child: dataList.isNotEmpty
                  ? Column(
                      children: [
                        startDateCtrl.text == "" || endDateCtrl.text == "" ? Container() : filterCard(),
                        Expanded(
                          child: ListView.builder(
                            shrinkWrap: true,
                            controller: scrollController,
                            itemCount: dataList.length,
                            scrollDirection: Axis.vertical,
                            itemBuilder: (BuildContext context, int index) {
                              return Column(
                                children: [
                                  countWidget(index, totalCount, context),
                                  Padding(
                                    padding: const EdgeInsets.symmetric(horizontal: 8.0),
                                    child: slWidget(index),
                                  ),
                                  paddingWidget(index, totalCount)
                                ],
                              );
                            },
                          ),
                        ),
                      ],
                    )
                  : Column(
                      children: [
                        startDateCtrl.text.isEmpty || endDateCtrl.text.isEmpty ? Container() : filterCard(),
                        SizedBox(
                          height: MediaQuery.of(context).size.height * 0.35,
                        ),
                        const EmptyWidget(msg: 'No data available!'),
                      ],
                    ),
            ),
            Visibility(visible: _loading, child: loadingProgressbar())
          ],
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

  String getStatus(int? status) {
    if (status == 0 || status == 1 || status == 2) {
      return "Pending";
    } else if (status == 3) {
      return "Accepted";
    } else if (status == 4) {
      return "Rejected";
    } else {
      return 'Cancelled';
    }
  }

  Widget headerItem(height, width, Data data) {
    int? authStatus = data.authorizationStatus;
    String statusStr = getStatus(authStatus);
    return Row(
      mainAxisAlignment: MainAxisAlignment.end,
      children: [
        Container(
          padding: const EdgeInsets.symmetric(vertical: 4, horizontal: 8),
          decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(5.0),
              color: statusStr == "Rejected"
                  ? const Color(0xFFFFC3BF)
                  : statusStr == "Approved"
                      ? const Color(0xFFDBF9E8)
                      : const Color(0xFFFFE5B7),
              border: Border.all(
                color: statusStr == "Rejected"
                    ? const Color(0xFFF64D43)
                    : statusStr == "Approved"
                        ? const Color(0xFF4FA365)
                        : const Color(0xFFFCB63B),
              )),
          child: Text(
            statusStr,
            style: setLeaveApplicationTextStyle(
              context,
              statusStr == "Rejected"
                  ? const Color(0xFFF64D43)
                  : statusStr == "Approved"
                      ? const Color(0xFF4FA365)
                      : const Color(0xFFFCB63B),
            ),
          ),
        ),
      ],
    );
  }

  Widget slWidget(int index) {
    Data data = dataList[index];
    return Container(
      decoration: primaryDecoration(),
      padding: EdgeInsets.only(left: MediaQuery.of(context).size.width * 0.03),
      child: Padding(
        padding: EdgeInsets.only(
          left: MediaQuery.of(context).size.width * 0.015,
          right: MediaQuery.of(context).size.width * 0.015,
          top: MediaQuery.of(context).size.height * 0.015,
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            headerItem(MediaQuery.of(context).size.height, MediaQuery.of(context).size.width, data),
            EmployeeCard(
              profilePicUrl: data.userMaster?.photo,
              width: MediaQuery.of(context).size.width,
              displayName: data.userMaster?.displayName ?? '',
              userMasterID: data.userMasterID,
              code: getEmployeeCode(data.userMaster),
              branch: getEmployeeBranch(data.userMaster),
              designation: getEmployeeDesignation(data.userMaster),
              department: getEmployeeDepartment(data.userMaster),
              context: context,
              number: data.userMaster?.userNumber ?? '',
            ),
            _getField(icDate, 'Applied On :', formatIndianDateAndTime(data.createdAt)),
            _getField(icDate, 'Short Leave Date :', convertYYYYToDD(data.date)),
            _getField(icDescription, 'Remark :', data.remarks ?? ""),
            Row(
              mainAxisAlignment: MainAxisAlignment.end,
              children: [
                ElevatedButton(
                  style: ElevatedButton.styleFrom(shape: const StadiumBorder()),
                  onPressed: () async {
                    var result = await checkConnectivity();
                    if (result) {
                      var reLoadPage = await Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) => AdminShortLeaveAuthDetailScreen(
                            data: data,
                          ),
                        ),
                      );

                      if (reLoadPage != null) {
                        setState(() {
                          _page = 1;
                          totalCount = 0;
                          _loading = true;
                        });
                        _loadData();
                      }
                    } else {
                      customToast(AppColors.connectError);
                    }
                  },
                  child: Text(
                    "Show Data",
                    style: setButtonTextStyle(context),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 10)
          ],
        ),
      ),
    );
  }

  Widget _getField(String image, String title, String value) {
    double width = MediaQuery.of(context).size.width;
    double height = MediaQuery.of(context).size.height;
    return Padding(
      padding: EdgeInsets.symmetric(
        horizontal: responsiveUi().adjustWidth(width) * 0.015,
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
              "$title",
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
