import 'dart:convert';
import 'dart:io';
import 'package:dropdown_search/dropdown_search.dart';
import 'package:flutter/material.dart';
import 'package:flutter/scheduler.dart';
import 'package:get/get.dart';
import 'package:hrms/custom_widgets/file_picker_widget.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:hrms/base/app_colors.dart';
import 'package:hrms/base/common_methods.dart';
import 'package:hrms/base/constants.dart';
import 'package:hrms/base/req_constants.dart';
import 'package:hrms/base/session_expire_alert.dart';
import 'package:hrms/custom_widgets/custom_form_field.dart';
import 'package:hrms/main.dart';
import 'package:hrms/models/EmployeeListModel.dart';
import 'package:hrms/models/LeaveType.dart';
import 'package:hrms/models/company_branch_list_model.dart';
import 'package:hrms/models/leaveDataModel.dart';
import 'package:hrms/models/user_auth_list_model.dart' as username;
import 'package:hrms/network/network.dart';
import 'package:hrms/responsive_ui/responsive_ui.dart';
import '../../../../../../models/gatepass_company_model.dart';
import 'package:hrms/models/menu/employee_gatepass/master/employee_gate_pass_model.dart' as gm;
import 'package:intl/intl.dart';
import '../../../../custom_widgets/user_filters/gatepass_single_user_filter.dart';
import 'components/single_user_select.dart';
import '../../../../models/menu/master/employee_master/emp_leave_policy/available_leave_bal_model.dart' as av;

// ---------------------------------------------------------------------------
// Per-leave-entry state object (replaces 10 parallel lists)
// ---------------------------------------------------------------------------
class ManualLeaveEntry {
  DateTime fromDate;
  DateTime toDate;
  TextEditingController days;
  TextEditingController reason;
  String dayType; // 'Full Day' | 'First Half' | 'Second Half'
  int leaveTypeIndex; // index into leaveTypeList / altLeaveTypeList
  List<String> optionalHolidayDates;
  dynamic attachment;
  bool attachmentFromCamera;
  TextEditingController attachmentName;

  ManualLeaveEntry({
    DateTime? fromDate,
    DateTime? toDate,
    TextEditingController? days,
    TextEditingController? reason,
    this.dayType = 'Full Day',
    this.leaveTypeIndex = 0,
    List<String>? optionalHolidayDates,
    this.attachment = '',
    this.attachmentFromCamera = false,
    TextEditingController? attachmentName,
  })  : fromDate = fromDate ?? DateTime.now(),
        toDate = toDate ?? DateTime.now(),
        days = days ?? TextEditingController(text: '1'),
        reason = reason ?? TextEditingController(),
        optionalHolidayDates = optionalHolidayDates ?? [],
        attachmentName = attachmentName ?? TextEditingController();

  factory ManualLeaveEntry.initial() => ManualLeaveEntry();
}

// ---------------------------------------------------------------------------

class AddManualLeaveScreen extends StatefulWidget {
  final bool isEdit;
  final gm.Data? dataList;

  const AddManualLeaveScreen({super.key, this.isEdit = false, this.dataList});

  @override
  State<AddManualLeaveScreen> createState() => _AddManualLeaveScreenState();
}

class _AddManualLeaveScreenState extends State<AddManualLeaveScreen> {
  final GlobalKey<FormState> _formKey = GlobalKey<FormState>();
  bool _loading = false;
  String? _selectedCompany;
  final List<CompanyData> companyList = [];
  var _selectedCompanyStatus;
  List<int?> userIds = [];
  List<int?> branchIds = [];
  var _selectedUser;
  TextEditingController _userController = TextEditingController();
  List<username.UserList> dataList = [];
  var _selectedBranch;
  List<CompanyBranchListModel> branchs = [];
  int? selectedBranchId;
  int? userId;
  LeaveData leaveData = LeaveData();
  bool isEdit = false;
  List<LeaveType> leaveTypeList = [];
  final regExp = RegExp(r'[\^$*.\[\]{}()?\-"!@#%&/\,><:;_~`+='
      "'"
      ']');
  LeaveType? optional;
  bool checkLeaveType = false;
  List<LeaveType> altLeaveTypeList = [];

  // Single list of entry objects replacing all parallel lists
  List<ManualLeaveEntry> leaveEntries = [ManualLeaveEntry.initial()];

