import 'dart:convert';
import 'dart:io';
import 'package:flutter/material.dart';
import 'package:hrms/base/app_colors.dart';
import 'package:hrms/base/common_methods.dart';
import 'package:hrms/base/constants.dart';
import 'package:hrms/base/session_expire_alert.dart';
import 'package:hrms/custom_widgets/misc/custom_appbar.dart';
import 'package:hrms/custom_widgets/misc/custom_button.dart';
import 'package:hrms/network/network.dart';
import 'package:hrms/responsive_ui/responsive_ui.dart';
import 'package:hrms/main.dart';

class ForgotResetPasswordScreen extends StatefulWidget {
  final String phoneNumber;
  final String otp;
  const ForgotResetPasswordScreen({super.key, required this.phoneNumber, required this.otp});

  @override
  State<ForgotResetPasswordScreen> createState() => _ForgotResetPasswordScreenState();
}

class _ForgotResetPasswordScreenState extends State<ForgotResetPasswordScreen> {
  TextEditingController password = TextEditingController();
  TextEditingController confirmPassword = TextEditingController();
  final GlobalKey<FormState> _formKey = GlobalKey<FormState>();
  bool loading = false;
  bool _passwordVisible = false;
  bool _confirmPasswordVisible = false;
  @override
  void dispose() {
    password.dispose();
    confirmPassword.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    var height = MediaQuery.of(context).size.height;
    var width = MediaQuery.of(context).size.width;
    return WillPopScope(
      onWillPop: null,
      child: Scaffold(
        backgroundColor: AppColors.primaryColor,
        body: SafeArea(
          child: SingleChildScrollView(
            child: Column(
              children: [
                Stack(
                  children: [
                    ClipPath(
                      clipper: CurvedBottomClipper(),
                      child: Container(
                        height: 0.5 * responsiveUi().adjustHeight(height),
                        color: Colors.white,
                      ),
                    ),
                    Form(
                      key: _formKey,
                      autovalidateMode: AutovalidateMode.onUserInteraction,
                      child: Container(
                        padding: EdgeInsets.symmetric(
                          vertical: MediaQuery.of(context).size.height * 0.1,
                        ),
                        child: Column(
                          children: [
                            SizedBox(height: height * 0.04),
                            Row(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                Image.asset(
                                  'assets/images/login_icon.png',
                                  width: 0.65 * responsiveUi().adjustWidth(width),
                                ),
                              ],
                            ),
                            SizedBox(height: height * 0.04),
                            Text(
                              "Re-set your Password to log in.",
                              textAlign: TextAlign.center,
                              style: setSubTitleStyle(context).copyWith(
                                fontSize: 16,
                                fontWeight: FontWeight.w500,
                              ),
                            ),
                            Padding(
                              padding: EdgeInsets.symmetric(
                                vertical: MediaQuery.of(context).size.height * 0.015,
                                horizontal: MediaQuery.of(context).size.width * 0.05,
                              ),
                              child: Card(
                                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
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
                                        "Reset Password",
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
                                        obscureText: !_passwordVisible,
                                        controller: password,
                                        keyboardType: TextInputType.text,
                                        style: setTitleStyle(context),
                                        decoration: InputDecoration(
                                          labelText: "Password",
                                          labelStyle: setTitleStyle(context),
                                          prefixIcon: Icon(Icons.lock_outline, color: Colors.grey, size: 20),
                                          suffixIcon: IconButton(
                                            icon: Icon(
                                              _passwordVisible ? Icons.visibility : Icons.visibility_off,
                                              color: Colors.grey,
                                            ),
                                            onPressed: () {
                                              setState(() {
                                                _passwordVisible = !_passwordVisible;
                                              });
                                            },
                                          ),
                                          filled: true,
                                          fillColor: Colors.grey.withOpacity(0.05),
                                          errorStyle: setErrorTextStyle(context),
                                          border: OutlineInputBorder(
                                            borderRadius: BorderRadius.circular(15),
                                            borderSide: BorderSide(color: Colors.grey.shade300),
                                          ),
                                          enabledBorder: OutlineInputBorder(
                                            borderRadius: BorderRadius.circular(15),
                                            borderSide: BorderSide(color: Colors.grey.shade300),
                                          ),
                                          focusedBorder: OutlineInputBorder(
                                            borderRadius: BorderRadius.circular(15),
                                            borderSide: const BorderSide(color: AppColors.primaryColor, width: 1.5),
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
                                        obscureText: !_confirmPasswordVisible,
                                        controller: confirmPassword,
                                        style: setTitleStyle(context),
                                        decoration: InputDecoration(
                                          labelText: "Confirm Password",
                                          labelStyle: setTitleStyle(context),
                                          prefixIcon: Icon(Icons.lock_outline, color: Colors.grey, size: 20),
                                          suffixIcon: IconButton(
                                            icon: Icon(
                                              _confirmPasswordVisible ? Icons.visibility : Icons.visibility_off,
                                              color: Colors.grey,
                                            ),
                                            onPressed: () {
                                              setState(() {
                                                _confirmPasswordVisible = !_confirmPasswordVisible;
                                              });
                                            },
                                          ),
                                          filled: true,
                                          fillColor: Colors.grey.withOpacity(0.05),
                                          errorStyle: setErrorTextStyle(context),
                                          border: OutlineInputBorder(
                                            borderRadius: BorderRadius.circular(15),
                                            borderSide: BorderSide(color: Colors.grey.shade300),
                                          ),
                                          enabledBorder: OutlineInputBorder(
                                            borderRadius: BorderRadius.circular(15),
                                            borderSide: BorderSide(color: Colors.grey.shade300),
                                          ),
                                          focusedBorder: OutlineInputBorder(
                                            borderRadius: BorderRadius.circular(15),
                                            borderSide: const BorderSide(color: AppColors.primaryColor, width: 1.5),
                                          ),
                                        ),
                                        validator: (String? arg) {
                                          if (arg!.isEmpty) {
                                            return 'Enter Confirm Password';
                                          }
                                          if (password.text != confirmPassword.text) {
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
                                        padding: const EdgeInsets.symmetric(vertical: 30.0),
                                        child: CustomButton(
                                          onPressed: () async {
                                            FocusScope.of(context).unfocus();

                                            if (_formKey.currentState!.validate()) {
                                              _formKey.currentState!.save();

                                              var result = await checkConnectivity();

                                              if (result) {
                                                _changePassword();
                                              } else {
                                                connectionToast(context);
                                              }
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
                    Positioned(
                      top: 15,
                      left: 15,
                      child: InkWell(
                        onTap: loading ? null : () => Navigator.pop(context),
                        borderRadius: BorderRadius.circular(30),
                        child: Container(
                          padding: const EdgeInsets.all(10),
                          decoration: BoxDecoration(
                            shape: BoxShape.circle,
                            color: Colors.white,
                            border: Border.all(color: Colors.grey.shade100),
                            boxShadow: [
                              BoxShadow(
                                color: Colors.black.withOpacity(0.04),
                                blurRadius: 10,
                                offset: const Offset(0, 4),
                              ),
                            ],
                          ),
                          child: const Icon(
                            Icons.arrow_back_ios_new_rounded,
                            color: AppColors.primaryColor,
                            size: 18,
                          ),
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
              ],
            ),
          ),
        ),
      ),
    );
  }

  Future<void> _changePassword() async {
    FocusScope.of(context).unfocus();
    setState(() {
      loading = true;
    });
    var result = await checkConnectivity();
    if (result) {
      try {
        String url = "${AppColors.baseURL}auth/v1/reset";

        Map req = {
          "mobile": widget.phoneNumber,
          "new_password": confirmPassword.text,
          "passwordToken": widget.otp,
        };

        Network().postBaseApiCall(url, jsonEncode(req)).then((value) async {
          if (value.status == 200) {
            await customToast(value.message ?? 'Password Reset!');
            Navigator.of(context).pop();
            Navigator.of(context).pop();
          } else if (value.status == sessionTimeout) {
            setState(() {
              loading = false;
            });
            SessionExpireAlert().show(context);
          } else {
            customToast(value.message ?? AppColors.baseError);
          }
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
