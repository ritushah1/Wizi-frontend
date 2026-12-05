import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:flutter/scheduler.dart';
import 'package:hrms/main.dart';
import 'package:intl/intl.dart';
import 'package:hrms/base/app_colors.dart';
import 'package:hrms/base/common_methods.dart';
import 'package:hrms/base/common_ui_methods.dart';
import 'package:hrms/base/session_expire_alert.dart';
import 'package:hrms/custom_widgets/custom_form_field.dart';
import 'package:hrms/screens/menu_screens/attendance/team%20outside%20attendance/Filter/team_outside_attendance_filtter.dart';
import 'package:hrms/models/menu/overtime/TeamOverTimeEditModel.dart';
import 'package:hrms/models/base_model.dart';
import 'package:hrms/network/network.dart';
import 'package:hrms/responsive_ui/responsive_ui.dart';

class AeTeamOvertimePlanningScreen extends StatefulWidget {
  final int? teamOvertimePlanningID;

  const AeTeamOvertimePlanningScreen({super.key, this.teamOvertimePlanningID});

  @override
  State<AeTeamOvertimePlanningScreen> createState() => _AeTeamOvertimePlanningScreenState();
}

class _AeTeamOvertimePlanningScreenState extends State<AeTeamOvertimePlanningScreen> {
  final _formKey = GlobalKey<FormState>();
  bool _loading = false;

  // Controllers
  final dateCtrl = TextEditingController();
  final descriptionCtrl = TextEditingController();
  final usersCtrl = TextEditingController();

  DateTime? selectedDate;
  List<int?> userIds = [];
  List<String> selectedUserNames = [];

  // Edit Data
  Data? editData;

  @override
  void dispose() {
    dateCtrl.dispose();
    descriptionCtrl.dispose();
    usersCtrl.dispose();
    super.dispose();
  }

  @override
  void initState() {
    super.initState();
    if (widget.teamOvertimePlanningID == null) {
      // Add mode - Pre-select today
      DateTime now = DateTime.now();
      selectedDate = now;
      dateCtrl.text = DateFormat("dd-MM-yyyy").format(now);
    } else {
      // Edit mode
      SchedulerBinding.instance.addPostFrameCallback((_) async {
        await _loadEditData();
      });
    }
  }

