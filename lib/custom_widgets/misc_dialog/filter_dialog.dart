import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:flutter/scheduler.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:hrms/base/constants.dart';
import 'package:hrms/custom_widgets/company_filter/select_multiple_company_screen.dart';
import 'package:hrms/custom_widgets/custom_form_field.dart';
import '../../../../base/app_colors.dart';
import '../../../../../models/gatepass_company_model.dart';
import '../../../../network/network.dart';
import '../../../base/common_methods.dart';
import '../../../base/session_expire_alert.dart';
import '../../../main.dart';
import '../../../responsive_ui/responsive_ui.dart';
import '../misc/custom_button.dart';

class FilterDialog extends StatefulWidget {
  const FilterDialog({super.key});

  @override
  State<FilterDialog> createState() => _FilterDialogState();
}

class _FilterDialogState extends State<FilterDialog> {
  var companyId;
  final GlobalKey<FormState> _formKey = GlobalKey<FormState>();
  TextEditingController _companyController = TextEditingController();
  List<int?> companyIds = [];

  int? cmpId;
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
        } else if (resp.status == sessionTimeout) {
          SessionExpireAlert().show(context);
        } else {
          customToast(resp.message.toString());
        }
      }).catchError((e) {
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
          _company(),
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Padding(
                padding: EdgeInsets.only(
                  top: MediaQuery.of(context).size.height * 0.03,
                  // bottom: MediaQuery.of(context).size.height * 0.01,
                ),
                child: CustomButton(
                  onPressed: () async {
                    FocusScope.of(context).unfocus();
                    if (_formKey.currentState!.validate()) {
                      Map data = {
                        'id': companyIds,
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

// select company
  Widget _company() => Padding(
        padding: setTextFormPaddingStyle(context),
        child: KFormField(
          controller: _companyController,
          minLines: 1,
          maxLines: 3,
          readOnly: true,
          onTap: () async {
            var data = await Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => const FilterMultipleCompany(),
                ));
            if (data != null) {
              FilterCompanyData mydata = data as FilterCompanyData;
              companyIds = mydata.selectedIds;
              _companyController.text = mydata.selectedUsers.join("\n");
            }
          },
          label: "Select Company*",
          suffix: Icon(
            Icons.arrow_forward_ios,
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
