import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:flutter/scheduler.dart';
import 'package:hrms/main.dart';
import 'package:intl/intl.dart';
import 'package:provider/provider.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:hrms/base/app_colors.dart';
import 'package:hrms/base/common_methods.dart';
import 'package:hrms/base/common_ui_methods.dart';
import 'package:hrms/base/constants.dart';
import 'package:hrms/base/session_expire_alert.dart';
import 'package:hrms/base/dismissible_card_wrapper.dart';
import 'package:hrms/custom_widgets/misc/custom_button.dart';
import 'package:hrms/custom_widgets/misc/empty_widget.dart';
import 'package:hrms/custom_widgets/custom_form_field.dart';
import 'package:hrms/screens/menu_screens/attendance/team%20outside%20attendance/Filter/team_outside_attendance_filtter.dart';

import 'package:hrms/models/menu/overtime/TeamOverTimeListModel.dart';
import 'package:hrms/models/base_model.dart';
import 'ae_team_overtime_planning_screen.dart';

import 'package:hrms/network/network.dart';
import 'package:hrms/provider/permission/permission_provider.dart';
import 'package:hrms/responsive_ui/responsive_ui.dart';

class TeamOvertimePlanningListScreen extends StatefulWidget {
  const TeamOvertimePlanningListScreen({super.key});

  @override
  State<TeamOvertimePlanningListScreen> createState() => _TeamOvertimePlanningListScreenState();
}

class _TeamOvertimePlanningListScreenState extends State<TeamOvertimePlanningListScreen> {
  bool _loading = true;
  List<Data> dataList = [];
  int _page = 1;
  int totalCount = 0;
  var scrollController = ScrollController();
  bool loadMore = false;

  // Permissions
  bool isAdd = false;
  bool isEdit = false;
  bool isDelete = false;
  bool isView = false;

  // Filters
  var startDate = "";
  var endDate = "";
  List<int?> userIds = [];
  List<String> selectedUserNames = [];
  String searchQuery = "";

  TextEditingController startDateCtrl = TextEditingController();
  TextEditingController endDateCtrl = TextEditingController();
  TextEditingController usersCtrl = TextEditingController();
  TextEditingController searchCtrl = TextEditingController();

  int? companyId;

  @override
  void dispose() {
    scrollController.removeListener(pagination);
    scrollController.dispose();
    startDateCtrl.dispose();
    endDateCtrl.dispose();
    usersCtrl.dispose();
    searchCtrl.dispose();
    super.dispose();
  }

  @override
  void initState() {
    super.initState();
    SchedulerBinding.instance.addPostFrameCallback((_) async {
      scrollController.addListener(pagination);
      SharedPreferences prefs = await SharedPreferences.getInstance();
      companyId = prefs.getInt("companyId");

      var result = await checkConnectivity();
      if (result) {
        await _loadPermissionData();
        await _loadData();
      } else {
        connectionToast(context);
        setState(() {
          _loading = false;
        });
      }
    });
  }

  Future<void> _loadPermissionData() async {
    var provider = Provider.of<PermissionProvider>(context, listen: false);
    await provider.objPermissions!.then((resp) {
      if (resp.status == 200) {
        resp.data?.forEach((value) {
          if (value.formName == "TeamOvertimePlanning") {
            if (value.operationName!.contains(createPermission)) {
              setState(() {
                isAdd = true;
              });
            }
            if (value.operationName!.contains(editPermission)) {
              setState(() {
                isEdit = true;
              });
            }
            if (value.operationName!.contains(viewPermission)) {
              setState(() {
                isView = true;
              });
            }
            if (value.operationName!.contains(deletePermission)) {
              setState(() {
                isDelete = true;
              });
            }
          }
        });
      }
    }).catchError((e) {
      debugPrint("Permission error: $e");
    });
  }

  Future<void> pagination() async {
    if ((scrollController.position.pixels == scrollController.position.maxScrollExtent) &&
        (dataList.length < totalCount) &&
        !_loading &&
        !loadMore) {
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
    }
  }

