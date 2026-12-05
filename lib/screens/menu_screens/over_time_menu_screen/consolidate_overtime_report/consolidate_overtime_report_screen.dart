import 'dart:convert';
import 'dart:io';
import 'package:dropdown_search/dropdown_search.dart';
import 'package:flutter/material.dart';
import 'package:flutter/scheduler.dart';
import 'package:intl/intl.dart';
import 'package:open_file/open_file.dart';
import 'package:path_provider/path_provider.dart';
import 'package:share_plus/share_plus.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:hrms/base/app_colors.dart';
import 'package:hrms/base/common_methods.dart';
import 'package:hrms/base/constants.dart';
import 'package:hrms/base/req_constants.dart';
import 'package:hrms/base/session_expire_alert.dart';
import 'package:hrms/custom_widgets/custom_form_field.dart';
import 'package:hrms/main.dart';
import 'package:hrms/models/company_branch_list_model.dart';
import 'package:hrms/models/gatepass_company_model.dart';
import 'package:hrms/network/network.dart';
import 'package:hrms/responsive_ui/responsive_ui.dart';

import '../../../../custom_widgets/user_filters/userList_month_wise_screen.dart';

class ConsolidateOvertimeReport extends StatefulWidget {
  const ConsolidateOvertimeReport({super.key});

  @override
  State<ConsolidateOvertimeReport> createState() => _ConsolidateOvertimeReportState();
}

class _ConsolidateOvertimeReportState extends State<ConsolidateOvertimeReport> {
  final GlobalKey<FormState> _formKey = GlobalKey<FormState>();
  AutovalidateMode _autovalidateMode = AutovalidateMode.disabled;
  bool _loading = false;
  CompanyBranchListModel? _selectedBranch;
  List<CompanyBranchListModel> branchs = [];
  final List<CompanyData> companyList = [];
  CompanyData? _selectedCompany;
  TextEditingController _userController = TextEditingController();
  TextEditingController yearMonth = new TextEditingController();
  List<int?> userIds = [];
  DateTime? selected;

  @override
  void initState() {
    super.initState();
    SchedulerBinding.instance.addPostFrameCallback((_) async {
      setState(() {
        _loading = true;
      });
      var result = await checkConnectivity();
      if (result) {
        await _loadData();
      } else {
        Navigator.pop(context);
        connectionToast(context);
      }
    });
  }

