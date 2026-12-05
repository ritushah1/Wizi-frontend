import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:flutter/scheduler.dart';
import 'package:hrms/base/app_colors.dart';
import 'package:hrms/base/common_methods.dart';
import 'package:hrms/base/common_ui_methods.dart';
import 'package:hrms/base/req_constants.dart';
import 'package:hrms/base/session_expire_alert.dart';
import 'package:hrms/custom_widgets/misc/empty_widget.dart';
import 'package:hrms/main.dart';
import 'package:hrms/network/network.dart';
import 'package:hrms/provider/permission/field_visibility_provider.dart';
import 'package:hrms/responsive_ui/responsive_ui.dart';
import 'package:hrms/custom_widgets/user_info/user_info_screen.dart';
import 'package:hrms/screens/menu_screens/attendance/reportee_shift_roster/reportee_sr_details_list.dart';
import 'package:provider/provider.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../../../../../base/image_constants.dart';
import '../../../../models/menu/attendance/shift_roaster/sr_list_model.dart';

class ReporteeShiftRoasterList extends StatefulWidget {
  final List userIds;
  final String fromData;
  final String toData;

  const ReporteeShiftRoasterList({super.key, required this.userIds, required this.fromData, required this.toData});

  @override
  State<ReporteeShiftRoasterList> createState() => _ReporteeShiftRoasterListState();
}

class _ReporteeShiftRoasterListState extends State<ReporteeShiftRoasterList> {
  bool _loading = true;
  List<Data> dataList = [];
  final _formKey = GlobalKey<FormState>();
  shiftRoasterListModel? dataResp;

  @override
  void initState() {
    super.initState();
    SchedulerBinding.instance.addPostFrameCallback((_) async {
      await _loadLeave();
    });
  }

