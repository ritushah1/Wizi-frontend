import 'dart:convert';
import 'dart:io';

import 'package:flutter/material.dart';
import 'package:hrms/services/logout_service.dart';
import 'package:lottie/lottie.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:hrms/base/req_constants.dart';
import 'package:hrms/models/base_model.dart';

import '../../base/app_colors.dart';
import '../../base/common_ui_methods.dart';
import '../../base/constants.dart';
import '../../base/session_expire_alert.dart';
import '../../custom_widgets/misc/custom_button.dart';
import '../../main.dart';
import '../../models/auth/login_model.dart';
import '../../network/network.dart';
import '../../responsive_ui/responsive_ui.dart';
import '../login_screen.dart';

class ResetPasswordScreen extends StatefulWidget {
  const ResetPasswordScreen({super.key});

  @override
  State<ResetPasswordScreen> createState() => _ResetPasswordScreenState();
}

class _ResetPasswordScreenState extends State<ResetPasswordScreen> {
  TextEditingController confirmPassword = TextEditingController();
  TextEditingController password = TextEditingController();
  TextEditingController oldPassword = TextEditingController();

  @override
  void dispose() {
    confirmPassword.dispose();
    password.dispose();
    oldPassword.dispose();
    super.dispose();
  }

  final GlobalKey<FormState> _formKey = GlobalKey<FormState>();
  bool loading = false;
  bool pwdHide = true;
  bool oPwdHide = true;
  bool cPwdHide = true;
  Future<LogInModel>? loginObj;

