import 'dart:convert';
import 'package:dropdown_search/dropdown_search.dart';
import 'package:flutter/material.dart';
import 'package:flutter/scheduler.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:hrms/base/common_ui_methods.dart';
import 'package:hrms/base/constants.dart';
import 'package:hrms/custom_widgets/TicketWidget/ticket_category.dart';
import 'package:hrms/custom_widgets/TicketWidget/ticket_sub_category.dart';
import 'package:hrms/custom_widgets/custom_form_field.dart';
import '../../../base/app_colors.dart';
import '../../../../models/gatepass_company_model.dart';
import '../../../network/network.dart';
import '../../base/common_methods.dart';
import '../../base/session_expire_alert.dart';
import '../../main.dart';
import '../../responsive_ui/responsive_ui.dart';
import '../misc/custom_button.dart';

class TicketFilter extends StatefulWidget {
  const TicketFilter({super.key});

  @override
  State<TicketFilter> createState() => _TicketFilterState();
}

class _TicketFilterState extends State<TicketFilter> {
  bool _loading = false;
  var startDate, endDate;
  final GlobalKey<FormState> _formKey = GlobalKey<FormState>();
  int? ticketCategoryID;
  int? ticketSubCategoryID;
  TextEditingController _ticketCategoryController = TextEditingController();
  TextEditingController _ticketSubController = TextEditingController();
  CompanyData? _selectedCompany;
  final List<CompanyData> companyList = [];
  var _selectedStatus;
  var _selectedPriorityStatus;

  List<dynamic> statusName = [
    "CREATED",
    "IN PROGRESS",
    "ON HOLD",
    "REOPEN",
    "CLOSED",
    "CLOSED BY ASSIGNEE",
  ];
  List<dynamic> priority = [
    "HIGH",
    "MEDIUM",
    "LOW",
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
    var result = await checkConnectivity();
    if (result) {
      setState(() {
        _loading = true;
      });

      SharedPreferences prefs = await SharedPreferences.getInstance();
      int? companyId = prefs.getInt("companyId");

      String url = AppColors.baseURL + getCompanyGatePass;

      Map req = {
        "companyMasterID": companyId,
      };

      await Network().getCompanyList(url, jsonEncode(req)).then((resp) {
        if (resp.status == 200) {
          companyList.clear();

          resp.data?.forEach((element) {
            if (companyId.toString() == element.companyMasterID.toString()) {
              _selectedCompany = element;
            }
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
          customToast(resp.message.toString());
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
                  _ticketCategory(),
                  _ticketSubCategory(),
                  _priorityStatus(),
                  _status(),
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
                                'id': _selectedCompany?.companyMasterID,
                                'ticketID': ticketCategoryID,
                                'ticketSubID': ticketSubCategoryID,
                                'priority': _selectedPriorityStatus,
                                'status': _selectedStatus,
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
                ticketCategoryID = null;
                ticketSubCategoryID = null;
                _ticketCategoryController.clear();
                _ticketSubController.clear();
              });
            },
          ),
        ),
      );

// select ticket cat
  Widget _ticketCategory() {
    return Padding(
      padding: setTextFormPaddingStyle(context),
      child: KFormField(
        controller: _ticketCategoryController,
        readOnly: true,
        maxLines: 4,
        // validator: (var args) {
        //   if (args == null ||
        //       ticketCategoryID == null ||
        //       _ticketCategoryController.text.trim() == "") {
        //     return 'This field is required';
        //   } else {
        //     return null;
        //   }
        // },
        onTap: () async {
          if (_selectedCompany == null) {
            customToast("Please Select Your Company !");
          } else if (_selectedCompany != null) {
            var data = await Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => FilterTicketCategoryScreen(
                    cmpid: _selectedCompany?.companyMasterID.toString(),
                  ),
                ));
            if (data != null) {
              FilterData mydata = data as FilterData;
              ticketCategoryID = mydata.selectedIds;
              _ticketCategoryController.text = mydata.ticketName;
            }
          }
        },
        label: "Select Ticket Category",
        suffix: Icon(
          Icons.arrow_forward_ios,
          size: MediaQuery.of(context).size.height * 0.025,
        ),
      ),
    );
  }

  Widget _ticketSubCategory() {
    return Padding(
      padding: setTextFormPaddingStyle(context),
      child: KFormField(
        controller: _ticketSubController,
        readOnly: true,
        maxLines: 4,
        onTap: () async {
          if (ticketCategoryID == null) {
            customToast("Please Ticket Category !");
          } else {
            var data = await Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => FilterTicketSubCategoryScreen(
                    ticketID: ticketCategoryID.toString(),
                  ),
                ));
            if (data != null) {
              FilterSubData mydata = data as FilterSubData;
              ticketSubCategoryID = mydata.selectedIds;
              _ticketSubController.text = mydata.ticketName;
            }
          }
        },
        label: "Select Ticket Sub Category",
        suffix: Icon(
          Icons.arrow_forward_ios,
          size: MediaQuery.of(context).size.height * 0.025,
        ),
      ),
    );
  }

// select status
  Widget _status() => Padding(
        padding: setTextFormPaddingStyle(context),
        child: DropdownButtonFormField(
          style: setTeamTextStyle(context),
          icon: const Icon(Icons.arrow_drop_down),
          iconSize: MediaQuery.of(context).size.width / 15,
          decoration: InputDecoration(
            labelText: "Select Status",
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
          // validator: (var args) {
          //   if (args == null || _selectedStatus == "") {
          //     return 'This field is required';
          //   } else {
          //     return null;
          //   }
          // },
          value: _selectedStatus,
          items: statusName.map((dynamic val) {
            return DropdownMenuItem<String>(
              value: val,
              child: Text(val),
            );
          }).toList(),
          onChanged: (newValue) {
            setState(() {
              _selectedStatus = newValue.toString();
            });
          },
        ),
      );
  Widget _priorityStatus() => Padding(
        padding: setTextFormPaddingStyle(context),
        child: DropdownButtonFormField(
          style: setTeamTextStyle(context),
          icon: const Icon(Icons.arrow_drop_down),
          iconSize: MediaQuery.of(context).size.width / 15,
          decoration: InputDecoration(
            labelText: "Select Priority",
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
          value: _selectedPriorityStatus,
          items: priority.map((dynamic val) {
            return DropdownMenuItem<String>(
              value: val,
              child: Text(val),
            );
          }).toList(),
          onChanged: (newValue) {
            setState(() {
              _selectedPriorityStatus = newValue.toString();
            });
          },
        ),
      );
}
