import 'dart:convert';
import 'dart:io';
import 'package:dropdown_search/dropdown_search.dart';
import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:hrms/base/app_colors.dart';
import 'package:hrms/base/common_methods.dart';
import 'package:hrms/base/req_constants.dart';
import 'package:hrms/base/session_expire_alert.dart';
import 'package:hrms/custom_widgets/misc/empty_widget.dart';
import 'package:hrms/custom_widgets/custom_form_field.dart';
import 'package:hrms/main.dart';
import 'package:hrms/models/menu/roles/role_load_model.dart';
import 'package:hrms/models/menu/roles/role_permission_model.dart' as re;
import 'package:hrms/network/network.dart';
import 'package:hrms/responsive_ui/responsive_ui.dart';

import '../../../../models/gatepass_company_model.dart';

class ViewRoleScreen extends StatefulWidget {
  final int? roleId;
  final bool fromUserPermission;
  const ViewRoleScreen(this.roleId, {super.key, this.fromUserPermission = false});
  @override
  State<ViewRoleScreen> createState() => _ViewRoleScreenState();
}

class _ViewRoleScreenState extends State<ViewRoleScreen> {
  bool _loading = true;
  List<Data> dataList = [];

  @override
  void initState() {
    checkConnection();
    super.initState();
  }

