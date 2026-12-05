import 'dart:convert';
import 'dart:io';
import 'package:hrms/mixins/connectivity_mixin.dart';
import 'package:hrms/models/misc/dropdown_user_model.dart' as te;
import 'package:hrms/provider/permission/field_visibility_provider.dart';
import 'package:open_file/open_file.dart';
import 'package:path_provider/path_provider.dart';
import 'package:percent_indicator/percent_indicator.dart';
import 'package:flutter/material.dart';
import 'package:flutter/scheduler.dart';
import 'package:provider/provider.dart';
import 'package:share_plus/share_plus.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:hrms/base/app_colors.dart';
import 'package:hrms/base/common_methods.dart';
import 'package:hrms/base/common_ui_methods.dart';
import 'package:hrms/base/constants.dart';
import 'package:hrms/base/req_constants.dart';
import 'package:hrms/base/session_expire_alert.dart';
import 'package:hrms/custom_widgets/misc/empty_widget.dart';
import 'package:hrms/custom_widgets/misc/user_image_alt.dart';
import 'package:hrms/custom_widgets/user_info/user_info_screen.dart';
import 'package:hrms/main.dart';
import 'package:hrms/models/menu/HR_Dashboard/profile_status_model.dart';
import 'package:hrms/network/network.dart';
import 'package:hrms/responsive_ui/responsive_ui.dart';
import 'package:hrms/screens/menu_screens/attendance/user_attendance_filter.dart';

import '../../../../custom_widgets/custom_elevated_btn.dart';
import '../../../../provider/permission/permission_provider.dart';

class ProfileStatusScreen extends StatefulWidget {
  const ProfileStatusScreen({super.key});

  @override
  State<ProfileStatusScreen> createState() => _ProfileStatusScreenState();
}

class _ProfileStatusScreenState extends State<ProfileStatusScreen> with ConnectivityMixin {
  bool _loading = false;
  List<Data> profileStatus = [];
  int _page = 1;
  int totalCount = 0;
  int? _selectedCompany;
  List userIds = [];
  var scrollController = ScrollController();

