import 'dart:convert';
import 'package:flutter/cupertino.dart';
import 'package:flutter/scheduler.dart';
import 'package:hrms/custom_widgets/user_info/user_info_card.dart';
import 'package:hrms/custom_widgets/misc/no_internet_view.dart';
import 'package:hrms/provider/permission/field_visibility_provider.dart';
import 'package:hrms/screens/menu_screens/attendance/leave_auth_diloag.dart';
import 'package:intl/intl.dart';
import 'package:hrms/base/common_methods.dart';
import 'package:hrms/base/common_ui_methods.dart';
import 'package:hrms/base/constants.dart';
import 'package:hrms/base/session_expire_alert.dart';
import 'package:hrms/custom_widgets/misc/empty_widget.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:hrms/base/app_colors.dart';
import 'package:hrms/main.dart';
import 'package:hrms/mixins/connectivity_mixin.dart';
import 'package:hrms/network/network.dart';
import 'package:hrms/responsive_ui/responsive_ui.dart';
import 'package:hrms/custom_widgets/user_info/user_info_screen.dart';
import '../../../../models/menu/payroll/Compensatory_Off/comp_off_auth.dart';
import '../../../home_screen.dart';
import 'view_comp_off_auth.dart';

class CompensatoryOffAuthScreen extends StatefulWidget {
  final bool fromNotification;

  const CompensatoryOffAuthScreen({super.key, this.fromNotification = false});

  @override
  State<CompensatoryOffAuthScreen> createState() => _CompensatoryOffAuthScreenState();
}

class _CompensatoryOffAuthScreenState extends State<CompensatoryOffAuthScreen> with ConnectivityMixin {
  bool _loading = false;
  final scrollController = ScrollController();
  TextEditingController startDateCtrl = TextEditingController();
  TextEditingController endDateCtrl = TextEditingController();
  int page = 1;
  int totalCount = 0;
  List<Data> dataList = [];
  var startDate;
  var endDate;
  int? reqStatus = 2;
  List<int?> userIds = [];
  List<int?>? checkListIds;
  int? companyMasterID;

  @override
  void dispose() {
    scrollController.removeListener(pagination);
    scrollController.dispose();
    endDateCtrl.dispose();
    startDateCtrl.dispose();
    super.dispose();
  }

  @override
  void initState() {
    super.initState();
    SchedulerBinding.instance.addPostFrameCallback((_) async {
      setState(() {
        _loading = true;
      });
      scrollController.addListener(pagination);
      var result = await checkConnectivity();
      if (result) {
        await _loadData();
      } else {
        setState(() {
          _loading = false;
        });
      }
    });
  }

  @override
  Future<void> onConnectionRestored() async {
    if (dataList.isEmpty) {
      _loadData();
    }
  }

  Future<void> pagination() async {
    if ((scrollController.position.pixels == scrollController.position.maxScrollExtent) &&
        (dataList.length < totalCount)) {
      var result = await checkConnectivity();
      if (result) {
        setState(() {
          _loading = true;
          page += 1;
        });
        _loadData();
      } else {
        customToast(AppColors.connectError);
      }
    }
  }

