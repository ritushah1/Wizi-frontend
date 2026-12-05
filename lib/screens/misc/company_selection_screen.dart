import 'dart:convert';
import 'dart:io';
import 'package:flutter/material.dart';
import 'package:hrms/responsive_ui/responsive_ui.dart';
import 'package:provider/provider.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:hrms/base/app_colors.dart';
import 'package:hrms/base/constants.dart';
import 'package:hrms/custom_widgets/misc/custom_appbar.dart';
import 'package:hrms/models/auth/multi_company_login_model.dart';
import 'package:hrms/network/network.dart';
import 'package:hrms/provider/permission/permission_provider.dart';
import 'package:hrms/screens/home_screen.dart';
import 'package:hrms/screens/misc/reset_password_screen.dart';
import 'verify_two_factor_auth_screen.dart';

class CompanySelectionScreen extends StatefulWidget {
  final List<MultiCompanyItem> companies;
  final String tempToken;
  final String? firebaseToken;
  final String? uniqueID;
  final Map<String, dynamic>? tracking;

  const CompanySelectionScreen({
    Key? key,
    required this.companies,
    required this.tempToken,
    this.firebaseToken,
    this.uniqueID,
    this.tracking,
  }) : super(key: key);

  @override
  State<CompanySelectionScreen> createState() => _CompanySelectionScreenState();
}

class _CompanySelectionScreenState extends State<CompanySelectionScreen> with SingleTickerProviderStateMixin {
  int? _selectedIndex;
  bool _loading = false;
  String? _errorMessage;
  late AnimationController _animationController;
  late Animation<double> _fadeAnimation;
  final ScrollController _scrollController = ScrollController();

