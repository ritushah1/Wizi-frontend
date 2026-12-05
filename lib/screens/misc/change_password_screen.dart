import 'dart:convert';
import 'dart:io';

import 'package:flutter/material.dart';
import 'package:hrms/models/misc/change_password_model.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:hrms/base/req_constants.dart';
import 'package:hrms/main.dart';
import 'package:hrms/models/base_model.dart';

import '../../base/app_colors.dart';
import '../../base/common_methods.dart';
import '../../base/constants.dart';
import '../../base/session_expire_alert.dart';
import '../../custom_widgets/misc/custom_button.dart';
import '../../network/network.dart';
import '../../responsive_ui/responsive_ui.dart';

class ChangePasswordScreen extends StatefulWidget {
  const ChangePasswordScreen({super.key});

  @override
  State<ChangePasswordScreen> createState() => _ChangePasswordScreenState();
}

class _ChangePasswordScreenState extends State<ChangePasswordScreen> {
  TextEditingController newpassword = TextEditingController();
  TextEditingController password = TextEditingController();
  TextEditingController confirmPassword = TextEditingController();
  final GlobalKey<FormState> _formKey = GlobalKey<FormState>();
  bool loading = false;

  @override
  void dispose() {
    newpassword.dispose();
    password.dispose();
    confirmPassword.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    double width = MediaQuery.of(context).size.width;
    return WillPopScope(
      onWillPop: null,
      child: Scaffold(
        appBar: AppBar(
          title: Text(
            "Change Password",
            style: TextStyle(fontSize: 0.05 * responsiveUi().adjustWidth(width)),
          ),
        ),
        backgroundColor: Colors.grey[300],
        body: SingleChildScrollView(
          child: Column(
            children: [
              Form(
                key: _formKey,
                autovalidateMode: AutovalidateMode.onUserInteraction,
                child: Container(
                  padding: EdgeInsets.symmetric(
                    vertical: MediaQuery.of(context).size.height * 0.1,
                  ),
                  child: Column(
                    children: [
                      Padding(
                        padding: EdgeInsets.symmetric(
                          vertical: MediaQuery.of(context).size.height * 0.015,
                          horizontal: MediaQuery.of(context).size.width * 0.05,
                        ),
                        child: Card(
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(
                              20,
                            ),
                          ),
                          elevation: 15.0,
                          child: Column(
                            children: [
                              SizedBox(
                                height: MediaQuery.of(context).size.height * 0.03,
                              ),
                              Padding(
                                padding: EdgeInsets.symmetric(
                                  vertical: MediaQuery.of(context).size.height * 0.01,
                                ),
                                child: Text(
                                  "CHANGE PASSWORD",
                                  style: setChangePasswordTitleStyle(context),
                                ),
                              ),
                              SizedBox(
                                height: MediaQuery.of(context).size.height * 0.03,
                              ),
                              Padding(
                                padding: EdgeInsets.symmetric(
                                  horizontal: MediaQuery.of(context).size.width * 0.07,
                                ),
                                child: TextFormField(
                                  obscuringCharacter: '*',
                                  obscureText: true,
                                  controller: password,
                                  decoration: InputDecoration(
                                    prefixIcon: const Icon(
                                      Icons.lock,
                                      color: Colors.grey,
                                    ),
                                    labelText: "Old Password",
                                    labelStyle: setTitleStyle(context),
                                    errorStyle: setErrorTextStyle(context),
                                    focusedBorder: OutlineInputBorder(
                                      borderSide: const BorderSide(
                                        color: AppColors.primaryColor,
                                        width: 1.5,
                                      ),
                                      borderRadius: BorderRadius.circular(
                                        12.0,
                                      ),
                                    ),
                                    // hintText: 'Mobile Number',
                                    filled: true,
                                    fillColor: Colors.white,
                                    border: OutlineInputBorder(
                                      borderSide: const BorderSide(
                                        color: Colors.grey,
                                        width: 1.5,
                                      ),
                                      borderRadius: BorderRadius.circular(
                                        12.0,
                                      ),
                                    ),
                                  ),
                                  validator: (String? arg) {
                                    if (arg!.isEmpty) {
                                      return 'Enter Old Password';
                                    } else {
                                      return null;
                                    }
                                  },
                                ),
                              ),
                              SizedBox(
                                height: MediaQuery.of(context).size.height * 0.025,
                              ),
                              Padding(
                                padding: EdgeInsets.symmetric(
                                  horizontal: MediaQuery.of(context).size.width * 0.07,
                                ),
                                child: TextFormField(
                                  obscuringCharacter: '*',
                                  obscureText: true,
                                  controller: newpassword,
                                  keyboardType: TextInputType.text,
                                  decoration: InputDecoration(
                                    prefixIcon: const Icon(
                                      Icons.lock,
                                      color: Colors.grey,
                                    ),
                                    errorStyle: setErrorTextStyle(context),
                                    focusedBorder: OutlineInputBorder(
                                      borderSide: const BorderSide(
                                        color: AppColors.primaryColor,
                                        width: 1.5,
                                      ),
                                      borderRadius: BorderRadius.circular(
                                        12.0,
                                      ),
                                    ),
                                    labelText: "Password",
                                    labelStyle: setTitleStyle(context),
                                    filled: true,
                                    fillColor: Colors.white,
                                    border: OutlineInputBorder(
                                      borderSide: const BorderSide(
                                        color: Colors.grey,
                                        width: 1.5,
                                      ),
                                      borderRadius: BorderRadius.circular(
                                        12.0,
                                      ),
                                    ),
                                  ),
                                  validator: (String? arg) {
                                    if (arg!.isEmpty) {
                                      return 'Enter New Password';
                                    } else {
                                      return null;
                                    }
                                  },
                                ),
                              ),
                              SizedBox(
                                height: MediaQuery.of(context).size.height * 0.025,
                              ),
                              Padding(
                                padding: EdgeInsets.symmetric(
                                  horizontal: MediaQuery.of(context).size.width * 0.07,
                                ),
                                child: TextFormField(
                                  obscuringCharacter: '*',
                                  obscureText: true,
                                  controller: confirmPassword,
                                  decoration: InputDecoration(
                                    prefixIcon: const Icon(
                                      Icons.lock,
                                      color: Colors.grey,
                                    ),
                                    focusedBorder: OutlineInputBorder(
                                      borderSide: const BorderSide(
                                        color: AppColors.primaryColor,
                                        width: 1.5,
                                      ),
                                      borderRadius: BorderRadius.circular(
                                        12.0,
                                      ),
                                    ),
                                    errorStyle: setErrorTextStyle(context),
                                    labelText: "Confirm Password",
                                    labelStyle: setTitleStyle(context),
                                    filled: true,
                                    fillColor: Colors.white,
                                    border: OutlineInputBorder(
                                      borderSide: const BorderSide(
                                        color: Colors.grey,
                                        width: 1.5,
                                      ),
                                      borderRadius: BorderRadius.circular(
                                        12.0,
                                      ),
                                    ),
                                  ),
                                  validator: (String? arg) {
                                    if (arg!.isEmpty) {
                                      return 'Enter Confirm Password';
                                    }
                                    if (newpassword.text != confirmPassword.text) {
                                      return 'Password doesn\'t match';
                                    } else {
                                      return null;
                                    }
                                  },
                                ),
                              ),
                              Align(
                                alignment: Alignment.bottomCenter,
                                child: Padding(
                                  padding: const EdgeInsets.only(
                                    bottom: 30.0,
                                  ),
                                  child: CustomButton(
                                    onPressed: () async {
                                      FocusScope.of(context).unfocus();

                                      if (_formKey.currentState!.validate()) {
                                        _formKey.currentState!.save();
                                        _changePassword();
                                      } else {
                                        setState(() {});
                                      }
                                    },
                                    title: "      SUBMIT",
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
              ),
              loading
                  ? Container(
                      color: Colors.transparent,
                      height: MediaQuery.of(context).size.height,
                      width: MediaQuery.of(context).size.width,
                      child: const Center(child: CircularProgressIndicator()),
                    )
                  : Container(
                      color: Colors.transparent,
                    ),
            ],
          ),
        ),
      ),
    );
  }

  Future<void> _changePassword() async {
    setState(() {
      loading = true;
    });
    var result = await checkConnectivity();
    if (result) {
      try {
        SharedPreferences prefs = await SharedPreferences.getInstance();
        String user_id = prefs.getString('userid')!;
        String url = "${AppColors.baseURL}auth/v1/changepassword";

        Map req = {
          paramUserMasterId: user_id,
          "password": password.text,
          "newpassword": confirmPassword.text,
        };

        await Network.postRequest<ChangePasswordModel>(
          url: url,
          body: jsonEncode(req),
          fromJson: (json) => ChangePasswordModel.fromJson(json),
          passedCurrentPermission: ""
        ).then((resp) async {
          if (resp.status == 200) {
            if (resp.data != null) {
              await prefs.setString('auth_token', resp.data!);
            }
            await customToast(resp.message ?? "");
            Navigator.of(context).pop();
          } else if (resp.status == sessionTimeout) {
            setState(() {
              loading = false;
            });
            SessionExpireAlert().show(context);
          }
          customToast(resp.message ?? "");
          setState(() {
            loading = false;
          });
        });
      } on SocketException {
        setState(() {
          loading = false;
        });
        customToast(AppColors.serverError);
      } catch (e) {
        setState(() {
          loading = false;
        });
        customToast(AppColors.baseError);
      }
    } else {
      setState(() {
        loading = false;
      });
      connectionToast(context);
    }
  }
}
