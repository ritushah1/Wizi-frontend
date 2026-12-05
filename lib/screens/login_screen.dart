import 'dart:convert';
import 'dart:io';
import 'package:firebase_core/firebase_core.dart';
import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:geolocator/geolocator.dart';
import 'package:provider/provider.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:hrms/base/app_colors.dart';
import 'package:hrms/base/constants.dart';
import 'package:hrms/custom_widgets/misc/custom_appbar.dart';
import 'package:hrms/provider/permission/permission_provider.dart';
import 'package:hrms/screens/misc/auth_password_reset/forgot_password_screen.dart';
import 'package:hrms/screens/home_screen.dart';
import 'package:hrms/screens/misc/reset_password_screen.dart';
import '../base/common_methods.dart';
import '../utils/device_identifier.dart';
import '../base/req_constants.dart';
import '../base/session_expire_alert.dart';
import '../custom_widgets/misc/custom_button.dart';
import '../main.dart';
import '../models/auth/login_model.dart';
import '../models/auth/multi_company_login_model.dart';
import '../network/network.dart';
import '../responsive_ui/responsive_ui.dart';
import 'misc/company_selection_screen.dart';
import 'misc/verify_two_factor_auth_screen.dart';

class LogInScreen extends StatefulWidget {
  const LogInScreen({Key? key}) : super(key: key);

  @override
  State<LogInScreen> createState() => _LogInScreenState();
}

class _LogInScreenState extends State<LogInScreen> {
  TextEditingController mobile = TextEditingController();
  TextEditingController password = TextEditingController();
  TextEditingController companyCode = TextEditingController();
  TextEditingController employeeCode = TextEditingController();

  final GlobalKey<FormState> _formKey = GlobalKey<FormState>();
  final _scaffoldKey = GlobalKey<ScaffoldState>();
  bool loading = false;
  bool pwdHide = true;
  bool isEmployeeCodeLogin = false;
  String? _deviceId, userid;
  String? errorMessage;

  @override
  void dispose() {
    mobile.removeListener(_clearError);
    password.removeListener(_clearError);
    companyCode.removeListener(_clearError);
    employeeCode.removeListener(_clearError);
    mobile.dispose();
    password.dispose();
    companyCode.dispose();
    employeeCode.dispose();
    super.dispose();
  }

  @override
  void initState() {
    super.initState();
    initPlatformState();

    // Add listeners to clear error message when user types
    mobile.addListener(_clearError);
    password.addListener(_clearError);
    companyCode.addListener(_clearError);
    employeeCode.addListener(_clearError);
  }

  void _clearError() {
    if (errorMessage != null) {
      setState(() {
        errorMessage = null;
      });
    }
  }

  Future<LogInModel>? loginObj;
  final FirebaseMessaging _firebaseMessaging = FirebaseMessaging.instance;