  Future<void> _loadLeave() async {
    setState(() {
      _loading = true;
    });
    var result = await checkConnectivity();
    if (result) {
      SharedPreferences prefs = await SharedPreferences.getInstance();
      int? companyId = prefs.getInt("companyId");
      String url = '${AppColors.baseURL}shiftRoster/v1/addShiftRoster';
      Map req = {
        paramCompanyMasterId: companyId,
        paramUserMasterId: widget.userIds,
        "fromDate": widget.fromData,
        "toDate": widget.toData,
        "exportData": false
      };

      await Network.postRequest<shiftRoasterListModel>(
        url: url,
        body: jsonEncode(req),
        fromJson: (json) => shiftRoasterListModel.fromJson(json),
      ).then((resp) {
        if (resp.status == 200) {
          dataList.clear();
          dataResp = resp;
          if (resp.data != null) {
            for (var element in resp.data!) {
              dataList.add(element);
            }
          }
          setState(() {
            _loading = false;
          });
        } else if (resp.status == sessionTimeout) {
          SessionExpireAlert().show(context);
        } else {
          setState(() {
            _loading = false;
          });
          customToast(AppColors.baseError);
        }
      }).catchError((e) {
        if (mounted) {
          setState(() {
            _loading = false;
          });
        }
        if (mounted) customToast(e.toString());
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

  Future<void> _submitData() async {
    var result = await checkConnectivity();
    if (result) {
      String url = '${AppColors.baseURL}shiftRoster/v1/updateShiftRoster';

      Map req = {
        "fromDate": widget.fromData,
        "toDate": widget.toData,
        "rosterUserIDs": widget.userIds,
        "updateRosterData": dataList
      };

      await Network().postBaseApiCall(url, jsonEncode(req)).then(
        (resp) {
          if (resp.status == 200) {
            customToast(resp.message.toString());
            setState(() {});
            Navigator.pop(context, true);
          } else if (resp.status == sessionTimeout) {
            SessionExpireAlert().show(context);
          } else {
            setState(() {
              _loading = false;
            });
            customToast(resp.message.toString());
          }
        },
      ).catchError((e) {
        setState(() {
          _loading = false;
        });
        if (mounted) customToast(e.toString());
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
    final profileFields = Provider.of<ProfileFieldsProvider>(context);

    double height = MediaQuery.of(context).size.height;
    double width = MediaQuery.of(context).size.width;
    return Scaffold(
      appBar: AppBar(
        title: Text(
          "Reportee Shift Roster",
          style: setAppBarStyle(context),
        ),
        centerTitle: true,
        leadingWidth: MediaQuery.of(context).size.width * 0.10,
        toolbarHeight: responsiveUi().adjustHeight(height) * 0.05,
        iconTheme: setIconThemeStyle(context),
        actions: [
          setActionIconStyle(
            context,
            icon: Icons.done,
            isLoading: _loading,
            onTap: () async {
              setState(() {
                _loading = true;
              });
              var result = await checkConnectivity();
              if (result) {
                for (var element in dataList) {
                  element.isValidated = true;
                  if (element.rosterData != null) {
                    for (var data in element.rosterData!) {
                      if (!data.isWeekOff && data.shiftID == null) {
                        element.isValidated = false;
                      }
                    }
                  }
                }
                FocusScope.of(context).unfocus();
                if (_formKey.currentState!.validate()) {
                  var result = await checkConnectivity();
                  if (result) {
                    await _submitData();
                  } else {
                    connectionToast(context);
                    setState(() {
                      _loading = false;
                    });
                  }
                } else {
                  customToast("Please fill in all the required fields");
                  setState(() {
                    _loading = false;
                  });
                }
              } else {
                setState(() {
                  _loading = false;
                });
                connectionToast(context);
              }
            },
          )
        ],
      ),
      body: Stack(
        children: [
          Visibility(
            visible: !_loading || dataList.isNotEmpty,
            child: Form(
              key: _formKey,
              child: Column(
                children: [
                  dataList.isNotEmpty
                      ? Expanded(
                          child: SingleChildScrollView(
                          child: Column(
                            children: dataList.map((e) {
                              return FormField<bool>(
                                initialValue: e.isValidated,
                                builder: (state) {
                                  return Column(
                                    children: [
                                      Padding(
                                        padding: const EdgeInsets.all(10),
                                        child: Container(
                                          decoration: primaryDecoration(),
                                          padding: const EdgeInsets.all(10),
                                          child: Column(
                                            crossAxisAlignment: CrossAxisAlignment.end,
                                            children: [
                                              _getField("assets/images/customer.png", "Name",
                                                  '${e.displayName ?? ''} ${e.emplyeeCode == null || e.emplyeeCode == '' ? '' : '( ${e.emplyeeCode} )'}',
                                                  isInfo: true, id: e.userMasterID),
                                              if (profileFields.shouldShow(ProfileFieldKeys.contact))
                                                _getField(
                                                  "assets/images/phone.png",
                                                  "Number",
                                                  e.userNumber ?? '',
                                                ),
                                              if (profileFields.shouldShow(ProfileFieldKeys.branch))
                                                Visibility(
                                                  visible: e.branchName != null,
                                                  child: _getField(icBranchIcon, "Branch", e.branchName ?? ''),
                                                ),
                                              if (profileFields.shouldShow(ProfileFieldKeys.department))
                                                Visibility(
                                                    visible: e.departmentName != null,
                                                    child: _getField(
                                                      DepartmentName,
                                                      "Department",
                                                      e.departmentName ?? '',
                                                    )),
                                              if (profileFields.shouldShow(ProfileFieldKeys.designation))
                                                Visibility(
                                                  visible: e.designationName != null,
                                                  child: _getField(
                                                      DesignationName, "Designation", e.designationName ?? ''),
                                                ),
                                              const Divider(
                                                color: Colors.grey,
                                                thickness: 1,
                                              ),
                                              GestureDetector(
                                                onTap: () async {
                                                  if (_loading) {
                                                    return;
                                                  }
                                                  final data = await Navigator.push(
                                                    context,
                                                    MaterialPageRoute(
                                                      builder: (context) => ReporteeShiftRosterDetailsScreen(
                                                        rosterData: e.rosterData ?? [],
                                                        allshift: dataResp!.allshift,
                                                      ),
                                                    ),
                                                  );
                                                  if (data != null) {
                                                    e.rosterData = data;
                                                    setState(() {});
                                                  }
                                                },
                                                child: Container(
                                                  padding: EdgeInsets.symmetric(
                                                    vertical: height * 0.01,
                                                    horizontal: width * 0.065,
                                                  ),
                                                  decoration: BoxDecoration(
                                                    color: AppColors.primaryBtnColor,
                                                    borderRadius: BorderRadius.circular(10),
                                                  ),
                                                  child: Text(
                                                    "View ",
                                                    style: setButtonTextStyle(context),
                                                  ),
                                                ),
                                              ),
                                            ],
                                          ),
                                        ),
                                      ),
                                      if (state.hasError)
                                        Text(
                                          state.errorText ?? '',
                                          style: const TextStyle(color: Colors.red),
                                        ),
                                    ],
                                  );
                                },
                                validator: (value) {
                                  if (e.isValidated == false) {
                                    return "Please validate this record";
                                  }
                                  return null;
                                },
                              );
                            }).toList(),
                          ),
                        ))
                      : const Expanded(
                          child: Column(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              EmptyWidget(msg: "Data not found !!"),
                            ],
                          ),
                        ),
                ],
              ),
            ),
          ),
          Visibility(
            visible: _loading,
            child: const Center(
              child: CircularProgressIndicator(),
            ),
          ),
        ],
      ),
    );
  }

  Widget _getField(String image, String title, String value, {bool isInfo = false, int? id}) {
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
                      color: AppColors.iconColor,
                    ),
                  ),
                )
              : Container()
        ],
      ),
    );
  }
}
