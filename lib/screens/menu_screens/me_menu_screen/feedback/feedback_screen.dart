import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:hrms/base/app_colors.dart';
import 'package:hrms/base/common_methods.dart';
import 'package:hrms/base/common_ui_methods.dart';
import 'package:hrms/base/constants.dart';
import 'package:hrms/base/req_constants.dart';
import 'package:hrms/base/session_expire_alert.dart';
import 'package:hrms/custom_widgets/custom_form_field.dart';
import 'package:hrms/main.dart';
import 'package:hrms/network/network.dart';
import 'package:hrms/responsive_ui/responsive_ui.dart';

class AnonymousFeedback extends StatefulWidget {
  const AnonymousFeedback({super.key});

  @override
  State<AnonymousFeedback> createState() => _AnonymousFeedbackState();
}

class _AnonymousFeedbackState extends State<AnonymousFeedback> {
  final GlobalKey<FormState> _formKey = GlobalKey<FormState>();
  TextEditingController feedbackController = TextEditingController();
  bool _loading = false;

  _addFeedback() async {
    setState(() {
      _loading = true;
    });
    var result = await checkConnectivity();
    if (result) {
      SharedPreferences prefs = await SharedPreferences.getInstance();
      String? userId = prefs.getString("userid");

      String url = AppColors.baseURL + "anonymousFeedback/v1/add";

      Map req = {
        paramUserMasterId: userId,
        "feedback": feedbackController.text,
        "createBy": userId,
      };

      await Network().postBaseApiCall(url, jsonEncode(req)).then((resp) {
        if (resp.status == 200) {
          customToast(resp.message.toString());
          Navigator.pop(context);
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
          customToast(resp.status.toString());
        }
      }).catchError((e) {
        if (mounted) {
          setState(() {
            _loading = false;
          });
          customToast(AppColors.serverError);
        }
      });
    } else {
      if (mounted) {
        setState(() {
          _loading = false;
        });
        connectionToast(context);
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    double height = MediaQuery.of(context).size.height;
    return Scaffold(
      appBar: AppBar(
        title: Text(
          "Anonymous Feedback",
          style: setAppBarStyle(context),
        ),
        centerTitle: true,
        leadingWidth: MediaQuery.of(context).size.width * 0.10,
        toolbarHeight: responsiveUi().adjustHeight(height) * 0.05,
        iconTheme: setIconThemeStyle(context),
        actions: [
          setActionIconStyle(
            context,
            icon: Icons.done,
            isLoading: _loading,
            onTap: () async {
              FocusScope.of(context).unfocus();
              if (_formKey.currentState!.validate()) {
                await _addFeedback();
              } else {
                customToast('Please fill in all the required fields');
              }
            },
          ),
        ],
      ),
      body: Stack(
        children: [
          Form(
            key: _formKey,
            child: Column(
              children: [
                Padding(
                  padding: const EdgeInsets.symmetric(vertical: 25, horizontal: 10),
                  child: KFormField(
                    controller: feedbackController,
                    label: "Feedback",
                    validator: (args) {
                      if (args.toString().trim().isEmpty) {
                        return "this field is required";
                      } else {
                        return null;
                      }
                    },
                    minLines: 5,
                    maxLines: 8,
                  ),
                ),
              ],
            ),
          ),
          Visibility(
            visible: _loading,
            child: loadingProgressbar(),
          ),
        ],
      ),
    );
  }
}