  Future<void> _loadEditData() async {
    setState(() {
      _loading = true;
    });

    var result = await checkConnectivity();
    if (result) {
      String url = "${AppColors.baseURL}teamOvertimePlanning/v1/getTeamOvertimePlanningById";
      Map req = {"teamOvertimePlanningID": widget.teamOvertimePlanningID};

      await Network.postRequest<TeamOverTimeEditModel>(
        url: url,
        body: jsonEncode(req),
        fromJson: (json) => TeamOverTimeEditModel.fromJson(json),
        passedCurrentPermission: "TeamOvertimePlanning",
      ).then((resp) {
        if (resp.status == 200 && resp.data != null) {
          final data = resp.data!;
          setState(() {
            editData = data;

            if (data.date != null) {
              try {
                DateTime parsed = DateTime.parse(data.date!).toLocal();
                selectedDate = parsed;
                dateCtrl.text = DateFormat("dd-MM-yyyy").format(parsed);
              } catch (e) {
                dateCtrl.text = data.date!;
              }
            }
            descriptionCtrl.text = data.description ?? "";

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

  Future<void> _removeDetail(int detailsID) async {
    var result = await checkConnectivity();
    if (result) {
      setState(() {
        _loading = true;
      });

      String url = "${AppColors.baseURL}teamOvertimePlanningDetails/v1/removeTeamOvertimePlanningDetails";
      Map req = {"teamOvertimePlanningDetailsID": detailsID};

      await Network.postRequest<BaseModel>(
        url: url,
        body: jsonEncode(req),
        fromJson: (json) => BaseModel.fromJson(json),
        passedCurrentPermission: "TeamOvertimePlanning",
      ).then((resp) {
        if (resp.status == 200) {
          customToast(resp.message ?? "Employee removed successfully");
          _loadEditData();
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

  Future<void> _submitAdd() async {
    setState(() {
      _loading = true;
    });

    var result = await checkConnectivity();
    if (result) {
      String url = "${AppColors.baseURL}teamOvertimePlanning/v1/addTeamOvertimePlanning";

      Map req = {
        "userMasterID": userIds,
        "date": DateFormat("yyyy-MM-dd").format(selectedDate!),
        "description": descriptionCtrl.text.trim(),
      };

      await Network.postRequest<BaseModel>(
        url: url,
        body: jsonEncode(req),
        fromJson: (json) => BaseModel.fromJson(json),
        passedCurrentPermission: "TeamOvertimePlanning",
      ).then((resp) {
        if (resp.status == 200) {
          customToast(resp.message ?? "Team Overtime Plan added successfully");
          Navigator.pop(context, true);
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
      setState(() {
        _loading = false;
      });
    }
  }

  Future<void> _submitEdit() async {
    if (editData == null || editData!.date == null) {
      customToast("Plan details not loaded yet");
      return;
    }

    setState(() {
      _loading = true;
    });

    var result = await checkConnectivity();
    if (result) {
      String url = "${AppColors.baseURL}teamOvertimePlanning/v1/editTeamOvertimePlanning";

      List<Map<String, dynamic>> detailsList = [];
      if (editData?.details != null) {
        for (var detail in editData!.details!) {
          detailsList.add({
            "teamOvertimePlanningDetailsID": detail.teamOvertimePlanningDetailsID,
            "userMasterID": detail.userMasterID,
            "teamOvertimePlanningID": detail.teamOvertimePlanningID,
            "createBy": detail.createBy,
            "updateBy": null,
            "deleteBy": null,
            "createByIp": null,
            "updateByIp": null,
            "deleteByIp": null,
            "createdAt": detail.createdAt,
            "updatedAt": detail.updatedAt,
            "userMaster": detail.userMaster != null
                ? {
                    "userMasterID": detail.userMaster!.userMasterID,
                    "displayName": detail.userMaster!.displayName,
                  }
                : null,
          });
        }
      }

      Map req = {
        "userMasterID": userIds,
        "date": selectedDate != null ? DateFormat("yyyy-MM-dd").format(selectedDate!) : editData!.date!,
        "description": descriptionCtrl.text.trim(),
        "teamOvertimePlanningID": widget.teamOvertimePlanningID,
        "details": detailsList,
      };

      await Network.postRequest<BaseModel>(
        url: url,
        body: jsonEncode(req),
        fromJson: (json) => BaseModel.fromJson(json),
        passedCurrentPermission: "TeamOvertimePlanning",
      ).then((resp) {
        if (resp.status == 200) {
          customToast(resp.message ?? "Team members added successfully");
          Navigator.pop(context, true);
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
      setState(() {
        _loading = false;
      });
    }
  }

  Widget _editEmployeesSection() {
    if (editData == null || editData!.details == null || editData!.details!.isEmpty) {
      return Container();
    }
    double width = MediaQuery.of(context).size.width;
    return Padding(
      padding: setTextFormPaddingStyle(context),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const SizedBox(height: 20),
          Text(
            "Overtime Planned Employees",
            style: setSubTitleStyle(context),
          ),
          const SizedBox(height: 10),
          ListView.builder(
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            itemCount: editData!.details!.length,
            itemBuilder: (context, index) {
              final detail = editData!.details![index];
              final name = detail.userMaster?.displayName ?? "";
              return Padding(
                padding: const EdgeInsets.symmetric(vertical: 4.0),
                child: Container(
                  padding: EdgeInsets.symmetric(
                    vertical: width * 0.025,
                    horizontal: width * 0.04,
                  ),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(10),
                    boxShadow: const [
                      BoxShadow(
                        color: Colors.black12,
                        blurRadius: 6,
                        offset: Offset(0, 2),
                      ),
                    ],
                  ),
                  child: Row(
                    children: [
                      Expanded(
                        child: Text(
                          name,
                          style: setTitleStyle(context),
                        ),
                      ),
                      OutlinedButton(
                        onPressed: () {
                          showDialog(
                            context: context,
                            builder: (context) => AlertDialog(
                              title: const Text("Remove Employee"),
                              content: Text("Are you sure you want to remove $name from this plan?"),
                              actions: [
                                TextButton(
                                  onPressed: () => Navigator.pop(context),
                                  child: const Text("Cancel"),
                                ),
                                TextButton(
                                  onPressed: () {
                                    Navigator.pop(context);
                                    if (detail.teamOvertimePlanningDetailsID != null) {
                                      _removeDetail(detail.teamOvertimePlanningDetailsID!);
                                    }
                                  },
                                  child: const Text("Remove", style: TextStyle(color: Colors.red)),
                                ),
                              ],
                            ),
                          );
                        },
                        style: OutlinedButton.styleFrom(
                          foregroundColor: Colors.red,
                          side: const BorderSide(color: Colors.red),
                          shape: const StadiumBorder(),
                          padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 6),
                          minimumSize: Size.zero,
                          tapTargetSize: MaterialTapTargetSize.shrinkWrap,
                        ),
                        child: const Text("Remove", style: TextStyle(fontSize: 12)),
                      ),
                    ],
                  ),
                ),
              );
            },
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    double height = MediaQuery.of(context).size.height;
    double width = MediaQuery.of(context).size.width;
    bool isAddMode = widget.teamOvertimePlanningID == null;

    return Scaffold(
      appBar: AppBar(
        title: Text(
          isAddMode ? "Add Team Overtime Planning" : "Edit Team Overtime Planning",
          style: setAppBarStyle(context),
        ),
        centerTitle: true,
        leadingWidth: width * 0.10,
        toolbarHeight: responsiveUi().adjustHeight(height) * 0.05,
        iconTheme: setIconThemeStyle(context),
        actions: [
          setActionIconStyle(
            context,
            icon: Icons.done,
            isLoading: _loading,
            onTap: () async {
              FocusScope.of(context).unfocus();
              if (_formKey.currentState!.validate()) {
                if (isAddMode) {
                  _submitAdd();
                } else {
                  _submitEdit();
                }
              }
            },
          ),
        ],
      ),
      body: Stack(
        children: [
          SingleChildScrollView(
            child: Padding(
              padding: EdgeInsets.symmetric(
                vertical: MediaQuery.of(context).size.height * 0.01,
                horizontal: MediaQuery.of(context).size.width * 0.03,
              ),
              child: Form(
                key: _formKey,
                child: Column(
                  spacing: 4,
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    const SizedBox(height: 15),
                    Padding(
                      padding: setTextFormPaddingStyle(context),
                      child: KFormField(
                        controller: usersCtrl,
                        readOnly: true,
                        label: (isAddMode || (editData?.details == null || editData!.details!.isEmpty))
                            ? "Team Members *"
                            : "Team Members",
                        maxLines: 4,
                        validator: (value) {
                          bool isPlannedEmployeesEmpty = editData?.details == null || editData!.details!.isEmpty;
                          if ((isAddMode || isPlannedEmployeesEmpty) && userIds.isEmpty) {
                            return "Please select Team Members";
                          }
                          return null;
                        },
                        onTap: () async {
                          List<int?> excludeList = [];
                          if (!isAddMode && editData?.details != null) {
                            excludeList = editData!.details!.map((e) => e.userMasterID).toList();
                          }
                          var data = await Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (context) => TeamEmpBox(excludeIds: excludeList, showCurrentUser: true),
                              settings: RouteSettings(
                                arguments: TeamUsers(userIds, selectedUserNames),
                              ),
                            ),
                          );
                          if (data != null) {
                            TeamUsers mydata = data as TeamUsers;
                            setState(() {
                              userIds = mydata.selectedIds;
                              selectedUserNames = mydata.selectedUsers;
                              usersCtrl.text = selectedUserNames.join("\n");
                            });
                          }
                        },
                        suffix: Icon(
                          Icons.arrow_forward_ios,
                          size: MediaQuery.of(context).size.height * 0.025,
                        ),
                      ),
                    ),
                    Padding(
                      padding: setTextFormPaddingStyle(context),
                      child: KFormField(
                        controller: dateCtrl,
                        readOnly: true,
                        label: "Date *",
                        validator: (value) {
                          if (value == null || value.isEmpty) {
                            return "Please select Date";
                          }
                          return null;
                        },
                        onTap: () async {
                          DateTime now = DateTime.now();
                          DateTime initial = selectedDate ?? now;
                          DateTime firstAllowed = now.subtract(const Duration(days: 7));
                          if (initial.isBefore(firstAllowed)) {
                            firstAllowed = initial;
                          }
                          DateTime? date = await showDatePicker(
                            context: context,
                            initialDate: initial,
                            firstDate: firstAllowed,
                            lastDate: DateTime(2050),
                          );
                          if (date != null) {
                            setState(() {
                              selectedDate = date;
                              dateCtrl.text = DateFormat("dd-MM-yyyy").format(date);
                            });
                          }
                        },
                        suffix: Icon(
                          Icons.date_range,
                          size: MediaQuery.of(context).size.height * 0.025,
                        ),
                      ),
                    ),
                    Padding(
                      padding: setTextFormPaddingStyle(context),
                      child: KFormField(
                        controller: descriptionCtrl,
                        label: "Description",
                        minLines: 2,
                        maxLines: 4,
                      ),
                    ),
                    if (!isAddMode) _editEmployeesSection(),
                    const SizedBox(height: 20),
                  ],
                ),
              ),
            ),
          ),
          Visibility(
            visible: _loading,
            child: loadingProgressbar(),
          ),
        ],
      ),
    );
  }
}
