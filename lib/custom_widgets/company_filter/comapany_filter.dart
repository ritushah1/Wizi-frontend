import 'dart:convert';
import 'package:dropdown_search/dropdown_search.dart';
import 'package:flutter/material.dart';
import 'package:flutter/scheduler.dart';
import 'package:hrms/base/app_colors.dart';
import 'package:hrms/base/common_methods.dart';
import 'package:hrms/custom_widgets/misc/custom_button.dart';
import 'package:hrms/main.dart';
import 'package:hrms/models/gatepass_company_model.dart';
import 'package:hrms/network/network.dart';
import 'package:hrms/responsive_ui/responsive_ui.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../../../../../base/session_expire_alert.dart';

class CompanyFilter extends StatefulWidget {
  const CompanyFilter({super.key});

  @override

  State<CompanyFilter> createState() => _CompanyFilterState();
}

class _CompanyFilterState extends State<CompanyFilter> {
  var companyId;
  final GlobalKey<FormState> _formKey = GlobalKey<FormState>();
  CompanyData? _selectedCompany;
  final List<CompanyData> companyList = [];

  @override
  void initState() {
    super.initState();
    SchedulerBinding.instance.addPostFrameCallback((_) async {
      await _loadCompanyData();
    });
  }

  _loadCompanyData() async {
    var result = await checkConnectivity();
    if (result) {
      SharedPreferences prefs = await SharedPreferences.getInstance();
      companyId = prefs.getInt("companyId");
      String url = "${AppColors.baseURL}$companyDropdownUrl";

      Map req = {
        "companyMasterID": companyId,
      };

      await Network().getCompanyList(url, jsonEncode(req)).then((resp) {
        if (resp.status == 200) {
          companyList.clear();
          resp.data?.forEach((element) {
            companyList.add(element);
          });

        } else if (resp.status == sessionTimeout) {
          SessionExpireAlert().show(context);
        } else {
          customToast(resp.message.toString());
        }
      }).catchError((e) {
        debugPrint(e.toString());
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
          _company(),
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Padding(
                padding: EdgeInsets.only(
                  top: MediaQuery.of(context).size.height * 0.02,
                  bottom: MediaQuery.of(context).size.height * 0.01,
                ),
                child: CustomButton(
                  onPressed: () async {
                    FocusScope.of(context).unfocus();
                    if (_formKey.currentState!.validate()) {
                      Map data = {
                        'companyid': _selectedCompany!.companyMasterID.toString(),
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
    );
  }

  Widget _company() => Padding(
        padding: setTextFormPaddingStyle(context),
        child: DropdownSearch<CompanyData>(
          validator: (var args) {
            if (args == null || _selectedCompany == null) {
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
          onChanged: (val) async {
            setState(() {
              _selectedCompany = val;
              companyId = int.tryParse(val!.companyMasterID.toString());
            });
          },
        ),
      );
}
