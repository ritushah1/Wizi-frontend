

import 'dart:convert';

import 'package:dropdown_search/dropdown_search.dart';
import 'package:flutter/material.dart';
import 'package:flutter/scheduler.dart';
import 'package:intl/intl.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'package:hrms/base/common_ui_methods.dart';
import 'package:hrms/base/constants.dart';
import 'package:hrms/custom_widgets/custom_form_field.dart';
import 'package:hrms/models/gatepass_visitor_model.dart';
import '../../../../../models/gatepass_all_user_model.dart' as te;
import '../../../../models/gatepass_company_model.dart';
import '../../../base/app_colors.dart';
import '../../../network/network.dart';
import '../../base/common_methods.dart';
import '../../base/session_expire_alert.dart';
import '../../main.dart';
import '../../responsive_ui/responsive_ui.dart';
import '../misc/custom_button.dart';
import '../user_filters/filter_user_screen.dart';

class GatePassEntryFilter extends StatefulWidget {
  const GatePassEntryFilter({super.key});

  @override
  State<GatePassEntryFilter> createState() => _GatePassEntryFilterState();
}

class _GatePassEntryFilterState extends State<GatePassEntryFilter> {
  bool _loading = false;
  var startDate, endDate;
  var companyId;
  final GlobalKey<FormState> _formKey = GlobalKey<FormState>();
  TextEditingController startDateController = TextEditingController();
  TextEditingController endDateController = TextEditingController();
  List<int?> userIds = [];
  TextEditingController _userController = TextEditingController();

  List<te.Data> dataList = [];
  List<te.CompanyMaster> cmpName = [];

  CompanyData? _selectedCompany;
  final List<CompanyData> companyList = [];

  VisitorData? _selectedVisitor;
  final List<VisitorData> visitorList = [];

  var _selectedStatus;
  var _selectedId;
  List<dynamic> StatusName = [
    "All",
    "Checked in",
    "Completed",
    "New",
  ];

  @override
  void initState() {
    super.initState();
    SchedulerBinding.instance.addPostFrameCallback((_) async {
      setState(() {
        _loading = true;
      });
      await _loadCompanyData();
    });
  }

  _loadCompanyData() async {
      setState(() {
        _loading = true;
      });

      SharedPreferences prefs = await SharedPreferences.getInstance();
      companyId = prefs.getInt("companyId");

      String url = AppColors.baseURL + getCompanyGatePass;

      Map req = {
        "companyMasterID": companyId,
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
          customToast(resp.message!);
        }
      }).catchError((e) {
        setState(() {
          _loading = false;
        });
        customToast(e.toString());
      });
  }

  loadVisitorData(cmpId) async {
    var result = await checkConnectivity();
    if (result) {
      setState(() {
        _loading = true;
      });
      String url = AppColors.baseURL + getSelectVisitor + "$cmpId";

      await Network.getRequest<GatePassVisitorModel>(
        url: url,
        fromJson: (json) => GatePassVisitorModel.fromJson(json),
      ).then((resp) {
        if (resp.status == 200) {
          visitorList.clear();

          resp.data?.forEach((element) {
            visitorList.add(element);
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
        customToast(e.toString());
      });
    } else {
      connectionToast(context);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Form(
      key: _formKey,
      child: Wrap(
        children: [
          Stack(
            alignment: Alignment.center,
            children: [
              Column(
                children: [
                  _company(),
                  _user(),
                  // _visitor(),
                  _status(),
                  _getDateField(startDateController, "Select Start Date *"),
                  _getDateField(endDateController, "Select End Date *"),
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
                            FocusScope.of(context).unfocus();
                            if (_formKey.currentState!.validate()) {
                              Map data = {
                                'startdate': DateFormat('yyyy-MM-dd').format(startDate),
                                'enddate': DateFormat('yyyy-MM-dd').format(endDate),
                                'id': _selectedCompany?.companyMasterID,
                                'userid': userIds,
                                'visitor': _selectedVisitor?.visitorsid,
                                'status': _selectedId,
                              };
                              Navigator.pop(context, data);
                            }
                          },
                          title: "    SUBMIT",
                        ),
                      ),
                    ],
                  ),
                ],
              ),
              Visibility(
                visible: _loading,
                child: loadingProgressbar(),
              ),
            ],
          ),
        ],
      ),
    );
  }

// select company
  Widget _company() => Visibility(
        child: Padding(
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
                _selectedCompany = data;
                _selectedVisitor = null;
                visitorList.clear();
              });
              // await loadVisitorData(_selectedCompany?.companyMasterID);
            },
          ),
        ),
      );

// select user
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
                  builder: (context) => FilterUserScreen(
                    cmpId: _selectedCompany?.companyMasterID.toString(),
                  ),
                ));
            if (data != null) {
              FilterUserData mydata = data as FilterUserData;
              userIds = mydata.selectedIds;
              _userController.text = mydata.selectedUsers.join("\n");
            }
          }
        },
        label: "Select User",
        suffix: Icon(
          Icons.arrow_forward_ios,
          size: MediaQuery.of(context).size.height * 0.025,
        ),
      ),
    );
  }

// select status
  Widget _status() => Visibility(
        child: Padding(
          padding: setTextFormPaddingStyle(context),
          child: DropdownButtonFormField(
            style: setTeamTextStyle(context),
            icon: const Icon(Icons.arrow_drop_down),
            iconSize: MediaQuery.of(context).size.width / 15,
            decoration: InputDecoration(
              labelText: "Select Status *",
              labelStyle: setTitleStyle(context),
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
            isExpanded: true,
            value: _selectedStatus,
            validator: (var args) {
              if (args == null || _selectedStatus == "") {
                return 'This field is required';
              } else {
                return null;
              }
            },
            items: StatusName.map((dynamic val) {
              return DropdownMenuItem<String>(
                value: val,
                child: Text(val),
              );
            }).toList(),
            onChanged: (newValue) {
              setState(() {
                _selectedStatus = newValue.toString();
                if (_selectedStatus == 'All') {
                  _selectedId = "0";
                } else if (_selectedStatus == 'Checked in') {
                  _selectedId = "1";
                } else if (_selectedStatus == 'Completed') {
                  _selectedId = "2";
                } else {
                  _selectedId = "3";
                }
              });
            },
          ),
        ),
      );

// date filed
  _getDateField(TextEditingController controller, String hint) => Padding(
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
                if (hint == "Select Start Date *") {
                  startDate = value;
                } else {
                  endDate = value;
                }
                setState(() {
                  controller.text = DateFormat('dd-MM-yyyy').format(value);
                });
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

//
}