  _loginUser() async {
    FocusScope.of(context).unfocus();
    setState(() {
      loading = true;
    });
    SharedPreferences prefs = await SharedPreferences.getInstance();
    try {
      await _firebaseMessaging.getToken().then((token) async {
        await prefs.setString('refreshToken', token ?? "");
        // debugPrint('LoginFirebaseToken: $token');
      });
    } on FirebaseException catch (e) {
      print("FirebaseTOken error => $e");
    } catch (e) {
      print("FirebaseToken error => $e");
    }
    try {
      String firebaseToken = prefs.getString('refreshToken') ?? "";

      String url = AppColors.baseURL + loginUrl;

      bool serviceEnabled = await Geolocator.isLocationServiceEnabled();
      LocationPermission permission = await Geolocator.checkPermission();
      String lat = 'not found';
      String long = 'not found';
      String address = "Address Not Found";
      double? accuracy;

      if (serviceEnabled && permission != LocationPermission.denied) {
        Position? position;

        try {
          position = await Geolocator.getCurrentPosition(
            desiredAccuracy: LocationAccuracy.high,
          );
        } catch (e) {
          print('Error getting location: $e');
        }

        if (position != null) {
          lat = position.latitude.toString();
          long = position.longitude.toString();
          address = await getAddressFromLatLong(position.latitude, position.longitude);
          accuracy = position?.accuracy != null ? double.parse(position.accuracy!.toStringAsFixed(1)) : null;
        }
      }

      var deviceName = await getDeviceName();
      var currentDateAndTime = DateTime.now();
      var batteryLevel = await getBatteryPercentLevel();
      String user_id = prefs.getString('userid') ?? '';
      String batteryOptimization = await getBatteryOptimizationStatus();
      String batterySaver = await getBatterySaverStatus();

      Map<String, dynamic> logMap = {
        "type": 'login',
        paramUserMasterId: user_id,
        'createBy': user_id,
        "Track_datetime": currentDateAndTime.toString(),
        'Address': address,
        'Gps': 'on',
        'Mobile_name': deviceName,
        'Wifi': 'on',
        'Battery': batteryLevel,
        "Lattitude": lat.toString(),
        "Longitude": long.toString(),
        'createByIp': "121212",
        'geofence': null,
        "accuracy": accuracy,
        "batteryOptimization": batteryOptimization,
        "batterySaver": batterySaver,
      };

      Map req = isEmployeeCodeLogin
          ? {
              "password": password.text.trim(),
              "isLoginWithEmployeeCode": true,
              "companyCode": companyCode.text.trim(),
              "employeeCode": employeeCode.text.trim(),
              "firebaseToken": firebaseToken,
              "uniqueID": _deviceId,
              "tracking": logMap
            }
          : {
              "phone": mobile.text.trim(),
              "password": password.text.trim(),
              "firebaseToken": firebaseToken,
              "uniqueID": _deviceId,
              "tracking": logMap
            };

      debugPrint('Login Page Request: ${jsonEncode(req)}');

      loginObj = Network().logIn(url, jsonEncode(req));

      await loginObj?.then((response) async {
        if (response.status == 200) {
          // Check for multi-company user via JWT decode
          final jwtToken = response.data?.token ?? '';
          if (_isTwoFactorToken(jwtToken)) {
            setState(() => loading = false);
            Navigator.push(
              context,
              MaterialPageRoute(
                builder: (_) => VerifyTwoFactorAuthScreen(
                  tempToken: jwtToken,
                  firebaseToken: firebaseToken,
                  uniqueID: _deviceId,
                  tracking: logMap,
                ),
              ),
            );
            return;
          }

          if (_isMultiCompanyToken(jwtToken)) {
            final companies = _decodeMultiCompanyToken(jwtToken);
            setState(() => loading = false);
            if (companies != null && companies.isNotEmpty) {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (_) => CompanySelectionScreen(
                    companies: companies,
                    tempToken: jwtToken,
                    firebaseToken: firebaseToken,
                    uniqueID: _deviceId,
                    tracking: logMap,
                  ),
                ),
              );
              return;
            }
          }

          String fname, mname, lname, mnumber, emailId, auth_token;
          int CompanyId;
          userid = response.data!.userid.toString();
          fname = response.data!.firstname!;
          mname = response.data!.middlename ?? '';
          lname = response.data!.lastname!;
          mnumber = response.data!.userNumber!;
          emailId = (response.data!.email == null) ? "" : response.data!.email!;
          CompanyId = response.data!.companyid!;
          auth_token = response.data!.token!;
          await prefs.setString('userid', userid!);
          await prefs.setInt('companyId', CompanyId);
          await prefs.setString('auth_token', auth_token);
          await prefs.setString('user_fname', fname);
          await prefs.setString('user_mname', mname);
          await prefs.setString('user_lname', lname);
          await prefs.setString('useremail', emailId);
          await prefs.setString('userphone', mnumber);

          if (response.data?.resetpassword == 1) {
            Navigator.push(
              context,
              MaterialPageRoute(
                builder: (context) => ResetPasswordScreen(),
              ),
            );
          } else {
            SharedPreferences prefs = await SharedPreferences.getInstance();
            await prefs.setBool('userlogin', true);
            await prefs.setBool(isFirstLaunch, true);
            var provider = Provider.of<PermissionProvider>(context, listen: false);
            await provider.checkPermissionFromLogin(response.permission);
            Navigator.pushReplacement(
              context,
              MaterialPageRoute(
                builder: (context) => const HomeScreen(
                  navIndex: 0,
                ),
              ),
            );
          }
        } else if (response.status == sessionTimeout) {
          setState(() {
            loading = false;
          });
          SessionExpireAlert().show(context);
        } else {
          setState(() {
            errorMessage = response.message;
            loading = false;
          });
        }
        setState(() {
          loading = false;
        });
      });
    } on SocketException {
      setState(() {
        errorMessage = AppColors.serverError;
        loading = false;
      });
    } catch (e) {
      if (mounted)
        setState(() {
          errorMessage = 'Having issue while login!';
          loading = false;
        });
      debugPrint(e.toString());
    }
  }

  /// Decodes the JWT payload and checks for isTwoFactorEnabled flag.
  bool _isTwoFactorToken(String token) {
    try {
      final parts = token.split('.');
      if (parts.length != 3) return false;
      final payload = parts[1];
      final normalized = base64Url.normalize(payload);
      final decoded = utf8.decode(base64Url.decode(normalized));
      final json = jsonDecode(decoded) as Map<String, dynamic>;
      final inner = json['token'] as Map<String, dynamic>?;
      return inner?['isTwoFactorEnabled'] == true;
    } catch (_) {
      return false;
    }
  }

  /// Decodes the JWT payload and checks for multiCompanyUser flag.
  bool _isMultiCompanyToken(String token) {
    try {
      final parts = token.split('.');
      if (parts.length != 3) return false;
      final payload = parts[1];
      final normalized = base64Url.normalize(payload);
      final decoded = utf8.decode(base64Url.decode(normalized));
      final json = jsonDecode(decoded) as Map<String, dynamic>;
      final inner = json['token'] as Map<String, dynamic>?;
      return inner?['multiCompanyUser'] == true;
    } catch (_) {
      return false;
    }
  }

  /// Decodes the JWT and returns the list of companies.
  List<MultiCompanyItem>? _decodeMultiCompanyToken(String token) {
    try {
      final parts = token.split('.');
      if (parts.length != 3) return null;
      final payload = parts[1];
      final normalized = base64Url.normalize(payload);
      final decoded = utf8.decode(base64Url.decode(normalized));
      final json = jsonDecode(decoded) as Map<String, dynamic>;
      final inner = json['token'] as Map<String, dynamic>?;
      if (inner == null) return null;
      final tokenData = MultiCompanyTokenData.fromJson(inner);
      return tokenData.companies;
    } catch (_) {
      return null;
    }
  }

  Future<void> initPlatformState() async {
    String deviceId = await DeviceIdentifier.getUniqueDeviceId();

    if (!mounted) return;

    setState(() {
      _deviceId = deviceId;
    });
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
                  Form(
                    key: _formKey,
                    autovalidateMode: AutovalidateMode.onUserInteraction,
                    child: Container(
                      padding: EdgeInsets.symmetric(vertical: 0.12 * responsiveUi().adjustHeight(height)),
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
                            padding: EdgeInsets.all(0.01 * responsiveUi().adjustHeight(height)),
                            child: Text(
                              "Log in now to begin an amazing journey",
                              style: setHomePunchInPunchOut(context),
                            ),
                          ),
                          Padding(
                            padding: EdgeInsets.symmetric(
                              vertical: 0.015 * responsiveUi().adjustHeight(height),
                              horizontal: 0.05 * responsiveUi().adjustWidth(width),
                            ),
                            child: ConstrainedBox(
                              constraints: BoxConstraints(maxWidth: 1.4 * responsiveUi().adjustWidth(width)),
                              child: Card(
                                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(25)),
                                elevation: 12.0,
                                child: Padding(
                                  padding: const EdgeInsets.all(20.0),
                                  child: Column(
                                    children: [
                                      // Modern Tab Switcher inside the card
                                      Row(
                                        children: [
                                          _buildLoginTab("Mobile", !isEmployeeCodeLogin),
                                          _buildLoginTab("Employee Code", isEmployeeCodeLogin),
                                        ],
                                      ),
                                      const SizedBox(height: 40),
                                      // Dynamic Input Section
                                      AnimatedSwitcher(
                                        duration: const Duration(milliseconds: 200),
                                        child: isEmployeeCodeLogin
                                            ? _buildEmployeeSection(context, height, width)
                                            : _buildMobileSection(context, height, width),
                                      ),

                                      SizedBox(height: 0.02 * responsiveUi().adjustHeight(height)),

                                      // Password Field
                                      _buildModernField(
                                        controller: password,
                                        label: "Password",
                                        icon: Icons.lock_outline,
                                        context: context,
                                        height: height,
                                        width: width,
                                        obscure: pwdHide,
                                        suffix: IconButton(
                                          icon: Icon(pwdHide ? Icons.visibility_off : Icons.visibility,
                                              color: Colors.grey),
                                          onPressed: () => setState(() => pwdHide = !pwdHide),
                                        ),
                                      ),

                                      // Forgot Password Link
                                      Align(
                                        alignment: Alignment.centerRight,
                                        child: TextButton(
                                          onPressed: () => Navigator.push(
                                            context,
                                            MaterialPageRoute(builder: (context) => const ForgotPasswordScreen()),
                                          ),
                                          child: Text('Forgot Password?', style: setTeamTextStyle(context)),
                                        ),
                                      ),

                                      const SizedBox(height: 10),

                                      // Error Message Display
                                      if (errorMessage != null)
                                        Container(
                                          margin: EdgeInsets.symmetric(
                                            horizontal: 0.04 * responsiveUi().adjustWidth(width),
                                            vertical: 0.01 * responsiveUi().adjustHeight(height),
                                          ),
                                          padding: EdgeInsets.all(8),
                                          decoration: BoxDecoration(
                                            color: Colors.red.shade50,
                                            borderRadius: BorderRadius.circular(10),
                                            border: Border.all(color: Colors.red.shade200),
                                          ),
                                          child: Row(
                                            crossAxisAlignment: CrossAxisAlignment.start,
                                            children: [
                                              Icon(Icons.error_outline, color: Colors.red.shade700, size: 20),
                                              SizedBox(width: 10),
                                              Expanded(
                                                child: Text(
                                                  errorMessage!,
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

                                      // Action Button
                                      CustomButton(
                                        onPressed: () async {
                                          FocusScope.of(context).unfocus();
                                          if (_formKey.currentState!.validate()) {
                                            _formKey.currentState!.save();
                                            if (await checkConnectivity()) {
                                              await _loginUser();
                                            } else {
                                              connectionToast(context);
                                            }
                                          }
                                        },
                                        title: "      LOG IN",
                                      ),
                                      SizedBox(height: 0.01 * responsiveUi().adjustHeight(height)),
                                    ],
                                  ),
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

// --- Card UI Helpers ---

  Widget _buildLoginTab(String label, bool active) {
    return Expanded(
      child: InkWell(
        onTap: () => setState(() {
          isEmployeeCodeLogin = label == "Employee Code";
          _formKey.currentState?.reset();
        }),
        child: Column(
          children: [
            Text(label,
                style: TextStyle(fontWeight: FontWeight.bold, color: active ? AppColors.primaryColor : Colors.grey)),
            const SizedBox(height: 4),
            AnimatedContainer(
              duration: const Duration(milliseconds: 200),
              height: 3,
              width: active ? 40 : 0,
              color: AppColors.primaryColor,
            )
          ],
        ),
      ),
    );
  }

  Widget _buildMobileSection(BuildContext context, double h, double w) {
    return _buildModernField(
      key: const ValueKey(1),
      controller: mobile,
      label: "Mobile Number",
      icon: Icons.phone_android,
      context: context,
      height: h,
      width: w,
      type: TextInputType.phone,
      validator: (arg) =>
          (arg!.isEmpty) ? 'Enter Mobile Number' : (arg.length != 10 ? 'Mobile number should be of 10 digits!' : null),
    );
  }

  Widget _buildEmployeeSection(BuildContext context, double h, double w) {
    return Column(
      key: const ValueKey(2),
      children: [
        _buildModernField(
          controller: companyCode,
          label: "Company Code",
          icon: Icons.business,
          context: context,
          height: h,
          width: w,
          validator: (arg) => (arg!.isEmpty)
              ? 'Enter Company Code'
              : (arg.length != 8 ? 'Company Code should be of 8 character!' : null),
        ),
        SizedBox(height: 0.02 * responsiveUi().adjustHeight(h)),
        _buildModernField(
          controller: employeeCode,
          label: "Employee Code",
          icon: Icons.person_2_outlined,
          context: context,
          height: h,
          width: w,
        ),
      ],
    );
  }

  Widget _buildModernField({
    required TextEditingController controller,
    required String label,
    required IconData icon,
    required BuildContext context,
    required double height,
    required double width,
    bool obscure = false,
    TextInputType type = TextInputType.text,
    Widget? suffix,
    String? Function(String?)? validator,
    Key? key,
  }) {
    return TextFormField(
      key: key,
      controller: controller,
      obscureText: obscure,
      keyboardType: type,
      style: setTitleStyle(context),
      decoration: InputDecoration(
        labelText: label,
        labelStyle: setTitleStyle(context),
        prefixIcon: Icon(icon, color: Colors.grey, size: 20),
        suffixIcon: suffix,
        filled: true,
        fillColor: Colors.grey.withOpacity(0.05),
        errorStyle: setErrorTextStyle(context),
        border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(15), borderSide: BorderSide(color: Colors.grey.shade300)),
        enabledBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(15), borderSide: BorderSide(color: Colors.grey.shade300)),
        focusedBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(15),
            borderSide: const BorderSide(color: AppColors.primaryColor, width: 1.5)),
      ),
      validator: validator ?? (val) => val!.isEmpty ? 'This field is required' : null,
    );
  }
}