  _loadData() async {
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
        debugPrint(e.toString());
        if (mounted)
          setState(() {
            _loading = false;
          });
        if (mounted) customToast(e.toString());
      });
    } else {
      connectionToast(context);
    }
  }

  _loadBranchList(_selectedCompany) async {
    var result = await checkConnectivity();
    if (result) {
      setState(() {
        _loading = true;
      });
      String url = "${AppColors.baseURL}$branchDropdownUrl${_selectedCompany}";

      await Network().BranchList(url).then((resp) {
        if (resp.isNotEmpty) {
          for (var element in resp) {
            branchs.add(element);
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

  Future<void> downloadAndSaveExcel(bool isDownload) async {
    setState(() {
      _loading = true;
    });

    var result = await checkConnectivity();
    if (result) {
      String startDate =
          DateFormat("yyyy-MM-dd").format(DateFormat("dd-MM-yyyy").parse(startDateController.text));
      String endDate =
          DateFormat("yyyy-MM-dd").format(DateFormat("dd-MM-yyyy").parse(endDateController.text));

      String url = AppColors.baseURL + 'overTime/v1/consolidateReport';
      Map req = {
        "companyMasterID": _selectedCompany?.companyMasterID,
        "startDate": "$startDate",
        "endDate": "${endDate}",
        "branchMasterID":
            _selectedBranch == null || _selectedBranch == "" ? "" : _selectedBranch?.branchMasterID,
        "userMasterID": userIds.isEmpty ? [] : userIds.join("&userMasterID[]="),
        "Export": "true"
      };

      await Network().downloadGatePassSheet(url, jsonEncode(req)).then((resp) async {
        String timestamp = DateTime.now().millisecondsSinceEpoch.toString();
        final directory = await getTemporaryDirectory();
        final filePath = "${directory.path}/ConsolidateOvertimeReport_$timestamp.xlsx";
        final file = File(filePath);
        try {
          await file.writeAsBytes(resp.bodyBytes!);
          if (isDownload) {
            OpenFile.open(file.path);
          } else {
            Share.shareXFiles([XFile(filePath)], text: 'Consolidate Overtime Report');
          }
        } catch (e) {

          ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(
              content: const Text('Error saving or opening file'),
              duration: Duration(seconds: 1),
            ),
          );
        }
        setState(() {
          _loading = false;
        });
      }).catchError((e) {
        if (mounted) {
          setState(() {
            _loading = false;
          });
          customToast("Error : ${e.toString()}");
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
          "Consolidate Overtime Report",
          style: setAppBarStyle(context),
        ),
        centerTitle: true,
        leadingWidth: MediaQuery.of(context).size.width * 0.10,
        toolbarHeight: responsiveUi().adjustHeight(height) * 0.05,
        iconTheme: setIconThemeStyle(context),
      ),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.all(15),
            child: Material(
              elevation: 5,
              borderRadius: BorderRadius.circular(10),
              child: Container(
                padding: const EdgeInsets.all(10),
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(10),
                ),
                child: Form(
                  autovalidateMode: _autovalidateMode,
                  key: _formKey,
                  child: Stack(
                    alignment: Alignment.center,
                    children: [
                      Column(
                        children: [
                          Padding(
                            padding: const EdgeInsets.only(bottom: 10),
                            child: _getDateField(startDateController, "Start Date *"),
                          ),
                          Padding(
                            padding: const EdgeInsets.only(bottom: 10),
                            child: _getDateField(endDateController, "To Date *"),
                          ),
                          Padding(
                            padding: const EdgeInsets.only(bottom: 10),
                            child: _company(),
                          ),
                          Padding(
                            padding: const EdgeInsets.only(bottom: 10),
                            child: _branch(),
                          ),
                          Padding(
                            padding: const EdgeInsets.only(bottom: 10),
                            child: _user(),
                          ),
                          GestureDetector(
                            onTap: () {
                              FocusScope.of(context).unfocus();
                              if (_formKey.currentState!.validate()) {
                                showDialog(
                                    // barrierDismissible: false,
                                    context: context,
                                    builder: (context) {
                                      return StatefulBuilder(
                                        builder: (context, dialogState) => AlertDialog(
                                          shape: RoundedRectangleBorder(
                                              borderRadius: BorderRadius.circular(20)),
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
                                                      "Download and save report",
                                                      style: setTitleStyle(context),
                                                    ),
                                                    SizedBox(height: height * 0.02),
                                                    Padding(
                                                      padding: const EdgeInsets.all(8.0),
                                                      child: Row(
                                                        mainAxisAlignment:
                                                            MainAxisAlignment.spaceBetween,
                                                        children: [
                                                          ElevatedButton.icon(
                                                            onPressed: () async {
                                                              FocusScope.of(context).unfocus();
                                                              if (_formKey.currentState!
                                                                  .validate()) {
                                                                dialogState(() {});
                                                                setState(() {
                                                                  _loading = true;
                                                                });
                                                                downloadAndSaveExcel(true);
                                                
                                                                Navigator.pop(context);
                                                              } else {
                                                                setState(() {
                                                                  _autovalidateMode =
                                                                      AutovalidateMode.always;
                                                                });
                                                              }
                                                            },
                                                            icon: const Icon(Icons.download),
                                                            label: const Text("Download"),
                                                          ),
                                                          ElevatedButton.icon(
                                                            onPressed: () async {
                                                              FocusScope.of(context).unfocus();
                                                              if (_formKey.currentState!
                                                                  .validate()) {
                                                                dialogState(() {});
                                                                setState(() {
                                                                  _loading = true;
                                                                });
                                                                downloadAndSaveExcel(false);
                                                                Navigator.pop(context);
                                                              } else {
                                                                setState(() {
                                                                  _autovalidateMode =
                                                                      AutovalidateMode.always;
                                                                });
                                                              }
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
                                    });
                              } else {
                                setState(() {
                                  _autovalidateMode = AutovalidateMode.always;
                                });
                              }
                            },
                            child: Padding(
                              padding: const EdgeInsets.only(bottom: 10, top: 10),
                              child: Material(
                                elevation: 4,
                                color: AppColors.primaryBtnColor,
                                borderRadius: BorderRadius.circular(10),
                                child: Container(
                                  decoration: BoxDecoration(
                                    borderRadius: BorderRadius.circular(10),
                                  ),
                                  child: Row(
                                    mainAxisAlignment: MainAxisAlignment.center,
                                    children: [
                                      Padding(
                                        padding: const EdgeInsets.all(13),
                                        child: Text(
                                          "Submit",
                                          style: setBigTitleStyle(context)
                                              .copyWith(color: Colors.white),
                                        ),
                                      )
                                    ],
                                  ),
                                ),
                              ),
                            ),
                          ),
                        ],
                      ),
                      Visibility(
                        visible: _loading,
                        child: const Center(
                          child: CircularProgressIndicator(),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _user() {
    return Padding(
      padding: setTextFormPaddingStyle(context),
      child: KFormField(
        controller: _userController,
        readOnly: true,
        maxLines: 4,
        onTap: () async {
          if (_selectedCompany == null) {
            customToast("Please Select Your Company !");
          } else if (_selectedCompany != null) {
            var data = await Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => DateWiseUserFilterScreen(
                    cmpid: _selectedCompany!.companyMasterID.toString(),
                    startDate: startDateController.text,
                    endDate: endDateController.text,
                    branchId:
                        _selectedBranch == null ? '' : _selectedBranch?.branchMasterID.toString(),
                    isMultiple: true,
                  ),
                ));
            if (data != null) {
              FilterDateWiseUser mydata = data as FilterDateWiseUser;
              userIds = mydata.selectedIds;
              _userController.text = mydata.selectedUsers.join("\n");
            }
          }
        },
        label: "Select User",
        // validator: (args) {
        //   if (args.toString().isEmpty) {
        //     return 'This field is required';
        //   } else {
        //     return null;
        //   }
        // },
        suffix: Icon(
          Icons.arrow_forward_ios,
          size: MediaQuery.of(context).size.height * 0.025,
        ),
      ),
    );
  }

  Widget _company() => Padding(
        padding: setTextFormPaddingStyle(context),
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
              _selectedCompany = data!;
              branchs.clear();
              _selectedBranch = null;
              _userController.clear();
              userIds.clear();
            });
            setState(() {
              _loading = true;
            });
            await _loadBranchList(_selectedCompany?.companyMasterID);
          },
        ),
      );

  Widget _branch() => Padding(
        padding: setTextFormPaddingStyle(context),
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
              _selectedBranch = data;
              userIds.clear();
              _userController.clear();
            });
          },
        ),
      );

  TextEditingController startDateController = TextEditingController();
  TextEditingController endDateController = TextEditingController();
  Widget _getDateField(TextEditingController controller, String hint) => Padding(
        padding: setTextFormPaddingStyle(context),
        child: KFormField(
          controller: controller,
          readOnly: true,
          onTap: () async {
            FocusScope.of(context).requestFocus(FocusNode());
            showDatePicker(
              context: context,
              initialDate: DateTime.now(),
              firstDate: DateTime(2000),
              lastDate: DateTime(2050),
            ).then((value) {
              if (value != null) {
                setState(() {
                  controller.text = DateFormat('dd-MM-yyyy').format(value);
                });

                if (startDateController.text.trim().isNotEmpty &&
                    endDateController.text.trim().isNotEmpty) {
                  DateTime startDate = DateFormat('dd-MM-yyyy').parse(startDateController.text);
                  DateTime endDate = DateFormat('dd-MM-yyyy').parse(endDateController.text);
                  if (endDate.isBefore(startDate)) {
                    // Display an error message or handle the invalid selection.
                    customToast("End date cannot be before the start date");
                    print("End date cannot be before the start date");
                    setState(() {
                      controller.text = "";
                    });
                    return;
                  }
                }
              }
            });
          },
          hint: hint,
          suffix: Icon(
            Icons.date_range,
            size: MediaQuery.of(context).size.height * 0.025,
          ),
          validator: (args) {
            if (args.toString().isEmpty) {
              return "This field is required";
            } else {
              return null;
            }
          },
        ),
      );
}