  Future<void> _loadData() async {
    if (totalCount == 0 && _page == 1) {
      setState(() {
        _loading = true;
      });
    }

    var result = await checkConnectivity();
    if (result) {
      String url = "${AppColors.baseURL}teamOvertimePlanning/v1/listTeamOvertimePlanning";

      Map req = {
        "page": _page,
        "limit": 10,
        "searchQuery": searchQuery,
        "startDate": startDate,
        "endDate": endDate,
        "userMasterID": userIds,
      };

      await Network.postRequest<TeamOverTimeListModel>(
        url: url,
        body: jsonEncode(req),
        fromJson: (json) => TeamOverTimeListModel.fromJson(json),
        passedCurrentPermission: "TeamOvertimePlanning",
      ).then((resp) {
        if (resp.status == 200) {
          if (_page == 1) {
            dataList.clear();
          }
          totalCount = resp.totalCount ?? 0;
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
          customToast(AppColors.baseError);
        }
      }).catchError((e) {
        setState(() {
          _loading = false;
        });
        customToast(e.toString());
      });
    } else {
      connectionToast(context);
      setState(() {
        _loading = false;
      });
    }
  }

  Future<void> _deletePlan(int teamOvertimePlanningID) async {
    var result = await checkConnectivity();
    if (result) {
      setState(() {
        _loading = true;
      });

      String url = "${AppColors.baseURL}teamOvertimePlanning/v1/deleteTeamOvertimePlanning";
      Map req = {"teamOvertimePlanningID": teamOvertimePlanningID};

      await Network.postRequest<BaseModel>(
        url: url,
        body: jsonEncode(req),
        fromJson: (json) => BaseModel.fromJson(json),
        passedCurrentPermission: "TeamOvertimePlanning",
      ).then((resp) {
        if (resp.status == 200) {
          customToast(resp.message ?? "Plan deleted successfully");
          setState(() {
            _page = 1;
            totalCount = 0;
          });
          _loadData();
        } else if (resp.status == sessionTimeout) {
          setState(() {
            _loading = false;
          });
          SessionExpireAlert().show(context);
        } else {
          setState(() {
            _loading = false;
          });
          customToast(resp.message ?? AppColors.baseError);
        }
      }).catchError((e) {
        setState(() {
          _loading = false;
        });
        customToast(e.toString());
      });
    } else {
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
          "Team Overtime Planning",
          style: setAppBarStyle(context),
        ),
        centerTitle: true,
        leadingWidth: width * 0.10,
        toolbarHeight: responsiveUi().adjustHeight(height) * 0.05,
        iconTheme: setIconThemeStyle(context),
        actions: [
          setActionIconStyle(
            context,
            icon: Icons.filter_alt_sharp,
            onTap: _showFilterDialog,
          ),
          Visibility(
            visible: isAdd,
            child: setActionIconStyle(
              context,
              icon: Icons.add,
              onTap: () async {
                await Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => const AeTeamOvertimePlanningScreen(),
                  ),
                );
                setState(() {
                  _page = 1;
                  totalCount = 0;
                });
                _loadData();
              },
            ),
          ),
        ],
      ),
      body: Stack(
        children: [
          Column(
            children: [
              Expanded(
                child: Visibility(
                  visible: !_loading,
                  child: dataList.isNotEmpty
                      ? ListView.builder(
                          controller: scrollController,
                          itemCount: dataList.length,
                          physics: const ClampingScrollPhysics(),
                          shrinkWrap: true,
                          itemBuilder: (BuildContext context, int index) {
                            return Column(
                              children: [
                                countWidget(index, totalCount, context),
                                _cardWidget(index),
                                paddingWidget(index, totalCount),
                              ],
                            );
                          },
                        )
                      : const Center(
                          child: EmptyWidget(msg: "No planning data available!"),
                        ),
                ),
              ),
            ],
          ),
          Visibility(
            visible: _loading || loadMore,
            child: loadingProgressbar(),
          ),
        ],
      ),
    );
  }

  String getEmployeesText(List<Details>? details) {
    if (details == null || details.isEmpty) return "-";
    return details.asMap().entries.map((entry) {
      int idx = entry.key + 1;
      String name = entry.value.userMaster?.displayName ?? '';
      return "$idx.   $name";
    }).join("\n");
  }

  Widget _getField(String image, String title, String value) {
    return Padding(
      padding: EdgeInsets.symmetric(
        horizontal: MediaQuery.of(context).size.width * 0.015,
        vertical: MediaQuery.of(context).size.height * 0.008,
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Image.asset(
            image,
            width: MediaQuery.of(context).size.width * 0.05,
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
              value,
              style: setTitleStyle(context),
            ),
          ),
        ],
      ),
    );
  }

  Widget _cardWidget(int index) {
    Data data = dataList[index];
    double width = MediaQuery.of(context).size.width;

    return DismissibleCardWrapper(
      itemKey: data.teamOvertimePlanningID.toString() + "_" + data.date.toString(),
      canDelete: isDelete,
      canEdit: isEdit,
      onDelete: () async {
        var result = await checkConnectivity();
        if (result) {
          bool? confirm = await showDialog<bool>(
            context: context,
            builder: (context) => AlertDialog(
              title: const Text("Delete Plan"),
              content: const Text("Are you sure you want to delete this team overtime planning?"),
              actions: [
                TextButton(
                  onPressed: () => Navigator.pop(context, false),
                  child: const Text("Cancel"),
                ),
                TextButton(
                  onPressed: () => Navigator.pop(context, true),
                  child: const Text("Delete", style: TextStyle(color: Colors.red)),
                ),
              ],
            ),
          );
          if (confirm == true) {
            if (data.teamOvertimePlanningID != null) {
              await _deletePlan(data.teamOvertimePlanningID!);
            }
          }
        } else {
          connectionToast(context);
        }
      },
      onEdit: () async {
        var result = await checkConnectivity();
        if (result) {
          if (data.teamOvertimePlanningID != null) {
            await Navigator.push(
              context,
              MaterialPageRoute(
                builder: (context) => AeTeamOvertimePlanningScreen(
                  teamOvertimePlanningID: data.teamOvertimePlanningID,
                ),
              ),
            );
            setState(() {
              _page = 1;
              totalCount = 0;
            });
            _loadData();
          }
        } else {
          connectionToast(context);
        }
      },
      child: Padding(
        padding: EdgeInsets.symmetric(
          horizontal: MediaQuery.of(context).size.width * 0.03,
          vertical: MediaQuery.of(context).size.height * 0.006,
        ),
        child: Container(
          padding: EdgeInsets.symmetric(
            vertical: MediaQuery.of(context).size.width * 0.02,
            horizontal: MediaQuery.of(context).size.width * 0.02,
          ),
          decoration: primaryDecoration(),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              _getField("assets/images/calendar.png", "Date", formatIndianDate(data.date)),
              _getField("assets/images/customer.png", "Employees", getEmployeesText(data.details)),
              _getField("assets/images/overtime.png", "Description",
                  data.description?.isNotEmpty == true ? data.description! : "-"),
              if (data.createdBy?.displayName?.isNotEmpty == true)
                _getField("assets/images/Admin.png", "Created By",
                    "${data.createdBy!.displayName}\n${formatIndianDateAndTime(data.createdAt)}"),
              if (data.updatedBy?.displayName?.isNotEmpty == true)
                _getField("assets/images/Admin.png", "Updated By",
                    "${data.updatedBy!.displayName}\n${formatIndianDateAndTime(data.updatedAt)}"),
            ],
          ),
        ),
      ),
    );
  }

  void _showFilterDialog() {
    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (BuildContext context) {
        return StatefulBuilder(
          builder: (context, setDialogState) {
            final GlobalKey<FormState> _filterFormKey = GlobalKey<FormState>();
            return AlertDialog(
              title: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text("Filter", style: setFilterTextStyle(context)),
                  setCloseIconStyle(context),
                ],
              ),
              insetPadding: setPaddingStyle(context),
              shape: const RoundedRectangleBorder(
                borderRadius: BorderRadius.all(Radius.circular(15.0)),
              ),
              content: Form(
                key: _filterFormKey,
                child: SingleChildScrollView(
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Padding(
                        padding: const EdgeInsets.symmetric(vertical: 8.0),
                        child: KFormField(
                          controller: startDateCtrl,
                          readOnly: true,
                          label: "Start Date *",
                          validator: (value) {
                            if (value == null || value.isEmpty) {
                              return "This field is required";
                            }
                            return null;
                          },
                          onTap: () async {
                            DateTime? date = await showDatePicker(
                              context: context,
                              initialDate: DateTime.now(),
                              firstDate: DateTime(2000),
                              lastDate: DateTime(2050),
                            );
                            if (date != null) {
                              setDialogState(() {
                                startDateCtrl.text = DateFormat("dd-MM-yyyy").format(date);
                              });
                            }
                          },
                        ),
                      ),
                      Padding(
                        padding: const EdgeInsets.symmetric(vertical: 8.0),
                        child: KFormField(
                          controller: endDateCtrl,
                          readOnly: true,
                          label: "End Date *",
                          validator: (value) {
                            if (value == null || value.isEmpty) {
                              return "This field is required";
                            }
                            return null;
                          },
                          onTap: () async {
                            DateTime? date = await showDatePicker(
                              context: context,
                              initialDate: DateTime.now(),
                              firstDate: DateTime(2000),
                              lastDate: DateTime(2050),
                            );
                            if (date != null) {
                              if (startDateCtrl.text.isNotEmpty) {
                                DateTime start = DateFormat("dd-MM-yyyy").parse(startDateCtrl.text);
                                if (date.isBefore(start)) {
                                  customToast("End Date cannot be before Start Date");
                                  return;
                                }
                              }
                              setDialogState(() {
                                endDateCtrl.text = DateFormat("dd-MM-yyyy").format(date);
                              });
                            }
                          },
                        ),
                      ),
                      Padding(
                        padding: const EdgeInsets.symmetric(vertical: 8.0),
                        child: KFormField(
                          controller: usersCtrl,
                          readOnly: true,
                          label: "Select Employees",
                          maxLines: 4,
                          onTap: () async {
                            var data = await Navigator.push(
                              context,
                              MaterialPageRoute(
                                builder: (context) => const TeamEmpBox(showCurrentUser: true),
                                settings: RouteSettings(
                                  arguments: TeamUsers(userIds, selectedUserNames),
                                ),
                              ),
                            );
                            if (data != null) {
                              TeamUsers mydata = data as TeamUsers;
                              setDialogState(() {
                                userIds = mydata.selectedIds;
                                selectedUserNames = mydata.selectedUsers;
                                usersCtrl.text = mydata.selectedUsers.join("\n");
                              });
                            }
                          },
                        ),
                      ),
                      const SizedBox(height: 15),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Padding(
                            padding: EdgeInsets.only(
                              top: MediaQuery.of(context).size.height * 0.01,
                              bottom: MediaQuery.of(context).size.height * 0.01,
                            ),
                            child: CustomButton(
                              onPressed: () async {
                                if (_filterFormKey.currentState!.validate()) {
                                  FocusScope.of(context).unfocus();
                                  setState(() {
                                    startDate = startDateCtrl.text.isNotEmpty
                                        ? DateFormat("yyyy-MM-dd")
                                            .format(DateFormat("dd-MM-yyyy").parse(startDateCtrl.text))
                                        : "";
                                    endDate = endDateCtrl.text.isNotEmpty
                                        ? DateFormat("yyyy-MM-dd")
                                            .format(DateFormat("dd-MM-yyyy").parse(endDateCtrl.text))
                                        : "";
                                    _page = 1;
                                    totalCount = 0;
                                  });
                                  Navigator.pop(context);
                                  _loadData();
                                }
                              },
                              title: "    SUBMIT",
                            ),
                          ),
                        ],
                      )
                    ],
                  ),
                ),
              ),
            );
          },
        );
      },
    );
  }
}