  @override
  void dispose() {
    scrollController.removeListener(pagination);
    scrollController.dispose();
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
      await _loadPermissionData();
      var result = await checkConnectivity();
      if (result) {

        await _loadData();
      } else {
        if (mounted) {
          connectionToast(context);
        }
      }
    });
  }

  @override
  Future<void> onConnectionRestored() async {
    _loadData();
  }

  bool isView = false;
  _loadPermissionData() async {
    setState(() {
      _loading = true;
    });

    var provider = Provider.of<PermissionProvider>(context, listen: false);

    await provider.objPermissions!.then((resp) {
      if (resp.status == 200) {
        resp.data!.forEach((value) {
          if (value.formName == "EmployeeMaster") {
            if (value.operationName!.contains(viewPermission)) {
              isView = true;
            }
          }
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
        customToast(resp.message.toString());
      }
    }).catchError((e) {
      if (mounted)
        setState(() {
          _loading = false;
        });
      if (mounted) customToast(e.toString());
    });
  }

  Future<void> pagination() async {
    if ((scrollController.position.pixels == scrollController.position.maxScrollExtent) &&
        (profileStatus.length < totalCount)) {
      var result = await checkConnectivity();
      if (result) {
        setState(() {
          _loading = true;
          _page += 1;
        });
        await _loadProfileStatus(userIds);
      } else {
        connectionToast(context);
      }
    }
  }

  _loadData() async {
    setState(() {
      _loading = true;
    });

    String url = "${AppColors.baseURL}$allCompanyWiseUsersDropdownUrl";
    SharedPreferences pref = await SharedPreferences.getInstance();
    int? companyId = pref.getInt("companyId");

    Map req = {
      paramCompanyMasterId: companyId,
    };

    await Network.postRequest<te.DropDownUserModel>(
      url: url,
      body: jsonEncode(req),
      fromJson: (json) => te.DropDownUserModel.fromJson(json),
    ).then((resp) async {
      List<te.Data> dataList = [];
      if (resp.status == 200) {
        dataList.clear();
        userIds.clear();
        resp.data!.forEach((element) {
          dataList.add(element);
          userIds.add(element.userMasterID);
        });
        await _loadProfileStatus(userIds);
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
      print("Errorrr : ${e.toString()}");
      if (mounted)
        setState(() {
          _loading = false;
        });
    });
  }

  _loadProfileStatus(userList) async {
    setState(() {
      _loading = true;
    });
    var result = await checkConnectivity();

    if (result) {
      String url = AppColors.baseURL + "companycontact/v1/getProfilePercentage";

      Map req = {
        "page": _page,
        "limit": 10,
        "users": userList,
      };

      await Network.postRequest<ProfileStatusModel>(
          url: url, body: jsonEncode(req), fromJson: (json) => ProfileStatusModel.fromJson(json)).then((resp) {
        if (resp.status == 200) {
          if (totalCount == 0) {
            profileStatus.clear();
          }
          totalCount = resp.totalcount!;
          resp.data?.forEach((element) {
            profileStatus.add(element);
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
        if (mounted) {
          setState(() {
            _loading = false;
          });
          customToast(AppColors.serverError);
        }
      });
    } else {
      if (mounted) {
        setState(() {
          _loading = false;
        });
        connectionToast(context);
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    double height = MediaQuery.of(context).size.height;
    final profileFields = Provider.of<ProfileFieldsProvider>(context);

    return Scaffold(
      body: Stack(
        children: [
          Visibility(
            visible: !_loading || profileStatus.isNotEmpty,
            child: Column(
              children: [
                profileStatus.isNotEmpty
                    ? Expanded(
                        child: ListView.builder(
                          itemCount: profileStatus.length,
                          controller: scrollController,
                          shrinkWrap: true,
                          itemBuilder: (context, index) {
                            return Column(
                              children: [
                                countWidget(index, totalCount, context),
                                Padding(
                                  padding: const EdgeInsets.symmetric(horizontal: 8),
                                  child: Container(
                                    padding: const EdgeInsets.symmetric(vertical: 4, horizontal: 15),
                                    decoration: primaryDecoration(),
                                    child: Column(
                                      children: [
                                        ListTile(
                                          minVerticalPadding: 0,
                                          visualDensity: VisualDensity.compact,
                                          contentPadding: const EdgeInsets.all(0),
                                          leading: UserImageAlt(
                                            profileStatus[index].employeeName ?? "",
                                            MediaQuery.of(context).size.width * 0.04,
                                            radius: MediaQuery.of(context).size.width * 0.06,
                                          ),
                                          title: Text(
                                            "${profileStatus[index].employeeName ?? ""}",
                                            style: setTitleStyle(context),
                                          ),
                                          subtitle: Row(
                                            children: [
                                              Text(
                                                "${profileStatus[index].employeeCode == null || profileStatus[index].employeeCode == "" ? "-" : profileStatus[index].employeeCode}",
                                                style: setSubTitleStyle(context),
                                              ),
                                            ],
                                          ),
                                          trailing: InkWell(
                                            onTap: () async {
                                              var result = await checkConnectivity();
                                              if (result) {
                                                Navigator.push(
                                                  context,
                                                  MaterialPageRoute(
                                                    builder: (context) => UserInfoScreen(
                                                      userId: profileStatus[index].userMasterID,
                                                    ),
                                                  ),
                                                );
                                              } else {
                                                connectionToast(context);
                                              }
                                            },
                                            child: const Icon(
                                              Icons.info_outline,
                                              color: AppColors.infoIconColor,
                                            ),
                                          ),
                                        ),
                                        Divider(
                                          thickness: 1.5,
                                          color: Colors.grey.shade200,
                                        ),
                                        if (profileFields.shouldShow(ProfileFieldKeys.company))
                                          _getField(
                                            "assets/images/company.png",
                                            "Company",
                                            "${profileStatus[index].companyName}",
                                          ),
                                        if (profileFields.shouldShow(ProfileFieldKeys.branch))
                                          _getField(
                                            "assets/images/branch.png",
                                            "Branch",
                                            "${profileStatus[index].branchName}",
                                          ),
                                        if (profileFields.shouldShow(ProfileFieldKeys.department))
                                          _getField(
                                            "assets/images/department.png",
                                            "Department",
                                            "${profileStatus[index].departmentName}",
                                          ),
                                        Padding(
                                          padding: const EdgeInsets.only(bottom: 10),
                                          child: Row(
                                            crossAxisAlignment: CrossAxisAlignment.start,
                                            children: [
                                              Expanded(
                                                child: (profileFields.shouldShow(ProfileFieldKeys.designation))
                                                    ? _getField(
                                                        "assets/images/designation.png",
                                                        "Designation",
                                                        "${profileStatus[index].designationName}",
                                                      )
                                                    : SizedBox(),
                                              ),
                                              ProfileStatusWidget(
                                                profilePercentage: profileStatus[index].profilePercentage!.toDouble(),
                                                fontSize: 12,
                                                radius: 25,
                                                lineWidth: 5.8,
                                              ),
                                            ],
                                          ),
                                        ),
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
                    : const Expanded(
                        child: Center(
                          child: EmptyWidget(
                            msg: "Data NotFound !!",
                          ),
                        ),
                      ),
              ],
            ),
          ),
          Visibility(
            visible: _loading,
            child: loadingProgressbar(),
          ),
        ],
      ),
      floatingActionButton: Container(
        height: MediaQuery.of(context).size.width * 0.12,
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Visibility(
              visible: profileStatus.isNotEmpty,
              child: FloatingActionButton(
                  heroTag: '2',
                  onPressed: () {
                    showDialog(
                      context: context,
                      builder: (context) {
                        return StatefulBuilder(
                          builder: (context, dialogState) => AlertDialog(
                            insetPadding: setPaddingStyle(context),
                            shape: const RoundedRectangleBorder(
                              borderRadius: BorderRadius.all(
                                Radius.circular(15.0),
                              ),
                            ),
                            title: Column(
                              children: [
                                Row(
                                  crossAxisAlignment: CrossAxisAlignment.end,
                                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                  children: [
                                    Flexible(
                                      child: SizedBox(
                                        child: Image.asset(
                                          'assets/images/login_icon.png',
                                          height: 50,
                                          width: 200,
                                        ),
                                      ),
                                    ),
                                    IconButton(
                                        onPressed: () {
                                          Navigator.pop(context);
                                        },
                                        icon: const Icon(Icons.close))
                                  ],
                                ),
                                const Padding(
                                  padding: EdgeInsets.symmetric(vertical: 5.0),
                                  child: Divider(
                                    thickness: 1,
                                  ),
                                ),
                              ],
                            ),
                            actions: [
                              _loading
                                  ? const Padding(
                                      padding: EdgeInsets.symmetric(vertical: 30.0),
                                      child: Center(
                                        child: CircularProgressIndicator(),
                                      ),
                                    )
                                  : Column(
                                      mainAxisAlignment: MainAxisAlignment.start,
                                      crossAxisAlignment: CrossAxisAlignment.center,
                                      children: [
                                        Text(
                                          "Download Or Share Excel File",
                                          style: setTitleStyle(context),
                                        ),
                                        SizedBox(height: height * 0.02),
                                        Padding(
                                          padding: const EdgeInsets.all(8.0),
                                          child: Row(
                                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                            children: [
                                              ElevatedButton.icon(
                                                onPressed: () async {
                                                  dialogState(() {});
                                                  setState(() {
                                                    _loading = true;
                                                  });
                                                  downloadAndSaveExcel(true);

                                                  Navigator.pop(context);
                                                },
                                                icon: const Icon(Icons.download),
                                                label: const Text("Download"),
                                              ),
                                              ElevatedButton.icon(
                                                onPressed: () async {
                                                  dialogState(() {});
                                                  setState(() {
                                                    _loading = true;
                                                  });
                                                  downloadAndSaveExcel(false);
                                                  Navigator.pop(context);
                                                },
                                                icon: const Icon(Icons.share),
                                                label: const Text("Share"),
                                              ),
                                            ],
                                          ),
                                        ),
                                      ],
                                    ),
                            ],
                          ),
                        );
                      },
                    );
                  },
                  backgroundColor: AppColors.primaryColor,
                  foregroundColor: AppColors.primaryColor,
                  child: const Icon(
                    Icons.download,
                    color: Colors.white,
                  )),
            ),
            FloatingActionButton(
                heroTag: '1',
                onPressed: () async {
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
                              shape: const RoundedRectangleBorder(
                                borderRadius: BorderRadius.all(
                                  Radius.circular(15.0),
                                ),
                              ),
                              content: const SingleChildScrollView(
                                child: UserAttendanceFilter(
                                  isProfileStatus: true,
                                ),
                              ),
                            ));
                    if (data != null) {
                      _selectedCompany = data['id'];
                      userIds = data['userid'];
                      if (mounted)
                        setState(() {
                          _loading = true;
                        });
                      totalCount = 0;
                      _page = 1;
                      await _loadProfileStatus(userIds);
                    }
                  } else {
                    customToast(AppColors.connectError);
                  }
                },
                backgroundColor: AppColors.primaryColor,
                foregroundColor: AppColors.primaryColor,
                child: const Icon(
                  Icons.filter_alt,
                  color: Colors.white,
                )),
          ],
        ),
      ),
    );
  }

  Future<void> downloadAndSaveExcel(bool isDownload) async {
    var result = await checkConnectivity();
    if (result) {
      setState(() {
        _loading = true;
      });

      String url = AppColors.baseURL + "companycontact/v1/getProfilePercentage";

      Map req = {"page": _page, "limit": 10, "users": userIds, "exportData": true};

      await Network().downloadGatePassSheet(url, jsonEncode(req)).then((resp) async {
        String timestamp = DateTime.now().millisecondsSinceEpoch.toString();
        final directory = await getTemporaryDirectory();
        final filePath = "${directory.path}/profile_status$timestamp.xlsx";
        final file = File(filePath);
        try {
          await file.writeAsBytes(resp.bodyBytes!);
          if (isDownload)
            OpenFile.open(file.path);
          else
            Share.shareXFiles([XFile(filePath)], text: 'Excel Sheet');
        } catch (e) {
          ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(
              content: Text('Error saving or opening file'),
              duration: Duration(seconds: 1),
            ),
          );
        }
        setState(() {
          _loading = false;
        });
      }).catchError((e) {
        if (mounted)
          setState(() {
            _loading = false;
          });
        if (mounted) customToast("Error : ${e.toString()}");
      });
    } else {
      setState(() {
        _loading = false;
      });

      connectionToast(context);
    }
  }

  Widget _getField(String image, String title, String value) {
    double height = MediaQuery.of(context).size.height;
    double width = MediaQuery.of(context).size.width;
    return Padding(
      padding: EdgeInsets.symmetric(
        horizontal: responsiveUi().adjustWidth(width) * 0.015,
        vertical: responsiveUi().adjustHeight(height) * 0.01,
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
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

class ProfileStatusWidget extends StatelessWidget {
  final double radius;
  final double fontSize;
  final double lineWidth;
  final double profilePercentage;

  ProfileStatusWidget(
      {required this.profilePercentage, required this.radius, required this.fontSize, required this.lineWidth});

  @override
  Widget build(BuildContext context) {
    return CircularPercentIndicator(
      radius: radius,
      lineWidth: lineWidth,
      percent: profilePercentage / 100,
      center: Text(
        "${profilePercentage.toInt()}%",
        style: setTitleStyle(context).copyWith(
          fontWeight: FontWeight.bold,
          fontSize: fontSize,
        ),
      ),
      progressColor: AppColors.primaryColor,
      backgroundColor: Colors.grey.shade100,
      circularStrokeCap: CircularStrokeCap.round,
      animation: true,
    );
  }
}