  TextEditingController roleNameController = TextEditingController();
  Future<void> _loadCompany() async {
    var result = await checkConnectivity();
    if (result) {
      SharedPreferences prefs = await SharedPreferences.getInstance();
      int? companyId = prefs.getInt("companyId");

      String url = "${AppColors.baseURL}$companyDropdownUrl";

      Map req = {
        paramCompanyMasterId: companyId,
      };

      await Network().getCompanyList(url, jsonEncode(req)).then((resp) {
        if (resp.status == 200) {
          companyList.clear();

          resp.data?.forEach((element) {
            companyList.add(element);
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
          if (mounted) customToast(resp.message.toString());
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
      connectionToast(context);
    }
  }

  Future<void> checkConnection() async {
    var result = await checkConnectivity();
    if (result) {
      await _loadCompany();
      await loadData();
      await loadSelectedRoles();
    } else {
      setState(() {
        _loading = false;
      });
      customToast(AppColors.connectError);
    }
  }

  Future<void> loadData() async {
    try {
      if (mounted) {
        setState(() {
          _loading = true;
        });
      }
      SharedPreferences prefs = await SharedPreferences.getInstance();
      int? companyId = prefs.getInt("companyId");

      String url = '${AppColors.baseURL}formmaster/v1/getforms?companyMasterID=$companyId';

      await Network().getIndividualRoleList(url).then((resp) async {
        if (resp.data == null && resp.data!.isEmpty) {
          setState(() {
            _loading = false;
          });
          return;
        }
        dataList.clear();
        resp.data?.forEach((data) async {
          dataList.add(data);
        });
        if (mounted) {
          setState(() {
            _loading = false;
          });
        }
      }).whenComplete(() {
        if (mounted) {
          setState(() {
            _loading = false;
          });
        }
      });
    } on SocketException {
      if (mounted) {
        setState(() {
          _loading = false;
        });
      }
      ScaffoldMessenger.of(context).showSnackBar(const SnackBar(
        content: Text(
          'Check Your Internet Connection',
          textAlign: TextAlign.center,
        ),
        duration: Duration(seconds: 2),
      ));
    } catch (e) {
      if (mounted) {
        setState(() {
          _loading = false;
        });
      }
      ScaffoldMessenger.of(context).showSnackBar(const SnackBar(
        content: Text(
          'Error occur while loading data!',
          textAlign: TextAlign.center,
        ),
        duration: Duration(seconds: 2),
      ));
    }
  }

  Future<void> _BranchList(comId, List<int?> ids) async {
    var result = await checkConnectivity();
    if (result) {
      setState(() {
        _loading = true;
      });
      String url = "${AppColors.baseURL}$branchDropdownUrl${comId}";

      await Network().BranchList(url).then((resp) {
        if (resp.isNotEmpty) {
          for (var element in resp) {
            for (var id in ids) {
              if (id.toString() == element.branchMasterID.toString()) {
                branchNameController.text += '${element.branchName}\n';
              }
            }
          }
        }
        setState(() {
          _loading = false;
        });
      }).catchError((e) {
        customToast(e.toString());
      });
    } else {
      customToast(AppColors.connectError);
    }
  }

  TextEditingController branchNameController = TextEditingController();
  Widget getRole() {
    return Column(
      children: [
        Padding(
          padding: const EdgeInsets.all(4.0),
          child: _selectRole(),
        ),
        if (selectedRole == 'Company Wise')
          Padding(
            padding: const EdgeInsets.all(4.0),
            child: _selectAccessType(),
          ),
        if (selectedRole == 'Branch Wise')
          Padding(
            padding: const EdgeInsets.all(8.0),
            child: KFormField(
              readOnly: true,
              maxLines: 4,
              controller: branchNameController,
              label: 'Select Branch *',
              validator: (args) {
                if (args.toString().isEmpty) {
                  return "This field is required";
                } else {
                  return null;
                }
              },
            ),
          ),
      ],
    );
  }

  List<re.Data> rolePermission = [];
  Future<void> loadSelectedRoles() async {
    try {
      if (mounted) {
        setState(() {
          _loading = true;
        });
      }

      String url = '${AppColors.baseURL}roleMaster/v1/getRoleMasterById/${widget.roleId}';

      await Network().getRolePermission(url).then((resp) async {
        if (resp.data == null && resp.data!.isEmpty) {
          setState(() {
            _loading = false;
          });
          return;
        }
        rolePermission.clear();
        roleNameController.text = resp.roleMaster?.roleName ?? '';

        for (var element in companyList) {
          if (element.companyMasterID.toString() == resp.roleMaster!.companyMasterID.toString()) {
            _selectedCompanyStatus = element;
          }
        }
        roleNameController.text = resp.roleMaster?.roleName ?? '';
        selectedRole = resp.roleMaster!.roleType == 'branchWise' ? 'Branch Wise' : 'Company Wise';
        if (selectedRole == 'Company Wise') {
          if (resp.roleMaster!.companyAccessType == 'ownCompany') {
            selectedAccessType = 'Own Company';
          } else {
            selectedAccessType = 'Own + Child Company';
          }
        } else {
          await _BranchList(_selectedCompanyStatus!.companyMasterID, resp.allBranch ?? []);
        }

        resp.data?.forEach((data) async {
          for (var element in dataList) {
            if (data.formMasterID == element.formMasterID) {
              element.formSelected = true;
            }
            element.parentFormMasterID?.forEach((e) {
              if (e.formMasterID.toString() == data.formMasterID.toString()) {
                e.formSelected = true;
                e.workerTypeSelected = data.hasWorkerTypes ?? false;
                data.workerTypes?.forEach((element) {
                  for (var worker in listWorkerTypes) {
                    if (element == worker.value) {
                      e.selectedWorkers.add(worker);
                    }
                  }
                });
                e.operation?.forEach((p) {
                  if (p.operationID.toString() == data.operationID.toString()) {
                    p.formSelected = true;
                  }
                });
              }
            });
          }
          rolePermission.add(data);
        });
        if (mounted) {
          setState(() {
            _loading = false;
          });
        }
      }).whenComplete(() {
        if (mounted) {
          setState(() {
            _loading = false;
          });
        }
      });
    } on SocketException {
      if (mounted) {
        setState(() {
          _loading = false;
        });
      }
      ScaffoldMessenger.of(context).showSnackBar(const SnackBar(
        content: Text(
          'Check Your Internet Connection',
          textAlign: TextAlign.center,
        ),
        duration: Duration(seconds: 2),
      ));
    } catch (e) {
      if (mounted) {
        setState(() {
          _loading = false;
        });
      }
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
          "View Role",
          style: setAppBarStyle(context),
        ),
        centerTitle: true,
        leadingWidth: MediaQuery.of(context).size.width * 0.10,
        toolbarHeight: responsiveUi().adjustHeight(height) * 0.05,
        iconTheme: IconThemeData(
          size: responsiveUi().adjustWidth(width) * 0.060,
          color: Colors.white,
        ),
      ),
      body: _loading
          ? const Center(
              child: CircularProgressIndicator(),
            )
          : dataList.isEmpty && !_loading
              ? const EmptyWidget(msg: "data not found")
              : ListView.builder(
                  itemCount: widget.fromUserPermission ? dataList.length : dataList.length + 1,
                  itemBuilder: (context, index) {
                    if (!widget.fromUserPermission && index == 0) {
                      // Top section with dropdowns
                      return Column(
                        children: [
                          const SizedBox(height: 10),
                          Padding(
                            padding: const EdgeInsets.all(4.0),
                            child: _company(),
                          ),
                          Padding(
                            padding: const EdgeInsets.all(8.0),
                            child: KFormField(
                              inputEnabled: false,
                              readOnly: true,
                              controller: roleNameController,
                              label: 'Role Name *',
                              validator: (args) {
                                if (args.toString().isEmpty) {
                                  return "This field is required";
                                } else {
                                  return null;
                                }
                              },
                            ),
                          ),
                          getRole(),
                          const SizedBox(height: 10),
                        ],
                      );
                    }
                    return getTile(dataList[widget.fromUserPermission ? index : index - 1]);
                  },
                ),
    );
  }

  CompanyData? _selectedCompanyStatus;
  List<CompanyData> companyList = [];

  Widget _company() => Padding(
        padding: const EdgeInsets.all(5),
        child: DropdownSearch<CompanyData>(
            enabled: false,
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
            items: companyList,
            onChanged: null),
      );
  List<String> roleList = ['Company Wise', 'Branch Wise'];
  var selectedRole;
  Widget _selectRole() => Padding(
        padding: const EdgeInsets.all(5),
        child: DropdownSearch<String>(
            enabled: false,
            validator: (String? value) {
              if (value == "" || value == null) {
                return 'This field is required';
              } else {
                return null;
              }
            },
            selectedItem: selectedRole,
            popupProps: PopupProps.menu(
              showSearchBox: false,
              constraints: BoxConstraints(maxHeight: MediaQuery.of(context).size.height / 4),
            ),
            dropdownButtonProps: DropdownButtonProps(
              icon: const Icon(Icons.arrow_drop_down),
              iconSize: MediaQuery.of(context).size.width / 15,
            ),
            dropdownDecoratorProps: DropDownDecoratorProps(
              baseStyle: setTitleStyle(context),
              dropdownSearchDecoration: InputDecoration(
                labelText: "Select Role Type *",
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
            itemAsString: (String? value) => "${value}",
            items: roleList,
            onChanged: null),
      );
  List<String> AccessType = ['Own Company', 'Own + Child Company'];
  var selectedAccessType;
  Widget _selectAccessType() => Padding(
        padding: const EdgeInsets.all(5),
        child: DropdownSearch<String>(
            enabled: false,
            validator: (String? value) {
              if (value == "" || value == null) {
                return 'This field is required';
              } else {
                return null;
              }
            },
            selectedItem: selectedAccessType,
            popupProps: PopupProps.menu(
              showSearchBox: false,
              constraints: BoxConstraints(maxHeight: MediaQuery.of(context).size.height / 4),
            ),
            dropdownButtonProps: DropdownButtonProps(
              icon: const Icon(Icons.arrow_drop_down),
              iconSize: MediaQuery.of(context).size.width / 15,
            ),
            dropdownDecoratorProps: DropDownDecoratorProps(
              baseStyle: setTitleStyle(context),
              dropdownSearchDecoration: InputDecoration(
                labelText: "Select Company Access Type *",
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
            itemAsString: (String? value) => "${value}",
            items: AccessType,
            onChanged: null),
      );

  bool getMenuSelectedBool(Data data) {
    if (data.parentFormMasterID!.isEmpty && data.formSelected) {
      return true;
    }
    bool MenuPermission = true;
    data.parentFormMasterID?.forEach((element) {
      if (element.formSelected != true) {
        MenuPermission = false;
      }
    });
    return MenuPermission;
  }

  Widget getTile(Data data) {
    return ExpansionTile(
      collapsedShape: RoundedRectangleBorder(side: BorderSide(color: Colors.grey.shade200, width: 0.5)),
      leading: Checkbox(value: getMenuSelectedBool(data), onChanged: null),
      title: Row(
        children: [
          Padding(
            padding: const EdgeInsets.all(16.0),
            child: Container(
              height: MediaQuery.of(context).size.width * 0.09,
              width: MediaQuery.of(context).size.width * 0.09,
              decoration: BoxDecoration(image: DecorationImage(image: AssetImage(getAssetImage(data)))),
            ),
          ),
          Text(
            "${data.formName}",
            style: setBigTitleStyle(context),
          ),
        ],
      ),
      children: [
        Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            data.parentFormMasterID!.isEmpty
                ? const SizedBox(
                    height: 60,
                    child: Center(child: Text("No Permission Found")),
                  )
                : Flexible(
                    child: SingleChildScrollView(
                      child: Column(
                        children: data.parentFormMasterID!
                            .map((e) => Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Container(
                                      color: Colors.grey.shade200,
                                      child: Row(
                                        children: [
                                          Checkbox(
                                              visualDensity: VisualDensity.compact,
                                              value: e.formSelected,
                                              onChanged: null),
                                          Flexible(
                                              child: Padding(
                                            padding: const EdgeInsets.only(right: 8.0),
                                            child: Text("${e.formName}"),
                                          )),
                                        ],
                                      ),
                                    ),
                                    Wrap(
                                      children: e.operation!
                                          .map((d) => Padding(
                                                padding: const EdgeInsets.symmetric(horizontal: 12.0),
                                                child: Row(
                                                  mainAxisSize: MainAxisSize.min,
                                                  children: [
                                                    Checkbox(
                                                        shape: RoundedRectangleBorder(
                                                            borderRadius: BorderRadius.circular(30)),
                                                        value: d.formSelected,
                                                        onChanged: null),
                                                    Text(d.operationName ?? ''),
                                                  ],
                                                ),
                                              ))
                                          .toList(),
                                    ),
                                    if (e.isWorkerTypeBased ?? false)
                                      Padding(
                                        padding: const EdgeInsets.only(left: 36),
                                        child: Padding(
                                          padding: const EdgeInsets.symmetric(horizontal: 8.0),
                                          child: Row(
                                            mainAxisSize: MainAxisSize.min,
                                            children: [
                                              Checkbox(
                                                  shape:
                                                      RoundedRectangleBorder(borderRadius: BorderRadius.circular(30)),
                                                  value: e.workerTypeSelected,
                                                  onChanged: null),
                                              Text("Has Worker Type"),
                                            ],
                                          ),
                                        ),
                                      ),
                                    if (e.workerTypeSelected && e.selectedWorkers.isNotEmpty)
                                      Padding(
                                        padding: const EdgeInsets.only(left: 36, right: 10, top: 8, bottom: 10),
                                        child: Wrap(
                                          spacing: 6,
                                          runSpacing: 6,
                                          children: e.selectedWorkers.map((item) {
                                            return Container(
                                              padding: const EdgeInsets.symmetric(
                                                horizontal: 10,
                                                vertical: 6,
                                              ),
                                              decoration: BoxDecoration(
                                                color: Colors.grey.shade100,
                                                borderRadius: BorderRadius.circular(8),
                                                border: Border.all(
                                                  color: Colors.grey.shade300,
                                                ),
                                              ),
                                              child: Text(
                                                item.name,
                                                style: TextStyle(
                                                  fontSize: 12,
                                                  fontWeight: FontWeight.w500,
                                                  color: Colors.grey.shade800,
                                                ),
                                              ),
                                            );
                                          }).toList(),
                                        ),
                                      )
                                  ],
                                ))
                            .toList(),
                      ),
                    ),
                  ),
          ],
        ),
      ],
    );
  }

  String getAssetImage(Data data) {
    switch (data.formName) {
      case 'Report':
        return "assets/images/report_icon.png";
      case "Home":
        return "assets/images/house.png";
      case "Me":
        return "assets/images/me.png";
      case "Inbox":
        return "assets/images/inbox_icon.png";
      case "VisitMain":
        return "assets/images/visit.png";
      case "MyTeam":
        return "assets/images/total_employee.png";
      case "MyFinances":
        return "assets/images/money.png";
      case "Task":
        return "assets/images/to do.png";
      case "Org":
        return "assets/images/org.png";
      case "AttendanceMain":
        return "assets/images/attendance.png";
      case "Payroll":
        return "assets/images/payroll.png";
      case "PreBoarding":
        return "assets/images/networking.png";
      case "Form16":
        return "assets/images/description.png";
      case "GatePass":
        return "assets/images/visit customize field.png";
      case "Overtime":
        return "assets/images/latein.png";
      case "Master":
        return "assets/images/master_icon.png";
      case "Assets":
        return "assets/images/asset.png";
      case "Offboarding":
        return "assets/images/networking.png";
      case "GovernmentReport":
        return "assets/images/policy.png";
      case "Utility":
        return "assets/images/utility.png";
      case "SkillSets":
        return "assets/images/shifts.png";
      case "HelpDesk":
        return "assets/images/help-desk.png";
      case "CheckList":
        return "assets/images/to do.png";
      case "MoodTracker":
        return "assets/images/mood_track.png";
      case "PMS":
        return "assets/images/pms_icon.png";
      case "IncomeTax":
        return "assets/images/incomeTax_icon.png";
      default:
        return "assets/images/list.png";
    }
  }

  Widget getTable(Data data) {
    return Text(data.formName ?? '',
        textAlign: TextAlign.center,
        maxLines: 1,
        overflow: TextOverflow.ellipsis,
        style: setGreySubTitleStyle(
          context,
        ).copyWith(
          color: Colors.black,
        ));
  }
}
