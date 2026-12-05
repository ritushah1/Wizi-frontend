import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:pinput/pinput.dart';
import 'package:hrms/base/app_colors.dart';
import 'package:hrms/base/constants.dart';
import 'package:hrms/base/common_methods.dart';
import 'package:hrms/main.dart';
import 'package:hrms/network/network.dart';
import 'package:hrms/responsive_ui/responsive_ui.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:provider/provider.dart';
import 'package:hrms/provider/permission/permission_provider.dart';
import 'package:hrms/screens/home_screen.dart';
import 'package:hrms/screens/misc/reset_password_screen.dart';
import 'package:hrms/custom_widgets/misc/custom_appbar.dart';

class VerifyTwoFactorAuthScreen extends StatefulWidget {
  final String tempToken;
  final String? firebaseToken;
  final String? uniqueID;
  final Map<String, dynamic>? tracking;

  const VerifyTwoFactorAuthScreen({
    Key? key,
    required this.tempToken,
    this.firebaseToken,
    this.uniqueID,
    this.tracking,
  }) : super(key: key);

  @override
  State<VerifyTwoFactorAuthScreen> createState() => _VerifyTwoFactorAuthScreenState();
}

class _VerifyTwoFactorAuthScreenState extends State<VerifyTwoFactorAuthScreen> {
  final _formKey = GlobalKey<FormState>();
  final TextEditingController _otpController = TextEditingController();

  bool _loading = false;
  bool _isEmailAuthSelected = false;
  String? _errorMessage;
  String? _successMessage;

  @override
  void dispose() {
    _otpController.dispose();
    super.dispose();
  }

  Future<void> _sendEmailOtp() async {
    var isConnected = await checkConnectivity();
    if (!isConnected) {
      connectionToast(context);
      return;
    }

    setState(() {
      _loading = true;
      _errorMessage = null;
      _successMessage = null;
    });

    try {
      final url = AppColors.baseURL + sendForgotTwoFactorAuthOtpUrl;
      final response = await Network().sendForgotTwoFactorAuthOtp(url, jsonEncode({}), widget.tempToken);

      if (response.status == 200) {
        setState(() {
          _isEmailAuthSelected = true;
          _successMessage = response.message ?? "Two Factor Recovery code sent to your email.";
          _otpController.clear();
        });
        customToast(_successMessage!);
      } else {
        setState(() {
          _errorMessage = response.message ?? "Failed to send code to email.";
        });
        customToast(_errorMessage!);
      }
    } catch (e) {
      setState(() {
        _errorMessage = "Something went wrong. Please try again.";
      });
      debugPrint("Error sending email OTP: $e");
    } finally {
      setState(() {
        _loading = false;
      });
    }
  }

