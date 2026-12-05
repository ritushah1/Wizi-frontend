import 'dart:convert';

import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:hrms/base/session_expire_alert.dart';
import 'package:intl/intl.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:hrms/base/app_colors.dart';
import 'package:hrms/base/common_methods.dart';
import 'package:hrms/base/constants.dart';
import 'package:hrms/base/req_constants.dart';
import 'package:hrms/custom_widgets/custom_form_field.dart';
import 'package:hrms/main.dart';
import 'package:hrms/network/network.dart';
import 'package:hrms/responsive_ui/responsive_ui.dart';

class ShortLeaveCancellationScreen extends StatefulWidget {
  final String fullName;
  final String date;
  final String userShortLeaveId;
  final String userMasterId;

  const ShortLeaveCancellationScreen(
      {super.key,
      required this.fullName,
      required this.date,
      required this.userShortLeaveId,
      required this.userMasterId});

  @override
  State<ShortLeaveCancellationScreen> createState() => _ShortLeaveCancellationScreenState();
}

class _ShortLeaveCancellationScreenState extends State<ShortLeaveCancellationScreen> {
  final GlobalKey<FormState> _formKey = GlobalKey<FormState>();
  AutovalidateMode _autovalidateMode = AutovalidateMode.disabled;
  TextEditingController _nameController = TextEditingController();
  TextEditingController _dateController = TextEditingController();
  TextEditingController _remarkTypeController = TextEditingController();

  @override
  void initState() {
    super.initState();
    _nameController.text = widget.fullName;
    _dateController.text = DateFormat("dd-MM-yyyy").format(DateTime.parse(widget.date));
  }

  _cancelLeave() async {
    var result = await checkConnectivity();
    if (result) {
      SharedPreferences pref = await SharedPreferences.getInstance();
      String? userId = pref.getString("userid");

      String url = AppColors.baseURL + "empShortLeavePolicy/v1/cancelShortLeave";

      Map req = {
        "cancelRemarks": _remarkTypeController.text,
        "updateBy": userId,
        "userShortLeaveId": widget.userShortLeaveId,
      };

      await Network().postBaseApiCall(url, jsonEncode(req)).then(
        (resp) {
          if (resp.status == 200) {
            customToast(resp.message.toString());
            Navigator.pop(context, true);
          } else if (resp.status == sessionTimeout) {
            SessionExpireAlert().show(context);
          } else {
            customToast(resp.message.toString());
          }
        },
      ).catchError((e) {
        if (mounted) customToast(e.toString());
      });
    } else {
      connectionToast(context);
    }
  }

  @override
  Widget build(BuildContext context) {
    double height = MediaQuery.of(context).size.height;
    double width = MediaQuery.of(context).size.width;
    return Scaffold(
      appBar: AppBar(
        title: Text(
          "Cancel Short Leave",
          style: setAppBarStyle(context),
        ),
        centerTitle: true,
        leadingWidth: MediaQuery.of(context).size.width * 0.10,
        toolbarHeight: responsiveUi().adjustHeight(height) * 0.05,
        iconTheme: setIconThemeStyle(context),
      ),
      body: SingleChildScrollView(
        child: Stack(
          children: [
            Padding(
              padding: const EdgeInsets.all(10),
              child: Column(
                children: [
                  Material(
                    elevation: 3,
                    borderRadius: BorderRadius.circular(10),
                    color: Colors.white,
                    child: Form(
                      key: _formKey,
                      autovalidateMode: _autovalidateMode,
                      child: Column(
                        children: [
                          _name(),
                          _date(),
                          _leave(),
                          _remark(),
                          Padding(
                            padding: const EdgeInsets.only(top: 10),
                            child: GestureDetector(
                              onTap: () async {
                                FocusScope.of(context).unfocus();
                                if (_formKey.currentState!.validate()) {
                                  await _cancelLeave();
                                } else {
                                  setState(() {
                                    _autovalidateMode = AutovalidateMode.always;
                                  });
                                }
                              },
                              child: Container(
                                alignment: Alignment.center,
                                width: width,
                                padding: const EdgeInsets.all(18),
                                decoration: const BoxDecoration(
                                  color: AppColors.primaryColor,
                                  borderRadius: BorderRadius.only(
                                    bottomLeft: Radius.circular(10),
                                    bottomRight: Radius.circular(10),
                                  ),
                                ),
                                child: Text(
                                  "Submit",
                                  style: setButtonTextStyle(context),
                                ),
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _name() {
    return Padding(
      padding: const EdgeInsets.all(12),
      child: KFormField(
        enable: false,
        controller: _nameController,
        label: "Name",
        readOnly: true,
      ),
    );
  }

  Widget _date() {
    return Padding(
      padding: const EdgeInsets.all(12),
      child: KFormField(
        enable: false,
        controller: _dateController,
        label: "Date",
        readOnly: true,
      ),
    );
  }

  Widget _leave() {
    return Padding(
      padding: const EdgeInsets.all(12),
      child: KFormField(
        enable: false,
        controller: TextEditingController(text: 'Short Leave'),
        label: "Type",
        readOnly: true,
      ),
    );
  }

  Widget _remark() {
    return Padding(
      padding: const EdgeInsets.all(12),
      child: KFormField(
        controller: _remarkTypeController,
        label: "Remark *",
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
}