  @override
  void initState() {
    super.initState();
    SchedulerBinding.instance.addPostFrameCallback((_) async {
      setState(() {
        _loading = true;
      });
      // Initialise the first entry dates
      leaveEntries[0].fromDate = DateTime.now();
      leaveEntries[0].toDate = DateTime.now();
      leaveEntries[0].days.text = daysBetween(leaveEntries[0].fromDate, leaveEntries[0].toDate).toString();

      var result = await checkConnectivity();
      if (result) {
        await _loadData();
        callOptionHoliday(leaveEntries[0].fromDate, leaveEntries[0].toDate, 0);
        setState(() {
          _selectedBranch = null;
          selectedBranchId = null;
        });
        await _loadBranchList();
        if (mounted) {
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
    });
  }

  num totalLeaveBalance = 0;
  void getAvailableLeaveBal() async {
    setState(() => _loading = true);
    String url =
        "${AppColors.baseURL}userleave/v1/getUserLeaveBalance?companyMasterID=${_selectedCompany}&userMasterID=${userId}";

    try {
      var resp = await Network.getRequest<av.AvailableLeaveBalModel>(
        url: url,
        fromJson: (json) => av.AvailableLeaveBalModel.fromJson(json),
      );

      if (resp.status == 200) {
        setState(() {
          availableLeaveBalList = resp.data ?? [];
          totalLeaveBalance = calculateTotalBalance();
          _loading = false;
        });
      } else if (resp.status == sessionTimeout) {
        setState(() => _loading = false);
        SessionExpireAlert().show(context);
      } else {
        setState(() => _loading = false);
      }
    } catch (e) {
      if (mounted) {
        setState(() => _loading = false);
        customToast(e.toString());
      }
    }
  }

  num calculateTotalBalance() {
    return availableLeaveBalList.fold(0, (sum, e) => sum + (e.balance ?? 0));
  }

  List<av.Data> availableLeaveBalList = [];

  _loadData() async {
    var result = await checkConnectivity();
    if (result) {
      SharedPreferences prefs = await SharedPreferences.getInstance();
      int? companyId = prefs.getInt("companyId");

      String url = "${AppColors.baseURL}$companyDropdownUrl";

      Map req = {
        paramCompanyMasterId: companyId,
      };

      await Network().getCompanyList(url, jsonEncode(req)).then((resp) async {
        if (resp.status == 200) {
          companyList.clear();

          resp.data?.forEach((element) {
            companyList.add(element);
            if (element.companyMasterID == companyId) {
              _selectedCompanyStatus = element;
              _selectedCompany = element.companyMasterID.toString();
            }
          });
          userId = null;
          _userController.clear();
          await loadUserData();
        } else if (resp.status == sessionTimeout) {
          setState(() {
            _loading = false;
          });
          SessionExpireAlert().show(context);
        } else {
          setState(() {
            _loading = false;
          });
          if (mounted) customToast(resp.message.toString());
        }
      }).catchError((e) {
        debugPrint(e.toString());
        if (mounted) {
          setState(() {
            _loading = false;
          });
        }
        if (mounted) customToast(e.toString());
      });
    } else {
      connectionToast(context);
    }
  }

  List<String> optionalLeaveList = [];

  _getOptionalLeaveDates() async {
    var result = await checkConnectivity();
    if (result) {
      String url = AppColors.baseURL + 'userleave/v1/getOptionalLeaveByUserId?userMasterID=$userId';
      await Network().getOptionalLeave(url).then((response) {
        if (response.status == 200) {
          optionalLeaveList.clear();
          response.data!.forEach((element) {
            optionalLeaveList.add(element.date!);
          });
        } else if (response.status == sessionTimeout) {
          setState(() {
            _loading = false;
          });
          SessionExpireAlert().show(context);
        }
      }).catchError((e) {
        if (mounted) {
          setState(() {
            _loading = false;
          });
        }
        customToast("Not able to Leave Data");
      });
    } else {
      connectionToast(context);
    }
  }

  getLeaveType() async {
    if (userId == null || _selectedCompany == null) {
      return;
    }
    if (mounted) {
      setState(() {
        _loading = true;
      });
    }
    var result = await checkConnectivity();
    if (result) {
      String url = "${AppColors.baseURL}$leaveTypesByUserDropdownUrl";

      Map req = {
        "companyMasterID": _selectedCompany,
        "userMasterID": userId,
      };

      await Network().getLeaveType(url, jsonEncode(req)).then((resp) async {
        if (resp.status == 200) {
          LeaveType? optionalLeave;
          bool optionalLeavePresent = false;
          leaveTypeList.clear();
          altLeaveTypeList.clear();
          resp.data!.forEach((element) {
            if (element.leaveid.toString() == '24') {
              optionalLeavePresent = true;
              optionalLeave = element;
            }
            if (element.leaveid.toString() != '24') {
              leaveTypeList.add(element);
              altLeaveTypeList.add(element);
            }
          });
          if (optionalLeave != null && optionalLeavePresent) {
            leaveTypeList.add(optionalLeave!);
          }
          // Reset all entry leave type indices so they don't go out of bounds
          for (var entry in leaveEntries) {
            entry.leaveTypeIndex = 0;
          }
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
          customToast(e.toString());
        }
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
    return Scaffold(
      appBar: AppBar(
        title: Text(
          widget.isEdit ? "Edit Manual Leave" : "Add Manual Leave",
          style: setAppBarStyle(context),
        ),
        centerTitle: true,
        leadingWidth: MediaQuery.of(context).size.width * 0.10,
        toolbarHeight: responsiveUi().adjustHeight(height) * 0.05,
        iconTheme: setIconThemeStyle(context),
      ),
      body: Stack(
        children: [
          Visibility(
              visible: companyList.isNotEmpty,
              child: Form(
                key: _formKey,
                child: SingleChildScrollView(
                  child: Column(
                    children: [
                      SizedBox(
                        height: height * 0.01,
                      ),
                      _company(),
                      _branch(),
                      _user(),
                      if (availableLeaveBalList.isNotEmpty)
                        Container(
                          width: double.infinity,
                          margin: const EdgeInsets.all(10),
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(
                              12.0,
                            ),
                            border: Border.all(
                              color: AppColors.primaryColor,
                              width: 1,
                            ),
                            color: Colors.white,
                            boxShadow: const [
                              BoxShadow(
                                color: Colors.black26,
                                blurRadius: 8.0,
                                offset: Offset(
                                  0.0,
                                  5.0,
                                ),
                              ),
                            ],
                          ),
                          child: Padding(
                            padding: const EdgeInsets.all(8.0),
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text("Available ($totalLeaveBalance)"),
                                SizedBox(
                                  height: 8,
                                ),
                                Wrap(
                                  runSpacing: 4,
                                  children: availableLeaveBalList.map((e) {
                                    return IntrinsicHeight(
                                      child: Row(
                                        mainAxisSize: MainAxisSize.min,
                                        children: [
                                          Text(
                                            "${e.leaveName}: ",
                                            style: setTitleStyle(context),
                                          ),
                                          Text(
                                            "${e.balance}",
                                            style: setTitleStyle(context).copyWith(fontWeight: FontWeight.w900),
                                          ),
                                          if (availableLeaveBalList.indexOf(e) != availableLeaveBalList.length - 1)
                                            VerticalDivider()
                                        ],
                                      ),
                                    );
                                  }).toList(),
                                ),
                              ],
                            ),
                          ),
                        ),
                      ListView.builder(
                          physics: const NeverScrollableScrollPhysics(),
                          shrinkWrap: true,
                          itemCount: leaveEntries.length,
                          itemBuilder: (BuildContext context, int index) {
                            final entry = leaveEntries[index];
                            return Container(
                              margin: const EdgeInsets.symmetric(
                                horizontal: 10.0,
                                vertical: 15.0,
                              ),
                              padding: const EdgeInsets.symmetric(
                                horizontal: 15.0,
                                vertical: 10.0,
                              ),
                              decoration: BoxDecoration(
                                borderRadius: BorderRadius.circular(
                                  12.0,
                                ),
                                border: Border.all(
                                  color: AppColors.primaryColor,
                                  width: 1,
                                ),
                                color: Colors.white,
                                boxShadow: const [
                                  BoxShadow(
                                    color: Colors.black26,
                                    blurRadius: 8.0,
                                    offset: Offset(
                                      0.0,
                                      5.0,
                                    ),
                                  ),
                                ],
                              ),
                              child: Column(
                                mainAxisSize: MainAxisSize.min,
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Visibility(
                                    visible: leaveEntries.length != 1,
                                    child: Align(
                                      alignment: Alignment.topRight,
                                      child: IconButton(
                                        onPressed: () {
                                          setState(() {
                                            leaveEntries.removeAt(index);
                                          });
                                        },
                                        icon: const Icon(
                                          Icons.clear,
                                        ),
                                      ),
                                    ),
                                  ),
                                  Text(
                                    "Leave Type",
                                    style: setTitleStyle(context),
                                  ),
                                  LeaveTypeWidget(index),
                                  const SizedBox(height: 30),
                                  checkLeaveType
                                      ? Text(
                                          "No Leave types available please contact your HR !",
                                          style: setErrorTextStyle(context),
                                        )
                                      : Container(),
                                  checkLeaveType ? const SizedBox(height: 10) : Container(),
                                  Column(
                                    crossAxisAlignment: CrossAxisAlignment.start,
                                    children: [
                                      Text(
                                        "From",
                                        style: setTitleStyle(context),
                                      ),
                                      const SizedBox(height: 5.0),
                                      Container(
                                        decoration: BoxDecoration(
                                          borderRadius: BorderRadius.circular(
                                            8,
                                          ),
                                          border: Border.all(
                                            color: AppColors.primaryColor,
                                          ),
                                        ),
                                        child: IntrinsicHeight(
                                          child: Row(
                                            mainAxisSize: MainAxisSize.min,
                                            children: [
                                              IconButton(
                                                onPressed: () {
                                                  _selectDate(context, index).then((value) => {
                                                        if (leaveTypeList[entry.leaveTypeIndex].leaveid.toString() ==
                                                            '24')
                                                          {entry.leaveTypeIndex = 0},
                                                        callOptionHoliday(entry.fromDate, entry.toDate, index)
                                                      });
                                                },
                                                icon: const Icon(
                                                  Icons.date_range,
                                                ),
                                              ),
                                              Text(
                                                DateFormat('dd-MM-yyyy').format(entry.fromDate),
                                                style: setTitleStyle(context),
                                              ),
                                              const VerticalDivider(color: Colors.grey),
                                              DropdownButtonHideUnderline(
                                                child: DropdownButton(
                                                  value: entry.dayType,
                                                  style: setTeamTextStyle(context),
                                                  icon: const Icon(Icons.keyboard_arrow_down),
                                                  items: items.map((String items) {
                                                    return DropdownMenuItem(
                                                      value: items,
                                                      child: Text(
                                                        items,
                                                        style: setTitleStyle(context),
                                                      ),
                                                    );
                                                  }).toList(),
                                                  onChanged: (String? newValue) {
                                                    setState(() {
                                                      entry.dayType = newValue!;
                                                      entry.toDate = entry.fromDate;
                                                      if (entry.dayType == 'First Half' ||
                                                          entry.dayType == 'Second Half') {
                                                        entry.days.text = '0.5';
                                                      } else {
                                                        entry.days.text = '1';
                                                      }
                                                    });
                                                    callOptionHoliday(entry.fromDate, entry.toDate, index);
                                                  },
                                                ),
                                              )
                                            ],
                                          ),
                                        ),
                                      ),
                                    ],
                                  ),
                                  const SizedBox(height: 5.0),
                                  Visibility(
                                    visible: entry.dayType == "Full Day",
                                    child: Column(
                                      crossAxisAlignment: CrossAxisAlignment.start,
                                      children: [
                                        Text(
                                          "To",
                                          style: setTitleStyle(context),
                                        ),
                                        const SizedBox(height: 5.0),
                                        Container(
                                          decoration: BoxDecoration(
                                            borderRadius: BorderRadius.circular(
                                              8,
                                            ),
                                            border: Border.all(
                                              color: AppColors.primaryColor,
                                            ),
                                          ),
                                          child: IntrinsicHeight(
                                            child: Row(
                                              mainAxisSize: MainAxisSize.min,
                                              children: [
                                                IconButton(
                                                  onPressed: () {
                                                    _selecttoDate(context, index).then((value) => {
                                                          if (leaveTypeList[entry.leaveTypeIndex].leaveid.toString() ==
                                                              '24')
                                                            {entry.leaveTypeIndex = 0},
                                                          callOptionHoliday(entry.fromDate, entry.toDate, index)
                                                        });
                                                  },
                                                  icon: const Icon(
                                                    Icons.date_range,
                                                  ),
                                                ),
                                                Text(
                                                  DateFormat('dd-MM-yyyy').format(entry.toDate),
                                                  style: setTitleStyle(context),
                                                ).marginOnly(right: 20),
                                              ],
                                            ),
                                          ),
                                        ),
                                      ],
                                    ),
                                  ),
                                  const SizedBox(height: 5.0),
                                  Text(
                                    "Leave Days",
                                    style: setTitleStyle(context),
                                  ),
                                  TextFormField(
                                    readOnly: true,
                                    controller: entry.days,
                                    keyboardType: const TextInputType.numberWithOptions(
                                      decimal: true,
                                    ),
                                    style: setTitleStyle(context),
                                    onChanged: (value) {
                                      setState(() {
                                        entry.toDate = DateTime.now();
                                        if (value != '' && !value.contains(regExp)) {
                                          if (int.tryParse(value) != null && int.parse(value) >= 1) {
                                            entry.toDate = entry.fromDate.add(Duration(days: int.parse(value)));
                                          }
                                        }
                                      });
                                    },
                                  ),
                                  const SizedBox(height: 10.0),
                                  TextFormField(
                                    controller: entry.reason,
                                    style: setTitleStyle(context),
                                    decoration: InputDecoration(
                                      labelText: "Reason *",
                                      labelStyle: setTeamTextStyle(context),
                                      hintText: "Enter Reason",
                                      hintStyle: setTitleStyle(context),
                                      errorStyle: setErrorTextStyle(context),
                                    ),
                                    validator: (args) {
                                      if (args.toString().isEmpty) {
                                        return "This field is required";
                                      } else {
                                        return null;
                                      }
                                    },
                                  ),
                                  const SizedBox(height: 20.0),
                                  KFormField(
                                    label: "Attachment ",
                                    hint: 'Select File',
                                    controller: entry.attachmentName,
                                    readOnly: true,
                                    onTap: () => selectAttachment(index),
                                  ),
                                  Visibility(
                                      visible: entry.optionalHolidayDates.isNotEmpty,
                                      child: Padding(
                                        padding: const EdgeInsets.only(top: 8.0),
                                        child: Text(
                                          "Note : You can also apply optional holiday for ${entry.optionalHolidayDates.join(",")}",
                                          style: setBigTitleStyle(context).copyWith(color: Colors.green),
                                        ),
                                      )),
                                  const SizedBox(height: 10.0),
                                  Visibility(
                                    visible: index == leaveEntries.length - 1 && isEdit == false,
                                    child: Row(
                                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                      children: [
                                        Visibility(
                                          visible: index == leaveEntries.length - 1 && isEdit == false,
                                          child: Flexible(
                                            child: Padding(
                                              padding: const EdgeInsets.only(right: 4.0),
                                              child: ElevatedButton(
                                                onPressed: () {
                                                  setState(() {
                                                    leaveEntries.add(ManualLeaveEntry.initial());
                                                    final newEntry = leaveEntries.last;
                                                    callOptionHoliday(
                                                        newEntry.fromDate, newEntry.toDate, leaveEntries.length - 1);
                                                  });
                                                },
                                                child: Padding(
                                                  padding: const EdgeInsets.fromLTRB(10, 8, 10, 8),
                                                  child: Text(
                                                    "Add Another Leave",
                                                    overflow: TextOverflow.ellipsis,
                                                    maxLines: 1,
                                                    style: setButtonTextStyle(context),
                                                  ),
                                                ),
                                              ),
                                            ),
                                          ),
                                        ),
                                        Visibility(
                                          visible: index == leaveEntries.length - 1,
                                          child: Center(
                                            child: ElevatedButton(
                                              onPressed: _loading
                                                  ? () {}
                                                  : () async {
                                                      if (leaveTypeList.isNotEmpty) {
                                                        var result = await checkConnectivity();
                                                        if (result) {
                                                          if (_formKey.currentState!.validate()) {
                                                            if (validation()) {
                                                              _addApiCall();
                                                            }
                                                          }
                                                        } else {
                                                          connectionToastLocal();
                                                        }
                                                      } else {
                                                        setState(() {
                                                          checkLeaveType = true;
                                                        });
                                                      }
                                                    },
                                              child: Text(
                                                !isEdit ? "Submit Leave" : "Update Leave",
                                                style: setButtonTextStyle(context),
                                              ),
                                            ),
                                          ),
                                        ),
                                      ],
                                    ),
                                  ),
                                ],
                              ),
                            );
                          }),
                    ],
                  ),
                ),
              )),
          Visibility(
              visible: _loading,
              child: SizedBox(
                height: MediaQuery.of(context).size.height,
                width: MediaQuery.of(context).size.width,
                child: const Center(
                  child: CircularProgressIndicator(),
                ),
              ))
        ],
      ),
    );
  }

  _loadBranchList({bool isEdit = false}) async {
    var result = await checkConnectivity();
    if (result) {
      setState(() {
        _loading = true;
      });
      String url = AppColors.baseURL + getCompany + _selectedCompany!;

      await Network().BranchList(url).then((resp) {
        if (resp.isNotEmpty) {
          for (var element in resp) {
            branchs.add(element);
            if (isEdit) if (widget.dataList!.branch != null || widget.dataList!.branch != '') {
              if (element.branchName == widget.dataList!.branch) {
                _selectedBranch = element;
                selectedBranchId = element.branchMasterID;
              }
            }
            if (widget.dataList != null && widget.dataList?.employee?.userMasterID != null) {
              _userController.text = widget.dataList!.employee!.displayName!;
              userId = widget.dataList!.employee!.userMasterID;
            }
          }
        }
        setState(() {
          _loading = false;
        });
      }).catchError((e) {
        debugPrint(e.toString());
        if (mounted) customToast(e.toString());
      });
    } else {
      customToast(AppColors.connectError);
    }
  }

  final List<Data> userList = [];

  loadUserData() async {
    setState(() {
      _loading = true;
    });
    var result = await checkConnectivity();
    SharedPreferences prefs = await SharedPreferences.getInstance();

    String? userOfId = prefs.getString("userid");

    if (result) {
      String url = AppColors.baseURL + getEmployeeListApi;

      Map req = {
        paramCompanyMasterId: _selectedCompany,
        paramBranchMasterID: '',
        "departmentID": '',
      };
      await Network().getEmployeeListModel(url, jsonEncode(req)).then((resp) async {
        if (resp.status == 200) {
          userList.clear();
          resp.data?.forEach((element) {
            userList.add(element);
            if (element.userMasterID.toString() == userOfId) {
              userId = element.userMasterID;
              _userController.text = element.displayName!;
            }
          });
          if (userId != null) {
            _getOptionalLeaveDates();
            getAvailableLeaveBal();
            await getLeaveType();
          }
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
        debugPrint(e.toString());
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

  Widget _company() => Padding(
        padding: const EdgeInsets.all(10),
        child: IgnorePointer(
          ignoring: widget.isEdit ? true : false,
          child: DropdownSearch<CompanyData>(
            validator: (CompanyData? value) {
              if (value == "" || value == null) {
                return 'This field is required';
              } else {
                return null;
              }
            },
            selectedItem: _selectedCompanyStatus,
            popupProps: PopupProps.menu(
              showSearchBox: true,
              constraints: BoxConstraints(maxHeight: MediaQuery.of(context).size.height / 3),
            ),
            dropdownButtonProps: DropdownButtonProps(
              icon: const Icon(Icons.arrow_drop_down),
              iconSize: MediaQuery.of(context).size.width / 15,
            ),
            dropdownDecoratorProps: DropDownDecoratorProps(
              baseStyle: setTitleStyle(context),
              dropdownSearchDecoration: InputDecoration(
                labelText: "Select Company *",
                labelStyle: setTitleStyle(context),
                errorStyle: setErrorTextStyle(context),
                focusedBorder: OutlineInputBorder(
                  borderSide: const BorderSide(
                    color: AppColors.primaryColor,
                    width: 1.5,
                  ),
                  borderRadius: BorderRadius.circular(12.0),
                ),
                filled: true,
                fillColor: Colors.white,
                border: OutlineInputBorder(
                  borderSide: const BorderSide(
                    color: Colors.grey,
                    width: 1.5,
                  ),
                  borderRadius: BorderRadius.circular(12.0),
                ),
                isDense: true,
              ),
            ),
            itemAsString: (CompanyData? value) => "${value?.companyName}",
            items: widget.isEdit ? [] : companyList,
            onChanged: (CompanyData? data) async {
              setState(() {
                availableLeaveBalList.clear();
                totalLeaveBalance = 0;
                _selectedCompany = data!.companyMasterID.toString();
                userId = null;
                _userController.clear();
                branchs.clear();
                _selectedBranch = null;
                selectedBranchId = null;
                // Reset all entries' leave type index
                for (var entry in leaveEntries) {
                  entry.leaveTypeIndex = 0;
                }
              });
              await _loadBranchList();
            },
          ),
        ),
      );

  // branch
  Widget _branch() => Padding(
        padding: const EdgeInsets.all(10),
        child: DropdownSearch<CompanyBranchListModel>(
          selectedItem: _selectedBranch,
          dropdownButtonProps: DropdownButtonProps(
            icon: const Icon(Icons.arrow_drop_down),
            iconSize: MediaQuery.of(context).size.width / 15,
          ),
          popupProps: PopupProps.menu(
            showSearchBox: true,
            constraints: BoxConstraints(maxHeight: MediaQuery.of(context).size.height / 3),
          ),
          dropdownDecoratorProps: DropDownDecoratorProps(
            baseStyle: setTitleStyle(context),
            dropdownSearchDecoration: InputDecoration(
              labelText: "Select Branch",
              labelStyle: setTitleStyle(context),
              errorStyle: setErrorTextStyle(context),
              focusedBorder: OutlineInputBorder(
                borderSide: const BorderSide(
                  color: AppColors.primaryColor,
                  width: 1.5,
                ),
                borderRadius: BorderRadius.circular(12.0),
              ),
              filled: true,
              fillColor: Colors.white,
              border: OutlineInputBorder(
                borderSide: const BorderSide(
                  color: Colors.grey,
                  width: 1.5,
                ),
                borderRadius: BorderRadius.circular(12.0),
              ),
              isDense: true,
            ),
          ),
          itemAsString: (CompanyBranchListModel? value) => "${value?.branchName}",
          items: branchs,
          onChanged: (CompanyBranchListModel? data) async {
            setState(() {
              availableLeaveBalList.clear();
              totalLeaveBalance = 0;
              _selectedBranch = data;
              selectedBranchId = int.tryParse(data!.branchMasterID.toString());
              userId = null;
              _userController.clear();
            });
          },
        ),
      );

  // user filter
  Widget _user() {
    return Padding(
      padding: const EdgeInsets.all(10),
      child: KFormField(
        controller: _userController,
        readOnly: true,
        maxLines: 4,
        onTap: () async {
          if (_selectedCompany == null) {
            customToast("Please Select Your Company !");
          } else if (_selectedCompany != null && selectedBranchId == null) {
            var data = await Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => GatePassSingleUserFilter(
                    departmentIds: const [],
                    branchIds: [selectedBranchId],
                    cmpid: _selectedCompany,
                  ),
                ));
            if (data != null) {
              setState(() {
                SingleFilterUser mydata = data as SingleFilterUser;
                userId = mydata.selectedId;
                _userController.text = mydata.selectedUser!;
              });
              _getOptionalLeaveDates();
              getAvailableLeaveBal();
              await getLeaveType();
              for (var entry in leaveEntries) {
                entry.leaveTypeIndex = 0;
              }
            }
          } else if (selectedBranchId != null) {
            var data = await Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => SingleUserSelectScreen(
                    branchId: selectedBranchId!,
                  ),
                ));
            if (data != null) {
              setState(() {
                SingleUser mydata = data as SingleUser;
                userId = mydata.selectedId;
                _userController.text = mydata.selectedUser!;
              });
              _getOptionalLeaveDates();
              getAvailableLeaveBal();
              await getLeaveType();
              for (var entry in leaveEntries) {
                entry.leaveTypeIndex = 0;
              }
            }
          }
          for (int index = 0; index < leaveEntries.length; index++) {
            final entry = leaveEntries[index];
            if (leaveTypeList.isNotEmpty && leaveTypeList[entry.leaveTypeIndex].leaveid.toString() == '24') {
              entry.leaveTypeIndex = 0;
            }
            callOptionHoliday(entry.fromDate, entry.toDate, index);
          }
        },
        label: "Select User *",
        validator: (var args) {
          if (args == "" || _selectedUser == "") {
            return 'This field is required';
          } else {
            return null;
          }
        },
        suffix: Icon(
          Icons.arrow_forward_ios,
          size: MediaQuery.of(context).size.height * 0.025,
        ),
      ),
    );
  }

  bool checkIfOptional(int index) {
    final entry = leaveEntries[index];
    DateTime fmDate = DateFormat('yyyy-MM-dd').parse(entry.fromDate.toString());
    String formattedFmDate = DateFormat('yyyy-MM-dd').format(fmDate);
    DateTime tDate = DateFormat('yyyy-MM-dd').parse(entry.toDate.toString());
    String formattedTDate = DateFormat('yyyy-MM-dd').format(tDate);
    if (formattedFmDate == formattedTDate) {
      for (var o in optionalLeaveList) {
        if (o.toString() == formattedFmDate) {
          return true;
        }
      }
    }
    return false;
  }

  LeaveTypeWidget(int index) {
    final entry = leaveEntries[index];
    if (checkIfOptional(index)) {
      return leaveTypeList.isNotEmpty
          ? DropdownButtonFormField(
              value: entry.leaveTypeIndex,
              style: setTeamTextStyle(context),
              icon: const Icon(Icons.keyboard_arrow_down),
              items: leaveTypeList.map((LeaveType items) {
                return DropdownMenuItem(
                  value: leaveTypeList.indexOf(items),
                  child: Text(
                    items.leavedesc ?? "",
                  ),
                );
              }).toList(),
              onChanged: (newValue) {
                setState(() {
                  entry.leaveTypeIndex = int.parse(newValue.toString());
                });
              },
            )
          : const SizedBox.shrink();
    } else {
      return altLeaveTypeList.isNotEmpty
          ? DropdownButtonFormField(
              value: entry.leaveTypeIndex < altLeaveTypeList.length ? entry.leaveTypeIndex : 0,
              style: setTeamTextStyle(context),
              icon: const Icon(Icons.keyboard_arrow_down),
              items: altLeaveTypeList.map((LeaveType items) {
                return DropdownMenuItem(
                  value: altLeaveTypeList.indexOf(items),
                  child: Text(
                    items.leavedesc ?? "",
                  ),
                );
              }).toList(),
              onChanged: (newValue) {
                setState(() {
                  entry.leaveTypeIndex = int.parse(newValue.toString());
                });
              },
            )
          : const SizedBox.shrink();
    }
  }

  callOptionHoliday(startDateData, endDateData, int index) async {
    if (userId == null) {
      return;
    }
    DateTime fmDate = DateFormat('yyyy-MM-dd').parse(startDateData.toString());
    String formattedFmDate = DateFormat('yyyy-MM-dd').format(fmDate);
    DateTime tDate = DateFormat('yyyy-MM-dd').parse(endDateData.toString());
    String formattedTDate = DateFormat('yyyy-MM-dd').format(tDate);
    setState(() {
      _loading = true;
    });
    var result = await checkConnectivity();
    if (result) {
      String url = AppColors.baseURL +
          getOptionalLeaveUrl +
          '?userMasterID=$userId&startDate=$formattedFmDate&endDate=$formattedTDate';

      await Network().getOptionalHoliday(url).then((resp) async {
        if (resp.status == 200) {
          leaveEntries[index].optionalHolidayDates.clear();
          resp.data?.forEach((date) {
            DateTime dateTime = DateFormat('yyyy-MM-dd').parse(date.date!);
            String formattedDate = DateFormat('dd-MM-yyyy').format(dateTime);
            leaveEntries[index].optionalHolidayDates.add(formattedDate);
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
      });
    } else {
      setState(() {
        _loading = false;
      });
      connectionToast(context);
    }
  }

  connectionToastLocal() {
    setState(() {
      _loading = false;
    });
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(
          AppColors.connectError,
          textAlign: TextAlign.center,
          style: const TextStyle(
            color: Colors.white,
          ),
        ),
        duration: const Duration(seconds: 1),
      ),
    );
  }

  Future<void> _selectDate(BuildContext context, int index) async {
    final entry = leaveEntries[index];
    final DateTime? pickedDate = await showDatePicker(
        context: context, initialDate: entry.fromDate, firstDate: DateTime(2015), lastDate: DateTime(2050));
    if (pickedDate != null && pickedDate != entry.fromDate) {
      setState(() {
        entry.fromDate = pickedDate;
        if (entry.dayType == 'First Half' || entry.dayType == 'Second Half') {
          entry.toDate = entry.fromDate;
          entry.days.text = '0.5';
        } else {
          entry.days.text = daysBetween(entry.fromDate, entry.toDate).toString();
        }

        if (double.parse(entry.days.text) < 0) {
          entry.days.text = '0';
        }
      });
    }
  }

  Future<void> _selecttoDate(BuildContext context, int index) async {
    final entry = leaveEntries[index];
    final DateTime? pickedDate = await showDatePicker(
      context: context,
      initialDate: entry.toDate,
      firstDate: DateTime(2015),
      lastDate: DateTime(2050),
    );
    if (pickedDate != null && pickedDate != entry.toDate) {
      setState(() {
        entry.toDate = pickedDate;
        entry.days.text = daysBetween(entry.fromDate, entry.toDate).toString();
        if (int.parse(entry.days.text) < 0) {
          entry.days.text = '0';
        }
      });
    }
  }

  var items = [
    'Full Day',
    'First Half',
    'Second Half',
  ];

  bool validation() {
    var reply = false;
    for (var i = 0; i < leaveEntries.length; i++) {
      final entry = leaveEntries[i];
      bool value = double.parse(entry.days.text) < 0;
      DateTime formattedFromDate = DateFormat('yyyy-MM-dd').parse(entry.fromDate.toString());
      DateTime formattedToDate = DateFormat('yyyy-MM-dd').parse(entry.toDate.toString());
      if (formattedFromDate.isAfter(formattedToDate) && entry.dayType == items[0]) {
        customToast('Please Select Valid From Date');
        reply = false;
      } else if (entry.days.text == "0") {
        customToast('Please enter valid Leave Days');
        reply = false;
      } else if (value) {
        customToast('Please enter valid Leave Days');
        reply = false;
      } else {
        reply = true;
      }
    }

    // Check for duplicate/overlapping leaves
    if (reply && !checkForDuplicateLeaves()) {
      return false;
    }

    return reply;
  }

  bool checkForDuplicateLeaves() {
    for (var i = 0; i < leaveEntries.length; i++) {
      DateTime fromDate1 = DateFormat('yyyy-MM-dd').parse(leaveEntries[i].fromDate.toString());
      DateTime toDate1 = DateFormat('yyyy-MM-dd').parse(leaveEntries[i].toDate.toString());
      String dayType1 = leaveEntries[i].dayType;

      for (var j = i + 1; j < leaveEntries.length; j++) {
        DateTime fromDate2 = DateFormat('yyyy-MM-dd').parse(leaveEntries[j].fromDate.toString());
        DateTime toDate2 = DateFormat('yyyy-MM-dd').parse(leaveEntries[j].toDate.toString());
        String dayType2 = leaveEntries[j].dayType;

        // Check if date ranges overlap
        bool datesOverlap = !(toDate1.isBefore(fromDate2) || fromDate1.isAfter(toDate2));

        if (datesOverlap) {
          if (hasConflict(fromDate1, toDate1, dayType1, fromDate2, toDate2, dayType2)) {
            customToast('Cannot add duplicate or conflicting leaves for the same date');
            return false;
          }
        }
      }
    }
    return true;
  }

  bool hasConflict(DateTime from1, DateTime to1, String type1, DateTime from2, DateTime to2, String type2) {
    List<DateTime> dates1 = getDatesInRange(from1, to1);
    List<DateTime> dates2 = getDatesInRange(from2, to2);

    for (var date1 in dates1) {
      for (var date2 in dates2) {
        if (isSameDay(date1, date2)) {
          if (type1 == 'Full Day' || type2 == 'Full Day') {
            return true;
          } else if (type1 == type2) {
            return true;
          }
          // First Half and Second Half on same day is allowed
        }
      }
    }
    return false;
  }

  List<DateTime> getDatesInRange(DateTime start, DateTime end) {
    List<DateTime> dates = [];
    DateTime current = start;
    while (current.isBefore(end) || isSameDay(current, end)) {
      dates.add(current);
      current = current.add(const Duration(days: 1));
    }
    return dates;
  }

  bool isSameDay(DateTime date1, DateTime date2) {
    return date1.year == date2.year && date1.month == date2.month && date1.day == date2.day;
  }

  Future _addApiCall() async {
    setState(() {
      _loading = true;
    });
    var result = await checkConnectivity();
    if (result) {
      SharedPreferences prefs = await SharedPreferences.getInstance();

      var prefUserid = prefs.getString('userid');
      String url = AppColors.baseURL + addNewLeaveUrl;
      List<ManualLeaveListDataModel> leaveList = [];
      for (int i = 0; i < leaveEntries.length; i++) {
        final entry = leaveEntries[i];
        leaveList.add(
          ManualLeaveListDataModel(
              dayType: entry.dayType,
              fromDate: DateFormat('yyyy-MM-dd').format(entry.fromDate).toString(),
              leaveDays: double.parse(entry.days.text.toString()),
              leaveTranId: leaveTypeList[entry.leaveTypeIndex].leavetran,
              leaveId: leaveTypeList[entry.leaveTypeIndex].leaveid,
              remark: entry.reason.text.toString(),
              toDate: entry.dayType == "Full Day"
                  ? DateFormat('yyyy-MM-dd').format(entry.toDate).toString()
                  : DateFormat('yyyy-MM-dd').format(entry.fromDate).toString(),
              compId: int.parse(_selectedCompany!),
              createBy: prefUserid,
              createByIp: "",
              status: 1,
              attachment: entry.attachment ?? '',
              attachmentFromCamera: entry.attachmentFromCamera,
              attachmentName: entry.attachmentName.text,
              userId: userId.toString()),
        );
      }
      await Network().addManualLeave(url: url, leaveList: leaveList).then((resp) async {
        if (resp.status == 200) {
          customToast('${resp.message}');
          Navigator.pop(context, true);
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
          customToast('${resp.message}');
        }
      }).catchError((e) {
        setState(() {
          _loading = false;
        });
        customToast(e.toString());
      });
    } else {
      setState(() {
        _loading = false;
      });
      connectionToast(context);
    }
  }

  void selectAttachment(int index) {
    FocusScope.of(context).unfocus();
    final entry = leaveEntries[index];
    FilePickerWidget.show(
      context: context,
      showCamera: true,
      showGallery: true,
      showFiles: true,
      onFilePicked: (result) {
        setState(() {
          entry.attachmentName.text = result.file!.path.split('/').last;
          if (result.source == PickedFileSource.camera) {
            entry.attachmentFromCamera = true;
            entry.attachment = result.file;
          } else {
            entry.attachmentFromCamera = false;
            entry.attachment = [result.file];
          }
        });
      },
    );
  }
}

class ManualLeaveListDataModel {
  String? dayType;
  String? fromDate;
  double? leaveDays;
  int? leaveTranId;
  int? leaveId;
  String? remark;
  String? toDate;
  int? compId;
  String? createBy;
  String? createByIp;
  int? status;
  String? userId;
  var attachment;
  String? attachmentName;
  bool attachmentFromCamera;

  TextEditingController attachmentController = TextEditingController();

  ManualLeaveListDataModel({
    this.dayType,
    this.fromDate,
    this.leaveDays,
    this.leaveTranId,
    required this.leaveId,
    this.remark,
    this.toDate,
    this.compId,
    this.createBy,
    this.createByIp,
    this.status,
    this.userId,
    this.attachment,
    this.attachmentName,
    this.attachmentFromCamera = false,
  });
}
