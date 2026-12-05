import 'dart:convert';
import 'dart:io';
import 'package:dropdown_search/dropdown_search.dart';
import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:hrms/base/app_colors.dart';
import 'package:hrms/base/common_methods.dart';
import 'package:hrms/base/constants.dart';
import 'package:hrms/base/req_constants.dart';
import 'package:hrms/base/session_expire_alert.dart';
import 'package:hrms/custom_widgets/misc/empty_widget.dart';
import 'package:hrms/custom_widgets/custom_form_field.dart';
import 'package:hrms/main.dart';
import 'package:hrms/models/menu/roles/role_load_model.dart';
import 'package:hrms/models/menu/roles/role_permission_model.dart' as re;
import 'package:hrms/network/network.dart';
import 'package:hrms/responsive_ui/responsive_ui.dart';

import '../../../../custom_widgets/branch_filter/select_branch_screen.dart';
import '../../../../models/gatepass_company_model.dart';
import 'models/operation_permission_model.dart' as op;

class EditRolesMasterScreen extends StatefulWidget {
  final int roleId;
  final bool isAddRole;
  final bool isClone;

  EditRolesMasterScreen(
    this.roleId, {
    this.isClone = false,
    this.isAddRole = false,
  });
  @override
  State<EditRolesMasterScreen> createState() => _EditRolesMasterScreenState();
}

class _EditRolesMasterScreenState extends State<EditRolesMasterScreen> {
  bool _loading = false;
  List<Data> dataList = [];
  @override
  void initState() {
    setState(() {
      _loading = true;
    });
    checkConnection();
    super.initState();
  }

