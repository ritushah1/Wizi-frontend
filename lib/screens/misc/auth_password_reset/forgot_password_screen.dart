import 'dart:convert';
import 'dart:io';
import 'package:flutter/material.dart';
import 'package:hrms/custom_widgets/misc/custom_appbar.dart';
import 'package:hrms/main.dart';
import 'package:hrms/models/misc/forgot_pass_model.dart';
import 'package:hrms/screens/misc/auth_password_reset/pass_otp_screen.dart';
import '../../../base/app_colors.dart';
import '../../../base/common_methods.dart';
import '../../../base/constants.dart';
import '../../../base/session_expire_alert.dart';
import '../../../custom_widgets/misc/custom_button.dart';
import '../../../network/network.dart';
import '../../../responsive_ui/responsive_ui.dart';

class ForgotPasswordScreen extends StatefulWidget {
  const ForgotPasswordScreen({super.key});

  @override
  State<ForgotPasswordScreen> createState() => _ForgotPasswordScreen();
}

class _ForgotPasswordScreen extends State<ForgotPasswordScreen> {
  TextEditingController phoneNumberController = TextEditingController();
  final GlobalKey<FormState> _formKey = GlobalKey<FormState>();
  final _scaffoldKey = GlobalKey<ScaffoldState>();
  bool loading = false;

  @override
  void dispose() {
    phoneNumberController.dispose();
    super.dispose();
  }

  Future<void> _forgotPassword() async {
    setState(() {
      loading = true;
    });

    try {
      String url = '${AppColors.baseURL}auth/v1/sendForgotPasswordOTP';
      Map req = {"mobile": phoneNumberController.text.trim()};

      await Network.postRequest<ForgotPassModel>(
        url: url,
        body: jsonEncode(req),
        fromJson: (json) => ForgotPassModel.fromJson(json),
      ).then((response) async {
        if (response.status == 200) {
          customToast(response.message.toString());
          Navigator.push(
            context,
            MaterialPageRoute(
              builder: (context) => ForgotPassOtpScreen(
                phoneNumber: response.data!.mobile!,
                title: response.data?.verifyHeading,
                message: response.data?.displayMessage,
              ),
            ),
          );
        } else if (response.status == sessionTimeout) {
          setState(() {
            loading = false;
          });
          SessionExpireAlert().show(context);
        } else {
          customToast(response.message.toString());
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
  }

  @override
  Widget build(BuildContext context) {
    double height = MediaQuery.of(context).size.height;
    double width = MediaQuery.of(context).size.width;
    return WillPopScope(
      onWillPop: null,
      child: Scaffold(
        backgroundColor: AppColors.primaryColor,
        key: _scaffoldKey,
        body: SingleChildScrollView(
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
                  Form(
                    key: _formKey,
                    autovalidateMode: AutovalidateMode.onUserInteraction,
                    child: Container(
                      padding: EdgeInsets.symmetric(
                        vertical: 0.15 * responsiveUi().adjustHeight(height),
                      ),
                      child: Column(
                        children: [
                          Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Image.asset(
                                'assets/images/login_icon.png',
                                width: 0.65 * responsiveUi().adjustWidth(width),
                              ),
                            ],
                          ),
                          Padding(
                            padding: EdgeInsets.all(
                              MediaQuery.of(context).size.height * 0.01,
                            ),
                            child: Text(
                              textAlign: TextAlign.center,
                              "No worries! Verify your Mobile number to recover!",
                              style: setMenuTextStyle(context),
                            ),
                          ),
                          Padding(
                            padding: EdgeInsets.symmetric(
                              vertical: 0.015 * responsiveUi().adjustHeight(height),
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
                                child: Column(
                                  children: [
                                    SizedBox(height: 0.03 * responsiveUi().adjustHeight(height)),
                                    Padding(
                                      padding: EdgeInsets.symmetric(
                                        vertical: 0.01 * responsiveUi().adjustHeight(height),
                                      ),
                                      child: Text(
                                        "Forgot Password",
                                        style: setChangePasswordTitleStyle(context),
                                      ),
                                    ),
                                    SizedBox(height: 0.03 * responsiveUi().adjustHeight(height)),

                                    Padding(
                                      padding: EdgeInsets.symmetric(
                                        horizontal: 0.07 * responsiveUi().adjustWidth(width),
                                      ),
                                      child: TextFormField(
                                        controller: phoneNumberController,
                                        style: setTitleStyle(context),
                                        textAlignVertical: TextAlignVertical.center,
                                        keyboardType: TextInputType.phone,
                                        decoration: InputDecoration(
                                          labelText: "Mobile Number",
                                          labelStyle: setTitleStyle(context),
                                          prefixIcon: Icon(Icons.phone_android, color: Colors.grey, size: 20),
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
                                          if (arg == null || arg.isEmpty) {
                                            return 'Enter Mobile Number';
                                          } else if (!RegExp(r'^\d{10}$').hasMatch(arg)) {
                                            return 'Please enter valid 10-digit Mobile Number';
                                          } else {
                                            return null;
                                          }
                                        },
                                      ),
                                    ),
                                    Align(
                                      alignment: Alignment.bottomRight,
                                      child: Padding(
                                        padding: EdgeInsets.only(
                                          right: responsiveUi().adjustWidth(width) * 0.06,
                                        ),
                                        child: TextButton(
                                          onPressed: () {
                                            Navigator.pop(context);
                                          },
                                          child: Text(
                                            'Back to Login ?',
                                            style: setTeamTextStyle(context),
                                          ),
                                        ),
                                      ),
                                    ),
                                    // fillCards(),
                                    Align(
                                      alignment: Alignment.bottomCenter,
                                      child: Padding(
                                        padding: EdgeInsets.only(
                                          bottom: responsiveUi().adjustHeight(height) * 0.03,
                                          top: responsiveUi().adjustHeight(height) * 0.01,
                                        ),
                                        child: CustomButton(
                                          onPressed: () async {
                                            FocusScope.of(context).unfocus();

                                            if (_formKey.currentState!.validate()) {
                                              _formKey.currentState!.save();

                                              var result = await checkConnectivity();
                                              if (result) {
                                                _forgotPassword();
                                              } else {
                                                connectionToast(context);
                                              }
                                            }
                                          },
                                          title: "    RESET",
                                        ),
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                  if (loading)
                    SizedBox(
                      height: MediaQuery.of(context).size.height,
                      width: MediaQuery.of(context).size.width,
                      child: const Center(child: CircularProgressIndicator()),
                    ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