  @override
  void initState() {
    super.initState();
    _animationController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 600),
    );
    _fadeAnimation = CurvedAnimation(parent: _animationController, curve: Curves.easeOut);
    _animationController.forward();
  }

  @override
  void dispose() {
    _animationController.dispose();
    _scrollController.dispose();
    super.dispose();
  }

  Future<void> _loginToCompany() async {
    FocusScope.of(context).unfocus();
    if (_selectedIndex == null) return;
    final company = widget.companies[_selectedIndex!];

    setState(() {
      _loading = true;
      _errorMessage = null;
    });

    try {
      final url = AppColors.baseURL + multiUserLoginUrl;
      Map req = {
        'companyMasterID': company.companyMasterID,
        'firebaseToken': widget.firebaseToken,
        'uniqueID': widget.uniqueID,
        'tracking': widget.tracking,
      };
      final response = await Network().multiUserLogin(url, jsonEncode(req), widget.tempToken);

      if (response.status == 200 && response.data != null) {
        final data = response.data!;
        final newToken = data.token ?? '';
        if (_isTwoFactorToken(newToken)) {
          setState(() => _loading = false);
          Navigator.push(
            context,
            MaterialPageRoute(
              builder: (_) => VerifyTwoFactorAuthScreen(
                tempToken: newToken,
                firebaseToken: widget.firebaseToken,
                uniqueID: widget.uniqueID,
                tracking: widget.tracking,
              ),
            ),
          );
          return;
        }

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
          _errorMessage = response.message ?? 'Login failed. Please try again.';
          _loading = false;
        });
      }
    } on SocketException {
      setState(() {
        _errorMessage = AppColors.serverError;
        _loading = false;
      });
    } catch (e) {
      setState(() {
        _errorMessage = 'Something went wrong. Please try again.';
        _loading = false;
      });
      debugPrint(e.toString());
    }
  }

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

  @override
  Widget build(BuildContext context) {
    double height = MediaQuery.of(context).size.height;
    double width = MediaQuery.of(context).size.width;

    return WillPopScope(
      onWillPop: () async => !_loading,
      child: Scaffold(
        backgroundColor: AppColors.primaryColor,
        body: SingleChildScrollView(
          child: Column(
            children: [
              Stack(
                children: [
                  ClipPath(
                    clipper: CurvedBottomClipper(),
                    child: Container(
                      height: 0.5 * height,
                      color: Colors.white,
                    ),
                  ),
                  FadeTransition(
                    opacity: _fadeAnimation,
                    child: Padding(
                      padding: EdgeInsets.symmetric(vertical: 0.08 * height),
                      child: Column(
                        children: [
                          Padding(
                            padding: const EdgeInsets.symmetric(horizontal: 20.0),
                            child: Row(
                              children: [
                                InkWell(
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
                              ],
                            ),
                          ),
                          Image.asset(
                            'assets/images/login_icon.png',
                            width: 0.65 * width,
                          ),
                          Padding(
                            padding: EdgeInsets.all(0.01 * height),
                            child: Text(
                              "Select company to continue",
                              style: setHomePunchInPunchOut(context),
                            ),
                          ),
                          Padding(
                            padding: EdgeInsets.symmetric(
                              horizontal: 0.05 * width,
                            ),
                            child: ConstrainedBox(
                              constraints: BoxConstraints(maxWidth: 1.4 * width),
                              child: Card(
                                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(25)),
                                elevation: 12.0,
                                child: Padding(
                                  padding: const EdgeInsets.all(20.0),
                                  child: Column(
                                    children: [
                                      Scrollbar(
                                        controller: _scrollController,
                                        thumbVisibility: true,
                                        child: ConstrainedBox(
                                          constraints: BoxConstraints(
                                            maxHeight: 0.3 * height,
                                          ),
                                          child: ListView.builder(
                                            controller: _scrollController,
                                            shrinkWrap: true,
                                            physics: const ClampingScrollPhysics(),
                                            padding: const EdgeInsets.only(right: 8.0),
                                            itemCount: widget.companies.length,
                                            itemBuilder: (_, i) => _CompanyCard(
                                              company: widget.companies[i],
                                              isSelected: _selectedIndex == i,
                                              index: i,
                                              onTap: () => setState(() => _selectedIndex = i),
                                            ),
                                          ),
                                        ),
                                      ),
                                      if (_errorMessage != null)
                                        Container(
                                          margin: const EdgeInsets.only(top: 12),
                                          padding: const EdgeInsets.all(10),
                                          decoration: BoxDecoration(
                                            color: Colors.red.shade50,
                                            borderRadius: BorderRadius.circular(10),
                                            border: Border.all(color: Colors.red.shade200),
                                          ),
                                          child: Row(
                                            children: [
                                              Icon(Icons.error_outline, color: Colors.red.shade700, size: 18),
                                              const SizedBox(width: 8),
                                              Expanded(
                                                child: Text(
                                                  _errorMessage!,
                                                  style: TextStyle(color: Colors.red.shade700, fontSize: 12.5),
                                                ),
                                              ),
                                            ],
                                          ),
                                        ),
                                      const SizedBox(height: 20),
                                      AnimatedOpacity(
                                        opacity: _selectedIndex != null ? 1.0 : 0.5,
                                        duration: const Duration(milliseconds: 200),
                                        child: SizedBox(
                                          width: double.infinity,
                                          height: 52,
                                          child: ElevatedButton(
                                            onPressed: _selectedIndex != null && !_loading ? _loginToCompany : null,
                                            style: ElevatedButton.styleFrom(
                                              backgroundColor: AppColors.primaryColor,
                                              disabledBackgroundColor: AppColors.primaryColor.withOpacity(0.5),
                                              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
                                              elevation: 0,
                                            ),
                                            child: Text(
                                              _selectedIndex != null ? 'Login to this company' : 'Select a Company',
                                              style: const TextStyle(
                                                color: Colors.white,
                                                fontWeight: FontWeight.bold,
                                                fontSize: 15,
                                              ),
                                              overflow: TextOverflow.ellipsis,
                                            ),
                                          ),
                                        ),
                                      ),
                                      const SizedBox(height: 12),
                                      GestureDetector(
                                        onTap: _loading ? null : () => Navigator.pop(context),
                                        child: Row(
                                          mainAxisAlignment: MainAxisAlignment.center,
                                          children: [
                                            Text(
                                              'Not you? ',
                                              style: TextStyle(fontSize: 13, color: Colors.grey.shade600),
                                            ),
                                            Text(
                                              'Switch Account',
                                              style: TextStyle(
                                                fontSize: 13,
                                                color: AppColors.primaryColor,
                                                fontWeight: FontWeight.w600,
                                              ),
                                            ),
                                          ],
                                        ),
                                      ),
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
                  if (_loading)
                    Positioned.fill(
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

class _CompanyCard extends StatelessWidget {
  final MultiCompanyItem company;
  final bool isSelected;
  final int index;
  final VoidCallback onTap;

  const _CompanyCard({
    required this.company,
    required this.isSelected,
    required this.index,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 220),
        margin: const EdgeInsets.only(bottom: 14),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(20),
          border: Border.all(
            color: isSelected ? AppColors.primaryColor : Colors.grey.shade200,
            width: 2,
          ),
          boxShadow: [
            BoxShadow(
              color: isSelected ? AppColors.primaryColor.withOpacity(0.15) : Colors.black.withOpacity(0.02),
              blurRadius: isSelected ? 12 : 6,
              offset: const Offset(0, 3),
            ),
          ],
        ),
        child: Padding(
          padding: const EdgeInsets.all(12),
          child: Row(
            children: [
              _buildLogo(),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      company.companyName ?? 'Company',
                      style: const TextStyle(
                        fontWeight: FontWeight.w700,
                        fontSize: 13.5,
                        color: Color(0xFF1A1A2E),
                        height: 1.3,
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(width: 8),
              AnimatedContainer(
                duration: const Duration(milliseconds: 220),
                width: 20,
                height: 20,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color: isSelected ? AppColors.primaryColor : Colors.transparent,
                  border: Border.all(
                    color: isSelected ? AppColors.primaryColor : Colors.grey.shade300,
                    width: 2,
                  ),
                ),
                child: isSelected ? const Icon(Icons.check, color: Colors.white, size: 12) : const SizedBox.shrink(),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildLogo() {
    final logoUrl = company.companyLogo != null && company.companyLogo!.isNotEmpty
        ? '${AppColors.baseURL}uploads/company/logo/${company.companyLogo}'
        : null;

    return Container(
      width: 48,
      height: 48,
      decoration: BoxDecoration(
        color: const Color(0xFFF0F4FF),
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: const Color(0xFFE0E7FF), width: 1),
      ),
      clipBehavior: Clip.antiAlias,
      child: logoUrl != null
          ? Image.network(
              logoUrl,
              fit: BoxFit.cover,
              errorBuilder: (_, __, ___) => _fallbackIcon(),
              loadingBuilder: (_, child, progress) => progress == null ? child : _fallbackIcon(),
            )
          : _fallbackIcon(),
    );
  }

  Widget _fallbackIcon() {
    return Center(
      child: Text(
        (company.companyName?.isNotEmpty == true) ? company.companyName![0] : 'C',
        style: TextStyle(
          fontSize: 18,
          fontWeight: FontWeight.bold,
          color: AppColors.primaryColor,
        ),
      ),
    );
  }
}