  TextEditingController roleNameController = TextEditingController();
  _loadCompany() async {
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

  checkConnection() async {
    var result = await checkConnectivity();
    if (result) {
      await _loadCompany();
      await loadData();
      await loadPermissionOperation();
      if (!widget.isAddRole) {
        await loadSelectedRoles();
      }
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

  Future<void> updatePermission() async {
    try {
      if (mounted) {
        setState(() {
          _loading = true;
        });
      }
      SharedPreferences prefs = await SharedPreferences.getInstance();
      String? userId = prefs.getString("userid");

      String url = '${AppColors.baseURL}roleMaster/v1/postUpdateRoleMaster';
      List roleList = [];
      for (var element in dataList) {
        if (getMenuBool(element)) {
          Map req = {};
          req = {
            "status": element.status,
            // "createBy": element.createBy,
            // "updateBy": element.updateBy,
            // "createdAt": element.createdAt,
            // "updatedAt": element.updatedAt,
            "formMasterID": element.formMasterID,
            "roleMasterID": widget.roleId,
            "operationID": element.operation!.first,
          };

          roleList.add(req);
          element.parentFormMasterID?.forEach((d) {
            if (d.formSelected) {
              d.operation?.forEach((e) {
                if (e.formSelected) {
                  req = {
                    "status": d.status,
                    // "createBy": e.createBy,
                    // "updateBy": e.updateBy,
                    // "createdAt": e.createdAt,
                    // "updatedAt": e.updatedAt,
                    "formMasterID": d.formMasterID,
                    "roleMasterID": widget.roleId,
                    "operationID": e.operationID,
                    "hasWorkerTypes": d.workerTypeSelected,
                    "workerTypes": d.selectedWorkers
                        .map(
                          (e) => e.value,
                        )
                        .toList(),
                  };
                  // if (e.rolePermissionID != null) {
                  //   req['rolePermissionID'] = e.rolePermissionID;
                  // }
                  if (d.parentFormMasterID != null) {
                    req['parent'] = d.parentFormMasterID;
                  }
                  roleList.add(req);
                }
              });
            }
          });
        }
      }
      Map req = {
        "roleMasterID": widget.roleId,
        "formarray": roleList,
        'companyMasterID': _selectedCompany?.companyMasterID,
        'roleName': roleNameController.text.trim(),
        'updateBy': userId,
        'roleType': selectedRole == 'Branch Wise' ? "branchWise" : "companyWise",
        'companyAccessType': selectedRole == 'Company Wise'
            ? selectedAccessType == 'Own + Child Company'
                ? 'ownPlusChildCompany'
                : 'ownCompany'
            : null,
        'branchMasterIDs': selectedRole == 'Company Wise'
            ? []
            : branchIds.isNotEmpty
                ? branchIds
                : []
      };
      await Network().postBaseApiCall(url, jsonEncode(req)).then((resp) async {
        if (resp.status == 200) {
          if (mounted) {
            setState(() {
              _loading = false;
            });
          }
          Navigator.pop(context, true);
          customToast(resp.message.toString());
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

  Future<void> clonePermission() async {
    try {
      if (mounted) {
        setState(() {
          _loading = true;
        });
      }
      SharedPreferences prefs = await SharedPreferences.getInstance();
      String? userId = prefs.getString("userid");

      String url = '${AppColors.baseURL}roleMaster/v1/postAddRoleMaster';
      List roleList = [];
      for (var element in dataList) {
        if (getMenuBool(element)) {
          Map req = {};
          req = {
            "status": element.status,
            // "createBy": element.createBy,
            // "updateBy": element.updateBy,
            // "createdAt": element.createdAt,
            // "updatedAt": element.updatedAt,
            "formMasterID": element.formMasterID,
            // "roleMasterID": widget.roleId,
            "operationID": element.operation!.first,
          };
          element.parentFormMasterID?.forEach((d) {
            if (d.formSelected) {
              d.operation?.forEach((e) {
                if (e.formSelected) {
                  req = {
                    "status": d.status,
                    // "createBy": e.createBy,
                    // "updateBy": e.updateBy,
                    // "createdAt": e.createdAt,
                    // "updatedAt": e.updatedAt,
                    "formMasterID": d.formMasterID,
                    // "roleMasterID": widget.roleId,
                    "operationID": e.operationID,
                    "hasWorkerTypes": d.workerTypeSelected,
                    "workerTypes": d.selectedWorkers
                        .map(
                          (e) => e.value,
                        )
                        .toList(),
                  };
                  // if (e.rolePermissionID != null) {
                  //   req['rolePermissionID'] = e.rolePermissionID;
                  // }
                  if (d.parentFormMasterID != null) {
                    req['parent'] = d.parentFormMasterID;
                  }
                  roleList.add(req);
                }
              });
            }
          });
        }
      }
      Map req = {
        "formarray": roleList,
        'companyMasterID': _selectedCompany?.companyMasterID,
        'roleName': roleNameController.text.trim(),
        'createBy': userId,
        'roleType': selectedRole == 'Branch Wise' ? "branchWise" : "companyWise",
        'companyAccessType': selectedRole == 'Company Wise'
            ? selectedAccessType == 'Own + Child Company'
                ? 'ownPlusChildCompany'
                : 'ownCompany'
            : null,
        'branchMasterIDs': selectedRole == 'Company Wise'
            ? []
            : branchIds.isNotEmpty
                ? branchIds
                : []
      };
      await Network().postBaseApiCall(url, jsonEncode(req)).then((resp) async {
        if (resp.status == 200) {
          if (mounted) {
            setState(() {
              _loading = false;
            });
          }
          Navigator.pop(context, true);
          customToast(resp.message.toString());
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

  _BranchList(comId, List<int?> ids) async {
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
                branchIds.add(element.branchMasterID);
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
        for (var element in companyList) {
          if (element.companyMasterID.toString() == resp.roleMaster!.companyMasterID.toString()) {
            _selectedCompany = element;
          }
        }
        if (!widget.isClone) {
          roleNameController.text = resp.roleMaster?.roleName ?? '';
          selectedRole = resp.roleMaster!.roleType == 'branchWise' ? 'Branch Wise' : 'Company Wise';
          if (selectedRole == 'Company Wise') {
            if (resp.roleMaster!.companyAccessType == 'ownCompany') {
              selectedAccessType = 'Own Company';
            } else {
              selectedAccessType = 'Own + Child Company';
            }
          } else {
            await _BranchList(_selectedCompany?.companyMasterID, resp.allBranch ?? []);
          }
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
                data.workerTypes?.forEach(
                  (element) {
                    listWorkerTypes.forEach(
                      (worker) {
                        if (element == worker.value) {
                          e.selectedWorkers.add(worker);
                        }
                      },
                    );
                  },
                );
                e.operation?.forEach((p) {
                  if (p.operationID.toString() == data.operationID.toString()) {
                    p.formSelected = true;
                    // p.rolePermissionID = data.rolePermissionID;
                    // p.parent = data.parent;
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

  List<op.Data> operationPermission = [];

  Future<void> loadPermissionOperation() async {
    try {
      if (mounted) {
        setState(() {
          _loading = true;
        });
      }

      String url = '${AppColors.baseURL}operation/v1/getalldata';

      await Network.postRequest<op.OperationPermissionModel>(
        url: url,
        body: jsonEncode({}),
        fromJson: (json) => op.OperationPermissionModel.fromJson(json),
      ).then((resp) async {
        resp.data?.forEach((data) async {
          operationPermission.add(data);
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

  final GlobalKey<FormState> _formKey = GlobalKey<FormState>();

  @override
  Widget build(BuildContext context) {
    double height = MediaQuery.of(context).size.height;
    double width = MediaQuery.of(context).size.width;
    return Scaffold(
      appBar: AppBar(
        title: Text(
          widget.isAddRole
              ? 'Add Role'
              : widget.isClone
                  ? 'Clone Role'
                  : "Edit Role",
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
          Visibility(
            visible: !_loading,
            child: setActionIconStyle(
              context,
              icon: Icons.done,
              isLoading: _loading,
              onTap: () async {
                FocusScope.of(context).unfocus();
                if (_formKey.currentState!.validate()) {
                  if (widget.isClone || widget.isAddRole) {
                    await clonePermission();
                  } else {
                    await updatePermission();
                  }
                } else {
                  customToast('Please fill in all the required fields');
                }
              },
            ),
          ),
        ],
      ),
      body: _loading
          ? const Center(
              child: CircularProgressIndicator(),
            )
          : dataList.isEmpty && !_loading
              ? const EmptyWidget(msg: "data not found")
              : Form(
                  key: _formKey,
                  child: ListView.builder(
                    itemCount: dataList.length + 1,
                    itemBuilder: (context, index) {
                      if (index == 0) {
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
                      return getTile(dataList[index - 1]);
                    },
                  ),
                ),
    );
  }

  TextEditingController branchNameController = TextEditingController();
  List<int?> branchIds = [];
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
              onTap: () async {
                if (_selectedCompany == null) {
                  customToast("Please Select Your Company !");
                } else if (_selectedCompany != null) {
                  var data = await Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => Branches(
                          cmpid: _selectedCompany?.companyMasterID.toString(),
                        ),
                      ));
                  if (data != null) {
                    Branchs mydata = data as Branchs;
                    branchIds = mydata.selectedIds;
                    branchNameController.text = mydata.selectedBranch.join("\n");
                  }
                }
              },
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

  CompanyData? _selectedCompany;
  List<CompanyData> companyList = [];

  Widget _company() => Padding(
        padding: const EdgeInsets.all(5),
        child: DropdownSearch<CompanyData>(
          validator: (CompanyData? value) {
            if (value == "" || value == null) {
              return 'This field is required';
            } else {
              return null;
            }
          },
          selectedItem: _selectedCompany,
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
          onChanged: (CompanyData? data) async {
            setState(() {
              _selectedCompany = data;
            });
          },
        ),
      );
  List<String> roleList = ['Company Wise', 'Branch Wise'];
  var selectedRole;
  Widget _selectRole() => Padding(
        padding: const EdgeInsets.all(5),
        child: DropdownSearch<String>(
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
          onChanged: (String? data) async {
            setState(() {
              selectedRole = data;
              selectedAccessType = null;
            });
          },
        ),
      );
  List<String> AccessType = ['Own Company', 'Own + Child Company'];
  var selectedAccessType;
  Widget _selectAccessType() => Padding(
        padding: const EdgeInsets.all(5),
        child: DropdownSearch<String>(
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
          onChanged: (String? data) async {
            setState(() {
              selectedAccessType = data;
            });
          },
        ),
      );

  bool getMenuBool(Data data) {
    if (data.parentFormMasterID!.isEmpty && data.formSelected) {
      return true;
    }
    bool MenuPermission = false;
    data.parentFormMasterID?.forEach((element) {
      if (element.formSelected == true) {
        MenuPermission = true;
      }
    });
    return MenuPermission;
  }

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
      leading: Checkbox(
        value: getMenuSelectedBool(data),
        // onChanged: null,
        onChanged: (value) {
          setState(() {
            if (data.parentFormMasterID!.isEmpty) {
              data.formSelected = value!;
              return;
            }
            data.parentFormMasterID?.forEach((element) {
              element.formSelected = value!;
              element.operation?.forEach((e) {
                e.formSelected = value;
              });
              if (value == false) {
                element.selectedWorkers.clear();
                element.workerTypeSelected = false;
              }
            });
          });
        },
      ),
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
          Flexible(
            child: Text(
              "${data.formName}",
              style: setBigTitleStyle(context),
            ),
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
                                          Padding(
                                            padding: const EdgeInsets.only(left: 28.0),
                                            child: Checkbox(
                                              visualDensity: VisualDensity.compact,
                                              value: e.formSelected,
                                              // onChanged: null,
                                              onChanged: (value) {
                                                setState(() {
                                                  e.formSelected = value!;
                                                  e.operation?.forEach((element) {
                                                    element.formSelected = value;
                                                  });
                                                  if (value == false) {
                                                    e.selectedWorkers.clear();
                                                    e.workerTypeSelected = false;
                                                  }
                                                });
                                              },
                                            ),
                                          ),
                                          Flexible(
                                              child: Padding(
                                            padding: const EdgeInsets.only(right: 8.0),
                                            child: Text("${e.formName}"),
                                          )),
                                        ],
                                      ),
                                    ),
                                    Padding(
                                      padding: const EdgeInsets.only(left: 36),
                                      child: Wrap(
                                        children: e.operation!
                                            .map((d) => Padding(
                                                  padding: const EdgeInsets.symmetric(horizontal: 8.0),
                                                  child: Row(
                                                    mainAxisSize: MainAxisSize.min,
                                                    children: [
                                                      Checkbox(
                                                        shape: RoundedRectangleBorder(
                                                            borderRadius: BorderRadius.circular(30)),
                                                        value: d.formSelected,
                                                        onChanged: (value) {
                                                          List bools = [];
                                                          setState(() {
                                                            d.formSelected = value!;
                                                            e.operation?.forEach((r) {
                                                              bools.add(r.formSelected);
                                                              if (bools.contains(true)) {
                                                                e.formSelected = true;
                                                              } else {
                                                                e.formSelected = false;
                                                              }
                                                            });
                                                            if (!isWorkerTypeEnabled(e)) {
                                                              e.selectedWorkers.clear();
                                                              e.workerTypeSelected = false;
                                                            }
                                                          });
                                                        },
                                                      ),
                                                      Text(d.operationName ?? ''),
                                                    ],
                                                  ),
                                                ))
                                            .toList(),
                                      ),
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
                                                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(30)),
                                                value: e.workerTypeSelected,
                                                onChanged: isWorkerTypeEnabled(e)
                                                    ? (value) {
                                                        setState(() {
                                                          e.workerTypeSelected = value!;
                                                          if (value == false) {
                                                            e.selectedWorkers.clear();
                                                          }
                                                        });
                                                      }
                                                    : null,
                                              ),
                                              Text(
                                                "Has Worker Type",
                                                style: isWorkerTypeEnabled(e) ? null : setGreyTitleStyle(context),
                                              ),
                                            ],
                                          ),
                                        ),
                                      ),
                                    if (e.workerTypeSelected)
                                      Padding(
                                        padding: const EdgeInsets.only(left: 36, right: 10, top: 8, bottom: 10),
                                        child: _workerTypeWidget(e),
                                      ),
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

  Widget _workerTypeWidget(ParentFormMasterID e) => GestureDetector(
        onTap: () {
          _showWorkerTypeBottomSheet(e);
        },
        child: Container(
          padding: const EdgeInsets.symmetric(
            horizontal: 12,
            vertical: 12,
          ),
          decoration: BoxDecoration(
            color: Colors.white,
            border: Border.all(
              color: Colors.grey.shade400,
            ),
            borderRadius: BorderRadius.circular(12),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    "Select Worker Types *",
                    style: setTitleStyle(context).copyWith(
                      fontSize: 13,
                      color: Colors.grey.shade700,
                    ),
                  ),
                  Icon(
                    Icons.arrow_drop_down,
                    size: MediaQuery.of(context).size.width / 15,
                    color: Colors.grey.shade700,
                  ),
                ],
              ),
              if (e.selectedWorkers.isNotEmpty) const SizedBox(height: 8),
              if (e.selectedWorkers.isNotEmpty)
                Wrap(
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
            ],
          ),
        ),
      );

  void _showWorkerTypeBottomSheet(ParentFormMasterID e) {
    // Create a temporary list to track selections
    List<WorkerType> tempSelectedWorkers = List.from(e.selectedWorkers);

    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      builder: (BuildContext context) {
        return StatefulBuilder(
          builder: (BuildContext context, StateSetter setModalState) {
            return Container(
              height: MediaQuery.of(context).size.height * 0.7,
              padding: const EdgeInsets.all(16),
              child: Column(
                children: [
                  // Handle bar
                  Container(
                    width: 40,
                    height: 4,
                    margin: const EdgeInsets.only(bottom: 16),
                    decoration: BoxDecoration(
                      color: Colors.grey.shade300,
                      borderRadius: BorderRadius.circular(2),
                    ),
                  ),
                  // Title
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        "Select Worker Types",
                        style: setBigTitleStyle(context),
                      ),
                      IconButton(
                        icon: const Icon(Icons.close),
                        onPressed: () => Navigator.pop(context),
                      ),
                    ],
                  ),
                  const Divider(),
                  // Selected count and Select All button
                  Row(
                    children: [
                      Expanded(
                        child: tempSelectedWorkers.isNotEmpty
                            ? Container(
                                padding: const EdgeInsets.symmetric(vertical: 8, horizontal: 12),
                                decoration: BoxDecoration(
                                  color: AppColors.primaryColor.withOpacity(0.1),
                                  borderRadius: BorderRadius.circular(8),
                                ),
                                child: Text(
                                  "${tempSelectedWorkers.length} selected",
                                  style: TextStyle(
                                    fontSize: 13,
                                    color: AppColors.primaryColor,
                                    fontWeight: FontWeight.w500,
                                  ),
                                ),
                              )
                            : const SizedBox(),
                      ),
                      const SizedBox(width: 8),
                      OutlinedButton.icon(
                        onPressed: () {
                          setModalState(() {
                            if (tempSelectedWorkers.length == listWorkerTypes.length) {
                              // Deselect all if all are selected
                              tempSelectedWorkers.clear();
                            } else {
                              // Select all
                              tempSelectedWorkers = List.from(listWorkerTypes);
                            }
                          });
                        },
                        icon: Icon(
                          tempSelectedWorkers.length == listWorkerTypes.length ? Icons.deselect : Icons.select_all,
                          size: 18,
                        ),
                        label: Text(
                          tempSelectedWorkers.length == listWorkerTypes.length ? "Deselect All" : "Select All",
                          style: const TextStyle(fontSize: 12),
                        ),
                        style: OutlinedButton.styleFrom(
                          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
                          visualDensity: VisualDensity.compact,
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(8),
                          ),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 8),
                  // List of worker types with visible scrollbar
                  Expanded(
                    child: Scrollbar(
                      thumbVisibility: true,
                      thickness: 6,
                      radius: const Radius.circular(10),
                      child: ListView.builder(
                        itemCount: listWorkerTypes.length,
                        itemBuilder: (context, index) {
                          final workerType = listWorkerTypes[index];
                          final isSelected = tempSelectedWorkers.any((w) => w.name == workerType.name);

                          return CheckboxListTile(
                            dense: true,
                            visualDensity: VisualDensity.compact,
                            title: Text(
                              workerType.name,
                              style: const TextStyle(fontSize: 14),
                            ),
                            value: isSelected,
                            activeColor: AppColors.primaryColor,
                            onChanged: (bool? value) {
                              setModalState(() {
                                if (value == true) {
                                  tempSelectedWorkers.add(workerType);
                                } else {
                                  tempSelectedWorkers.removeWhere((w) => w.name == workerType.name);
                                }
                              });
                            },
                          );
                        },
                      ),
                    ),
                  ),
                  const Divider(),
                  // Action buttons
                  Row(
                    children: [
                      Expanded(
                        child: OutlinedButton(
                          onPressed: () {
                            setModalState(() {
                              tempSelectedWorkers.clear();
                            });
                          },
                          style: OutlinedButton.styleFrom(
                            padding: const EdgeInsets.symmetric(vertical: 12),
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(8),
                            ),
                          ),
                          child: const Text("Clear All"),
                        ),
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        flex: 2,
                        child: ElevatedButton(
                          onPressed: () {
                            setState(() {
                              e.selectedWorkers = tempSelectedWorkers;
                            });
                            Navigator.pop(context);
                          },
                          style: ElevatedButton.styleFrom(
                            backgroundColor: AppColors.primaryColor,
                            padding: const EdgeInsets.symmetric(vertical: 12),
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(8),
                            ),
                          ),
                          child: Text(
                            "Apply (${tempSelectedWorkers.length})",
                            style: const TextStyle(color: Colors.white),
                          ),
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
    );
  }

  bool isWorkerTypeEnabled(ParentFormMasterID e) {
    bool anySelected = true;
    e.operation?.forEach((element) {
      if (element.formSelected == false) {
        anySelected = false;
      }
    });
    return anySelected;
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
      case "EmployeeGatepass":
        return "assets/images/employee_pass_icon.png";
      default:
        return "assets/images/list.png";
    }
  }
}
