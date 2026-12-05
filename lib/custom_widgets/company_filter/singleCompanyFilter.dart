import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:flutter/scheduler.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:hrms/base/common_methods.dart';
import 'package:hrms/base/constants.dart';
import 'package:hrms/base/req_constants.dart';
import 'package:hrms/base/session_expire_alert.dart';
import 'package:hrms/custom_widgets/misc/custom_button.dart';
import 'package:hrms/custom_widgets/company_filter/filter_single_company.dart';
import 'package:hrms/custom_widgets/custom_form_field.dart';
import 'package:hrms/main.dart';
import 'package:hrms/responsive_ui/responsive_ui.dart';
import '../../../base/app_colors.dart';
import '../../../../models/gatepass_company_model.dart';
import '../../../network/network.dart';

class SingleCompanyFilter extends StatefulWidget {
  const SingleCompanyFilter({super.key});

  @override
  State<SingleCompanyFilter> createState() => _SingleCompanyFilterState();
}

class _SingleCompanyFilterState extends State<SingleCompanyFilter> {
  bool _loading = false;

  var companyId;
  final GlobalKey<FormState> _formKey = GlobalKey<FormState>();
  final TextEditingController _companyController = TextEditingController();
  final List<CompanyData> companyList = [];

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
      companyId = prefs.getInt("companyId");

      String url = AppColors.baseURL + getCompanyGatePass;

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
          customToast(resp.message.toString());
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
                  top: MediaQuery.of(context).size.height * 0.01,
                  bottom: MediaQuery.of(context).size.height * 0.01,
                ),
                child: CustomButton(
                  onPressed: () async {
                    FocusScope.of(context).unfocus();
                    if (_formKey.currentState!.validate()) {
                      Map data = {
                        'id': companyId,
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
                  builder: (context) => const FilterSingleCompany(),
                ));
            if (data != null) {
              FilterSingleCompanyData mydata = data as FilterSingleCompanyData;
              companyId = mydata.selectedIds;
              _companyController.text = mydata.selectedUsers;
            }
          },
          label: "Select Company *",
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