  _loadData() async {
    setState(() {
      _loading = true;
    });
    var result = await checkConnectivity();
    if (result) {
      SharedPreferences prefs = await SharedPreferences.getInstance();
      String? userid = prefs.getString('userid');

      String url = "${AppColors.baseURL}compensatoryOffAuthorizationRequest/viewcompensatoryOffAuthorizationByUserId";

      Map req = {
        "user": userIds.isEmpty ? [] : userIds,
        "userMasterID": userid,
        "companyMasterID": companyMasterID,
        "status": reqStatus,
        "startdate": startDate ?? "",
        "enddate": endDate ?? "",
        "page": page,
        "limit": 10,
      };

      await Network.postRequest<CompOffAuthModel>(
        url: url,
        body: jsonEncode(req),
        fromJson: (json) => CompOffAuthModel.fromJson(json),
      ).then((resp) {
        if (resp.status == 200) {
          if (totalCount == 0) {
            dataList.clear();
          }
          totalCount = resp.totalcount!;
          resp.data?.forEach((element) {
            dataList.add(element);
          });

          setState(() {
            _loading = false;
          });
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
        debugPrint(e.toString());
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
    final profileFields = Provider.of<ProfileFieldsProvider>(context);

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
            'Compensatory Off Authorization',
            style: setAppBarStyle(context),
          ),
          centerTitle: true,
          leadingWidth: MediaQuery.of(context).size.width * 0.10,
          toolbarHeight: responsiveUi().adjustHeight(height) * 0.05,
          iconTheme: setIconThemeStyle(context),
          actions: [
            setActionIconStyle(
              context,
              icon: Icons.filter_alt_rounded,
              onTap: () async {
                var data = await showDialog(
                    barrierDismissible: false,
                    context: context,
                    builder: (BuildContext context) => AlertDialog(
                          title: Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Flexible(
                                child: Text(
                                  "Compensatory Off Filter",
                                  style: setFilterTextStyle(context),
                                  textAlign: TextAlign.start,
                                ),
                              ),
                              setCloseIconStyle(context),
                            ],
                          ),
                          insetPadding: setPaddingStyle(context),
                          shape: const RoundedRectangleBorder(
                            borderRadius: BorderRadius.all(
                              Radius.circular(15.0),
                            ),
                          ),
                          content: const LeaveAuthFilter(),
                        ));
                if (data != null) {
                  companyMasterID = data["companyId"];
                  userIds = data['userid'];
                  reqStatus = data['status'];
                  if (data['startdate'] != null) {
                    startDate = data['startdate'];
                    startDateCtrl.text = DateFormat("dd-MM-yyyy").format(
                      DateTime.parse(
                        startDate.toString(),
                      ),
                    );
                  }
                  if (data['enddate'] != null) {
                    endDate = data['enddate'];
                    endDateCtrl.text = DateFormat("dd-MM-yyyy").format(
                      DateTime.parse(
                        endDate.toString(),
                      ),
                    );
                  }
                  setState(() {
                    _loading = true;
                  });
                  totalCount = 0;
                  page = 1;
                  await _loadData();
                }
              },
            ),
          ],
        ),
        body: Stack(
          children: [
            Visibility(
              visible: !_loading || dataList.isNotEmpty,
              child: wasOffline && dataList.isEmpty
                  ? const NoInternetView()
                  : dataList.isNotEmpty
                      ? Column(
                          children: [
                            startDate == null || startDate == "" || endDate == null || endDate == ""
                                ? Container()
                                : filterCard(),
                            Expanded(
                              child: ListView.builder(
                                controller: scrollController,
                                itemCount: dataList.length,
                                shrinkWrap: true,
                                itemBuilder: (BuildContext context, int index) {
                                  return Column(
                                    children: [
                                      countWidget(index, totalCount, context),
                                      Padding(
                                        padding: const EdgeInsets.symmetric(horizontal: 8),
                                        child: Container(
                                          padding: const EdgeInsets.all(8),
                                          decoration: primaryDecoration(),
                                          child: Column(
                                            children: [
                                              Padding(
                                                padding: const EdgeInsets.only(left: 8.0),
                                                child: headerItem(height, width, dataList[index]),
                                              ),
                                              Padding(
                                                padding: const EdgeInsets.only(left: 8.0),
                                                child: EmployeeCard(
                                                  width: width,
                                                  profilePicUrl: dataList[index].coffMaster?.userMaster?.photo,
                                                  displayName:
                                                      dataList[index].coffMaster?.userMaster?.displayName ?? '',
                                                  userMasterID: dataList[index].coffMaster!.userMaster!.userMasterID!,
                                                  code:
                                                      "${dataList[index].coffMaster?.userMaster?.employeeJoiningDetails == null || dataList[index].coffMaster!.userMaster!.employeeJoiningDetails!.isEmpty ? '' : "${dataList[index].coffMaster?.userMaster!.employeeJoiningDetails?.first.employeeCode ?? ''}"}",
                                                  branch: getEmployeeBranch(
                                                    dataList[index].coffMaster?.userMaster?.employeeBranches,
                                                  ),
                                                  designation: getEmployeeDesignation(
                                                    dataList[index].coffMaster?.userMaster?.employeeDesignations,
                                                  ),
                                                  department: getEmployeeDepartment(
                                                    dataList[index].coffMaster?.userMaster?.employeeDepartments,
                                                  ),
                                                  context: context,
                                                ),
                                              ),
                                              // _getField(
                                              //   image: "assets/images/branch.png",
                                              //   title: "Branch",
                                              //   value: getEmployeeBranch(
                                              //     dataList[index]
                                              //         .coffMaster
                                              //         ?.userMaster
                                              //         ?.employeeBranches,
                                              //   ),
                                              // ),
                                              // _getField(
                                              //   image: "assets/images/department.png",
                                              //   title: "Department",
                                              //   value: getEmployeeDepartment(
                                              //     dataList[index]
                                              //         .coffMaster
                                              //         ?.userMaster
                                              //         ?.employeeDepartments,
                                              //   ),
                                              // ),
                                              // _getField(
                                              //   image: "assets/images/designation.png",
                                              //   title: "Designation",
                                              //   value: getEmployeeDesignation(
                                              //     dataList[index]
                                              //         .coffMaster
                                              //         ?.userMaster
                                              //         ?.employeeDesignations,
                                              //   ),
                                              // ),
                                              if (profileFields.shouldShow(ProfileFieldKeys.contact))
                                                _getField(
                                                  image: "assets/images/phone.png",
                                                  title: "Mobile No",
                                                  value: "${dataList[index].coffMaster?.userMaster?.userNumber ?? ''}",
                                                ),
                                              _getField(
                                                image: "assets/images/asset.png",
                                                title: "Balance",
                                                value: "${dataList[index].coffMaster?.leaveAddNew ?? ''}",
                                              ),
                                              _getField(
                                                image: "assets/images/date.png",
                                                title: "Coff Created Date",
                                                value:
                                                    "${convertYYYYToDD(dataList[index].coffMaster?.leaveCreatedDate)}",
                                              ),
                                              _getField(
                                                  image: "assets/images/Admin.png",
                                                  title: "Created By",
                                                  value:
                                                      "${dataList[index].coffMaster?.createdByUser?.displayName ?? ''}",
                                                  isInfo: true,
                                                  id: dataList[index].createBy),
                                              Row(
                                                mainAxisAlignment: MainAxisAlignment.end,
                                                children: [
                                                  ElevatedButton(
                                                    style: ElevatedButton.styleFrom(shape: StadiumBorder()),
                                                    onPressed: () {
                                                      Navigator.push(
                                                          context,
                                                          MaterialPageRoute(
                                                            builder: (context) => ViewCompOffAuth(
                                                              id: dataList[index].coffMasterID!,
                                                              photo: dataList[index].coffMaster?.userMaster?.photo,
                                                            ),
                                                          ));
                                                    },
                                                    child: Text(
                                                      'Show Data',
                                                      style: setTitleStyle(context).copyWith(color: Colors.white),
                                                    ),
                                                  )
                                                ],
                                              ),
                                              getCompOffActions(index)
                                            ],
                                          ),
                                        ),
                                      ),
                                      paddingWidget(index, totalCount)
                                    ],
                                  );
                                },
                              ),
                            )
                          ],
                        )
                      : Column(
                          children: [
                            startDate == null || startDate == "" || endDate == null || endDate == ""
                                ? Container()
                                : filterCard(),
                            SizedBox(
                              height: MediaQuery.of(context).size.height * 0.35,
                            ),
                            const EmptyWidget(msg: 'No data available!'),
                          ],
                        ),
            ),
            Visibility(
              visible: _loading,
              child: const Center(
                child: CircularProgressIndicator(),
              ),
            )
          ],
        ),
      ),
    );
  }

  Widget getCompOffActions(int index) {
    if (dataList[index].authstatus == 2 &&
        dataList[index].coffMaster?.authorizationStatus != 3 &&
        dataList[index].coffMaster?.authorizationStatus != 4) {
      return Column(
        children: [
          Padding(
            padding: const EdgeInsets.only(left: 8.0),
            child: const Divider(thickness: 1.5),
          ),
          Row(
            mainAxisAlignment: MainAxisAlignment.end,
            children: [
              Padding(
                padding: const EdgeInsets.only(right: 15),
                child: ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: AppColors.approveBtnColor,
                    shape: StadiumBorder(),
                  ),
                  onPressed: _loading
                      ? null
                      : () {
                          _acceptDialog(index, dataList[index].compensatoryOffAuthorizationID.toString(),
                              dataList[index].coffMasterID.toString());
                        },
                  child: Text(
                    "Approve",
                    style: setButtonTextStyle(context),
                  ),
                ),
              ),
              ElevatedButton(
                style: ElevatedButton.styleFrom(backgroundColor: AppColors.rejectBtnColor, shape: StadiumBorder()),
                onPressed: _loading
                    ? null
                    : () {
                        _rejectDialog(index, dataList[index].compensatoryOffAuthorizationID.toString(),
                            dataList[index].coffMasterID.toString());
                      },
                child: Text(
                  "Reject ",
                  style: setButtonTextStyle(context),
                ),
              )
            ],
          )
        ],
      );
    } else if (dataList[index].authstatus == 1) {
      return Column(
        crossAxisAlignment: CrossAxisAlignment.end,
        children: [
          const Divider(thickness: 1.5),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 8.0),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  "Approving Status :",
                  style: setGreyTitleStyle(context),
                ),
                Container(
                  decoration: BoxDecoration(
                    border: Border.all(
                      color: Colors.green,
                    ),
                    borderRadius: BorderRadius.circular(35),
                  ),
                  child: Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 5),
                    child: Text(
                      "Accepted",
                      style: setGreySubTitleStyle(context).copyWith(color: Colors.green),
                      textAlign: TextAlign.center,
                    ),
                  ),
                ),
              ],
            ),
          )
        ],
      );
    } else if (dataList[index].authstatus == 0) {
      return Column(
        crossAxisAlignment: CrossAxisAlignment.end,
        children: [
          const Divider(thickness: 1.5),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 8.0),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  "Approving Status :",
                  style: setGreyTitleStyle(context),
                ),
                Container(
                  decoration: BoxDecoration(
                    border: Border.all(color: Colors.red),
                    borderRadius: BorderRadius.circular(35),
                  ),
                  child: Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 5),
                    child: Text(
                      "Rejected",
                      style: setGreySubTitleStyle(context).copyWith(color: Colors.red),
                      textAlign: TextAlign.center,
                    ),
                  ),
                ),
              ],
            ),
          )
        ],
      );
    } else {
      return const SizedBox.shrink();
    }
  }

  getVerifyReject(int i, String id, String coffMasterId, bool isVerify) async {
    if (mounted) {
      setState(() {
        _loading = true;
      });
    }
    var result = await checkConnectivity();
    if (result) {
      String url = '${AppColors.baseURL}compensatoryOffAuthorizationRequest/compensatoryOffAuthorizationacceptreject';

      SharedPreferences prefs = await SharedPreferences.getInstance();
      String? userId = prefs.getString("userid");
      int? companyId = prefs.getInt('companyId');
      Map req = {
        "CompensatoryOffAuthorizationID": id,
        "coffMasterID": coffMasterId,
        "remarks": "${textCtrl.text}",
        "companyMasterID": companyId,
        "createBy": userId,
        "authstatus": isVerify ? 1 : 0
      };

      await Network().postBaseApiCall(url, jsonEncode(req)).then((resp) async {
        if (resp.status == 200) {
          textCtrl.clear();
          if (mounted) {
            setState(() {
              _loading = true;
            });
          }
          page = 1;
          totalCount = 0;
          customToast(resp.message.toString());
          setState(() {
            _loading = true;
          });
          await _loadData();
        } else if (resp.status == sessionTimeout) {
          if (mounted) {
            setState(() {
              _loading = false;
            });
          }
          SessionExpireAlert().show(context);
        } else {
          customToast(resp.message.toString());
          if (mounted) {
            setState(() {
              _loading = false;
            });
          }
        }
      }).catchError((e) {
        if (mounted) {
          setState(() {
            _loading = false;
          });
        }
        customToast(e.toString());
      });
    } else {
      if (mounted) {
        setState(() {
          _loading = false;
        });
      }
      connectionToast(context);
    }
  }

  Future<void> _acceptDialog(int i, String id, String coffMasterId) {
    return showDialog<void>(
      context: context,
      barrierDismissible: false,
      builder: (BuildContext context) {
        return AlertDialog(
          title: const Text("Accept Auth Request?"),
          content: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisSize: MainAxisSize.min,
            children: [
              TextFormField(
                controller: textCtrl,
                minLines: 1,
                maxLines: 3,
                decoration: const InputDecoration(
                  hintText: 'Remark',
                  contentPadding: EdgeInsets.only(top: 20),
                ),
              ),
            ],
          ),
          actions: <Widget>[
            // No Button
            TextButton(
              style: TextButton.styleFrom(
                textStyle: Theme.of(context).textTheme.labelLarge,
              ),
              child: const Text('No'),
              onPressed: () {
                Navigator.of(context).pop();
                textCtrl.clear();
              },
            ),
            // Yes Button
            TextButton(
              style: TextButton.styleFrom(
                textStyle: Theme.of(context).textTheme.labelLarge,
              ),
              child: const Text('Yes'),
              onPressed: () async {
                Navigator.of(context).pop();
                await getVerifyReject(i, id, coffMasterId, true);
              },
            ),
          ],
        );
      },
    );
  }

  TextEditingController textCtrl = TextEditingController();
  Future<void> _rejectDialog(int i, String id, String coffMasterId) {
    return showDialog<void>(
      context: context,
      barrierDismissible: false,
      builder: (BuildContext context) {
        return AlertDialog(
          title: const Text("Reject Auth Request?"),
          content: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisSize: MainAxisSize.min,
            children: [
              TextFormField(
                controller: textCtrl,
                minLines: 1,
                maxLines: 3,
                decoration: const InputDecoration(
                  hintText: 'Remark',
                  contentPadding: EdgeInsets.only(top: 20),
                ),
              ),
            ],
          ),
          actions: <Widget>[
            // No Button
            TextButton(
              style: TextButton.styleFrom(
                textStyle: Theme.of(context).textTheme.labelLarge,
              ),
              child: const Text('No'),
              onPressed: () {
                Navigator.of(context).pop();
                textCtrl.clear();
              },
            ),
            // Yes Button
            TextButton(
              style: TextButton.styleFrom(
                textStyle: Theme.of(context).textTheme.labelLarge,
              ),
              child: const Text('Yes'),
              onPressed: () async {
                Navigator.of(context).pop();
                await getVerifyReject(i, id, coffMasterId, false);
              },
            ),
          ],
        );
      },
    );
  }

  Widget headerItem(height, width, Data dataList) => Row(
        mainAxisAlignment: MainAxisAlignment.end,
        children: [
          if (dataList.coffMaster?.authorizationStatus == 0 ||
              dataList.coffMaster?.authorizationStatus == 2 ||
              dataList.coffMaster?.authorizationStatus == 1)
            Padding(
              padding: EdgeInsets.symmetric(vertical: 4, horizontal: 8),
              child: Container(
                padding: EdgeInsets.symmetric(vertical: 4, horizontal: 8),
                decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(5),
                    color: const Color(0xFFFFE5B7),
                    border: Border.all(color: Color(0xFFFCB63B))),
                child: Text(
                  "PENDING",
                  style: setLeaveApplicationTextStyle(context, Color(0xFFFCB63B)),
                ),
              ),
            ),
          if (dataList.coffMaster?.authorizationStatus == 3)
            Padding(
              padding: EdgeInsets.symmetric(vertical: 4, horizontal: 8),
              child: Container(
                padding: EdgeInsets.symmetric(vertical: 4, horizontal: 8),
                decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(5),
                    color: const Color(0xFFDBF9E8),
                    border: Border.all(color: Color(0xFF4FA365))),
                child: Text(
                  "APPROVED",
                  style: setLeaveApplicationTextStyle(context, Color(0xFF4FA365)),
                ),
              ),
            ),
          if (dataList.coffMaster?.authorizationStatus == 4)
            Padding(
              padding: EdgeInsets.symmetric(vertical: 4, horizontal: 8),
              child: Container(
                padding: EdgeInsets.symmetric(vertical: 4, horizontal: 8),
                decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(5),
                    color: const Color(0xFFFFC3BF),
                    border: Border.all(color: Color(0xFFF64D43))),
                child: Text("REJECTED", style: setLeaveApplicationTextStyle(context, Color(0xFFF64D43))),
              ),
            ),
        ],
      );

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

  Widget _getField(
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

  String getEmployeeBranch(List<EmployeeBranches>? details) {
    if (details == null ||
        details.isEmpty ||
        details.first.branchMaster == null ||
        details.first.branchMaster?.branchName == null ||
        details.first.branchMaster?.branchName.toString().trim() == '') {
      return '';
    } else {
      return details.first.branchMaster!.branchName!;
    }
  }

  String getEmployeeDesignation(List<EmployeeDesignations>? details) {
    if (details == null ||
        details.isEmpty ||
        details.first.designation == null ||
        details.first.designation?.designationName == null ||
        details.first.designation?.designationName.toString().trim() == '') {
      return '';
    } else {
      return details.first.designation!.designationName!;
    }
  }

  String getEmployeeDepartment(List<EmployeeDepartments>? details) {
    if (details == null ||
        details.isEmpty ||
        details.first.department == null ||
        details.first.department?.departmentName == null ||
        details.first.department?.departmentName.toString().trim() == '') {
      return '';
    } else {
      return details.first.department!.departmentName!;
    }
  }
}