  @override
  Widget build(BuildContext context) {
    var height = MediaQuery.of(context).size.height;
    var width = MediaQuery.of(context).size.width;
    return GestureDetector(
      onTap: () {
        FocusManager.instance.primaryFocus?.unfocus();
      },
      child: Scaffold(
        backgroundColor: AppColors.primaryColor,
        body: Stack(
          children: [
            Container(
              height: height * 0.45,
              padding: EdgeInsets.only(top: 0.08 * height),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.start,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      IconButton(
                        onPressed: () => Navigator.pop(context),
                        icon: const Icon(
                          Icons.arrow_back,
                          color: Colors.white,
                        ),
                      ),
                      SizedBox(
                        width: 0.01 * responsiveUi().adjustWidth(width),
                      ),
                      Text(
                        "Reset Password",
                        style: setChangePasswordTitleStyle(context).copyWith(color: Colors.white),
                        textAlign: TextAlign.left,
                      ),
                    ],
                  ),
                  // SizedBox(
                  //   height: 0.01 * height,
                  // ),
                  Padding(
                    padding: EdgeInsets.symmetric(
                      horizontal: MediaQuery.of(context).size.width * 0.05,
                    ),
                    child: Text(
                      "Welcome to ${AppColors.appName}! For your security, please reset your password on your first login.",
                      style: setSubTitleStyle(context).copyWith(color: Colors.grey[100]),
                      textAlign: TextAlign.left,
                    ),
                  ),

                  Expanded(
                    child: Center(
                      child: Lottie.network('https://lottie.host/063c7217-ff3a-4c1d-9fb3-a713f109813c/57CAY5cabb.json'),
                    ),
                  ),
                ],
              ),
            ),
            Form(
              key: _formKey,
              child: Container(
                margin: EdgeInsets.only(top: height * 0.45),
                height: height * 0.55,
                decoration: const BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.only(topLeft: Radius.circular(50), topRight: Radius.circular(50))),
                child: ListView(
                  children: [
                    Column(
                      children: [
                        SizedBox(height: 0.03 * responsiveUi().adjustHeight(height)),
                        Padding(
                          padding: EdgeInsets.symmetric(
                            horizontal: 0.07 * responsiveUi().adjustWidth(width),
                          ),
                          child: TextFormField(
                            obscuringCharacter: '*',
                            obscureText: oPwdHide,
                            controller: oldPassword,
                            style: setTitleStyle(context),
                            textAlignVertical: TextAlignVertical.center,
                            keyboardType: TextInputType.text,
                            decoration: InputDecoration(
                              labelText: "Old Password",
                              labelStyle: setTitleStyle(context),
                              prefixIcon: Icon(Icons.lock_outline, color: Colors.grey, size: 20),
                              suffixIcon: IconButton(
                                icon: Icon(
                                  oPwdHide ? Icons.visibility_off : Icons.visibility,
                                  color: Colors.grey,
                                ),
                                onPressed: () {
                                  setState(() {
                                    oPwdHide = !oPwdHide;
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
                            horizontal: 0.07 * responsiveUi().adjustWidth(width),
                          ),
                          child: TextFormField(
                            obscuringCharacter: '*',
                            obscureText: pwdHide,
                            controller: password,
                            style: setTitleStyle(context),
                            textAlignVertical: TextAlignVertical.center,
                            keyboardType: TextInputType.text,
                            decoration: InputDecoration(
                              labelText: "New Password",
                              labelStyle: setTitleStyle(context),
                              prefixIcon: Icon(Icons.lock_outline, color: Colors.grey, size: 20),
                              suffixIcon: IconButton(
                                icon: Icon(
                                  pwdHide ? Icons.visibility_off : Icons.visibility,
                                  color: Colors.grey,
                                ),
                                onPressed: () {
                                  setState(() {
                                    pwdHide = !pwdHide;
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
                          height: 0.02 * responsiveUi().adjustHeight(height),
                        ),
                        Padding(
                          padding: EdgeInsets.symmetric(
                            horizontal: 0.07 * responsiveUi().adjustWidth(width),
                          ),
                          child: TextFormField(
                            obscuringCharacter: '*',
                            obscureText: cPwdHide,
                            controller: confirmPassword,
                            style: setTitleStyle(context),
                            textAlignVertical: TextAlignVertical.center,
                            keyboardType: TextInputType.text,
                            decoration: InputDecoration(
                              labelText: "Confirm Password",
                              labelStyle: setTitleStyle(context),
                              prefixIcon: Icon(Icons.lock_outline, color: Colors.grey, size: 20),
                              suffixIcon: IconButton(
                                icon: Icon(
                                  cPwdHide ? Icons.visibility_off : Icons.visibility,
                                  color: Colors.grey,
                                ),
                                onPressed: () {
                                  setState(() {
                                    cPwdHide = !cPwdHide;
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
                        SizedBox(
                          height: responsiveUi().adjustHeight(height) * 0.04,
                        ),
                        // fillCards(),
                        Stack(
                          alignment: Alignment.center,
                          children: [
                            Visibility(
                              visible: !loading,
                              child: Align(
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

                                        var result = await checkConnectivity();

                                        if (result) {
                                          _changePassword();
                                        } else {
                                          ScaffoldMessenger.of(context).showSnackBar(
                                            SnackBar(
                                              content: Text(
                                                AppColors.connectError,
                                                textAlign: TextAlign.center,
                                                style: const TextStyle(
                                                  color: Colors.white,
                                                ),
                                              ),
                                              duration: const Duration(
                                                seconds: 1,
                                              ),
                                            ),
                                          );
                                        }
                                      } else {
                                        setState(() {});
                                      }
                                    },
                                    title: "      SUBMIT",
                                  ),
                                ),
                              ),
                            ),
                            loading ? loadingProgressbar() : Container(color: Colors.transparent),
                          ],
                        ),
                        const SizedBox(
                          height: 10,
                        )
                      ],
                    ),
                  ],
                ),
              ),
            )
          ],
        ),
      ),
    );
  }

  late Future<BaseModel> objChangePass;
  _changePassword() async {
    setState(() {
      loading = true;
    });
    try {
      SharedPreferences prefs = await SharedPreferences.getInstance();
      String user_id = prefs.getString('userid')!;
      String url = AppColors.baseURL + "auth/v1/resetpassword";

      Map req = {paramUserMasterId: user_id, "password": oldPassword.text, "newpassword": password.text};
      objChangePass = Network().postBaseApiCall(url, jsonEncode(req));
      await objChangePass.then((value) async {
        if (value.status == 200) {
          await customToast(value.message!);
          await LogoutService.performLogout(context);
        } else if (value.status == sessionTimeout) {
          setState(() {
            loading = false;
          });
          SessionExpireAlert().show(context);
        } else {
          customToast(
            value.message!,
          );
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
      customToast('Having issue while login!');
    }
  }
}
