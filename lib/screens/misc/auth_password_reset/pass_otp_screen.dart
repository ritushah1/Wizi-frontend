import 'dart:convert';
import 'dart:io';

import 'package:flutter/material.dart';
import 'package:hrms/custom_widgets/misc/custom_appbar.dart';
import 'package:hrms/models/misc/forgot_pass_otp_model.dart';
import 'package:hrms/network/network.dart';
import 'package:hrms/screens/misc/auth_password_reset/forgot_reset_pass_screen.dart';
import 'package:pinput/pinput.dart';
import 'package:hrms/base/app_colors.dart';
import 'package:hrms/responsive_ui/responsive_ui.dart';

class ForgotPassOtpScreen extends StatefulWidget {
  final String phoneNumber;
  final String? title;
  final String? message;

  const ForgotPassOtpScreen({
    super.key,
    required this.phoneNumber,
    required this.title,
    required this.message,
  });

  @override
  State<ForgotPassOtpScreen> createState() => _ForgotPassOtpScreenState();
}

class _ForgotPassOtpScreenState extends State<ForgotPassOtpScreen> {
  final TextEditingController _pinController = TextEditingController();
  final GlobalKey<FormState> _formKey = GlobalKey<FormState>();
  bool loading = false;

  String getMaskedNumber(String number) {
    if (number.length < 5) return number;
    return number.replaceRange(3, number.length - 2, '*' * (number.length - 5));
  }

  Future<void> _verifyPassword() async {
    FocusScope.of(context).unfocus();
    setState(() {
      loading = true;
    });

    try {
      String url = '${AppColors.baseURL}auth/v1/checkPasswordToken';
      Map req = {
        "mobile": widget.phoneNumber,
        "passwordToken": _pinController.text,
      };

      await Network.postRequest<ForgotPassOtpModel>(
        url: url,
        body: jsonEncode(req),
        fromJson: (json) => ForgotPassOtpModel.fromJson(json),
      ).then((response) async {
        if (response.status == 200 && response.data?.verified == true) {
          customToast(response.message.toString());
          await Navigator.pushReplacement(
              context,
              MaterialPageRoute(
                builder: (context) => ForgotResetPasswordScreen(
                  phoneNumber: widget.phoneNumber,
                  otp: _pinController.text,
                ),
              ));
        } else {
          customToast(response.message.toString());
        }
        _pinController.clear();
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
  }

  @override
  Widget build(BuildContext context) {
    var height = MediaQuery.of(context).size.height;
    var width = MediaQuery.of(context).size.width;
    String maskedNumber = getMaskedNumber(widget.phoneNumber);

    return Scaffold(
      backgroundColor: AppColors.primaryColor,
      body: SafeArea(
        child: Form(
          key: _formKey,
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
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.center,
                      children: [
                        SizedBox(height: height * 0.08),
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
                        Padding(
                          padding: const EdgeInsets.symmetric(horizontal: 16.0),
                          child: Text(
                            widget.message ?? "Verify Otp",
                            textAlign: TextAlign.center,
                            style: setSubTitleStyle(context).copyWith(
                              fontWeight: FontWeight.w500,
                            ),
                          ),
                        ),
                        SizedBox(height: height * 0.08),
                        Padding(
                          padding: EdgeInsets.symmetric(
                            horizontal: 0.05 * responsiveUi().adjustWidth(width),
                          ),
                          child: ConstrainedBox(
                            constraints: BoxConstraints(
                              maxWidth: 1.2 * responsiveUi().adjustWidth(width),
                            ),
                            child: Card(
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(20),
                              ),
                              elevation: 15.0,
                              child: Column(children: [
                                Padding(
                                  padding: EdgeInsets.symmetric(
                                    vertical: 0.01 * responsiveUi().adjustHeight(height),
                                  ),
                                  child: Text(
                                    "Enter OTP",
                                    style: setChangePasswordTitleStyle(context),
                                  ),
                                ),
                                SizedBox(height: height * 0.04),
                                Pinput(
                                  controller: _pinController,
                                  length: 4,
                                  mainAxisAlignment: MainAxisAlignment.center,
                                  hapticFeedbackType: HapticFeedbackType.mediumImpact,
                                  validator: (value) {
                                    if (value == null || value.isEmpty) {
                                      return "Please enter OTP";
                                    }
                                    return null;
                                  },
                                ),
                                SizedBox(height: height * 0.04),
                                Padding(
                                  padding: EdgeInsets.symmetric(horizontal: width * 0.15, vertical: height * 0.035),
                                  child: ElevatedButton(
                                    style: ElevatedButton.styleFrom(
                                      backgroundColor: AppColors.primaryColor,
                                      minimumSize: const Size.fromHeight(50),
                                      shape: RoundedRectangleBorder(
                                        borderRadius: BorderRadius.circular(12),
                                      ),
                                    ),
                                    onPressed: () async {
                                      if (_formKey.currentState!.validate()) {
                                        _verifyPassword();
                                      }
                                    },
                                    child: Text(
                                      "Verify",
                                      style: setBiggerTitleStyle(context).copyWith(
                                        fontWeight: FontWeight.w600,
                                      ),
                                    ),
                                  ),
                                ),
                              ]),
                            ),
                          ),
                        ),
                      ],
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
                    )
                  ],
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