  Future<void> _verifyOtp() async {
    FocusScope.of(context).unfocus();
    if (_formKey.currentState == null || !_formKey.currentState!.validate()) {
      return;
    }

    var isConnected = await checkConnectivity();
    if (!isConnected) {
      connectionToast(context);
      return;
    }

    setState(() {
      _loading = true;
      _errorMessage = null;
      _successMessage = null;
    });

    try {
      final url = AppColors.baseURL + mobileLoginTwoFactorAuthUrl;
      Map req = {
        "mfaCode": _otpController.text.trim(),
        "isVerifyEmailAuth": _isEmailAuthSelected,
        "firebaseToken": widget.firebaseToken,
        "uniqueID": widget.uniqueID,
        "tracking": widget.tracking,
      };

      final response = await Network().mobileLoginTwoFactorAuth(url, jsonEncode(req), widget.tempToken);

      if (response.status == 200 && response.data != null) {
        final data = response.data!;
        final prefs = await SharedPreferences.getInstance();

        await prefs.setString('userid', data.userid!.toString());
        await prefs.setInt('companyId', data.companyid!);
        await prefs.setString('auth_token', data.token!);
        await prefs.setString('userphone', data.userNumber!);
        await prefs.setString('useremail', data.email == null ? "" : data.email!);
        await prefs.setString('user_fname', data.firstname ?? '');
        await prefs.setString('user_mname', data.middlename ?? '');
        await prefs.setString('user_lname', data.lastname ?? '');

        if (data.resetpassword == 1) {
          Navigator.pushReplacement(
            context,
            MaterialPageRoute(builder: (_) => ResetPasswordScreen()),
          );
        } else {
          await prefs.setBool('userlogin', true);
          await prefs.setBool(isFirstLaunch, true);
          final provider = Provider.of<PermissionProvider>(context, listen: false);
          await provider.checkPermissionFromLogin(response.permission);
          Navigator.pushReplacement(
            context,
            MaterialPageRoute(builder: (_) => const HomeScreen(navIndex: 0)),
          );
        }
      } else {
        setState(() {
          _errorMessage = response.message ?? "Verification failed.";
        });
        customToast(_errorMessage!);
      }
    } catch (e) {
      setState(() {
        _errorMessage = "Verification failed. Please try again.";
      });
      debugPrint("Error verifying OTP: $e");
    } finally {
      setState(() {
        _loading = false;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    var height = MediaQuery.of(context).size.height;
    var width = MediaQuery.of(context).size.width;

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
                            _isEmailAuthSelected
                                ? "Verify via Registered Email"
                                : "Verify via Authenticator App",
                            textAlign: TextAlign.center,
                            style: setSubTitleStyle(context).copyWith(
                              fontWeight: FontWeight.w500,
                            ),
                          ),
                        ),
                        SizedBox(height: height * 0.04),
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
                              child: Column(
                                children: [
                                  Padding(
                                    padding: EdgeInsets.symmetric(
                                      vertical: 0.015 * responsiveUi().adjustHeight(height),
                                    ),
                                    child: Text(
                                      "Enter 6-Digit Code",
                                      style: setChangePasswordTitleStyle(context),
                                    ),
                                  ),
                                  Text(
                                    _isEmailAuthSelected
                                        ? "Enter the code sent to your registered email."
                                        : "Enter the code from your authenticator app.",
                                    style: setSubTitleStyle(context).copyWith(
                                      color: Colors.grey.shade600,
                                      fontSize: 12,
                                    ),
                                    textAlign: TextAlign.center,
                                  ),
                                  SizedBox(height: height * 0.03),
                                  Padding(
                                    padding: const EdgeInsets.symmetric(horizontal: 16.0),
                                    child: Pinput(
                                      controller: _otpController,
                                      length: 6,
                                      mainAxisAlignment: MainAxisAlignment.center,
                                      hapticFeedbackType: HapticFeedbackType.mediumImpact,
                                      closeKeyboardWhenCompleted: false,
                                      onChanged: (val) {
                                        if (_errorMessage != null) {
                                          setState(() => _errorMessage = null);
                                        }
                                      },
                                      validator: (value) {
                                        if (value == null || value.isEmpty) {
                                          return "Please enter code";
                                        }
                                        if (value.length < 6) {
                                          return "Code must be 6 digits";
                                        }
                                        return null;
                                      },
                                    ),
                                  ),
                                  if (_errorMessage != null) ...[
                                    const SizedBox(height: 16),
                                    Container(
                                      margin: EdgeInsets.symmetric(
                                        horizontal: 0.04 * responsiveUi().adjustWidth(width),
                                        vertical: 0.01 * responsiveUi().adjustHeight(height),
                                      ),
                                      padding: const EdgeInsets.all(8),
                                      decoration: BoxDecoration(
                                        color: Colors.red.shade50,
                                        borderRadius: BorderRadius.circular(10),
                                        border: Border.all(color: Colors.red.shade200),
                                      ),
                                      child: Row(
                                        crossAxisAlignment: CrossAxisAlignment.start,
                                        children: [
                                          Icon(Icons.error_outline, color: Colors.red.shade700, size: 20),
                                          const SizedBox(width: 10),
                                          Expanded(
                                            child: Text(
                                              _errorMessage!,
                                              maxLines: 3,
                                              overflow: TextOverflow.ellipsis,
                                              style: TextStyle(
                                                color: Colors.red.shade700,
                                                fontSize: 12,
                                              ),
                                            ),
                                          ),
                                        ],
                                      ),
                                    ),
                                  ],
                                  if (_successMessage != null) ...[
                                    const SizedBox(height: 16),
                                    Text(
                                      _successMessage!,
                                      style: setLeaveApplicationTextStyle(context, const Color(0xFF4FA365)),
                                      textAlign: TextAlign.center,
                                    ),
                                  ],
                                  Padding(
                                    padding: EdgeInsets.symmetric(
                                      horizontal: width * 0.1,
                                      vertical: height * 0.03,
                                    ),
                                    child: ElevatedButton(
                                      style: ElevatedButton.styleFrom(
                                        backgroundColor: AppColors.primaryColor,
                                        minimumSize: const Size.fromHeight(52),
                                        shape: RoundedRectangleBorder(
                                          borderRadius: BorderRadius.circular(14),
                                        ),
                                      ),
                                      onPressed: _loading ? null : _verifyOtp,
                                      child: _loading
                                          ? const CircularProgressIndicator(color: Colors.white)
                                          : Text(
                                              "Verify",
                                              style: setBiggerTitleStyle(context).copyWith(
                                                color: Colors.white,
                                                fontWeight: FontWeight.w600,
                                              ),
                                            ),
                                    ),
                                  ),
                                  GestureDetector(
                                    onTap: _loading
                                        ? null
                                        : () {
                                            if (_isEmailAuthSelected) {
                                              setState(() {
                                                _isEmailAuthSelected = false;
                                                _errorMessage = null;
                                                _successMessage = null;
                                                _otpController.clear();
                                              });
                                            } else {
                                              _sendEmailOtp();
                                            }
                                          },
                                    child: Text(
                                      _isEmailAuthSelected
                                          ? "Back to authenticator app"
                                          : "Send code to Registered Email",
                                      style: TextStyle(
                                        fontSize: 14,
                                        color: AppColors.primaryColor,
                                        fontWeight: FontWeight.w600,
                                        decoration: TextDecoration.underline,
                                      ),
                                      textAlign: TextAlign.center,
                                    ),
                                  ),
                                  const SizedBox(height: 25),
                                ],
                              ),
                            ),
                          ),
                        ),
                      ],
                    ),
                    Positioned(
                      top: 15,
                      left: 15,
                      child: InkWell(
                        onTap: _loading ? null : () => Navigator.pop(context),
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
