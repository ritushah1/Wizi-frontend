import 'dart:async';
import 'dart:convert';
import 'dart:io';


import 'package:cached_network_image/cached_network_image.dart';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:image_cropper/image_cropper.dart';
import 'package:image_picker/image_picker.dart';
import 'package:intl/intl.dart';
import 'package:provider/provider.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:skeletonizer/skeletonizer.dart';

import 'package:hrms/base/app_colors.dart';
import 'package:hrms/base/constants.dart';
import 'package:hrms/base/image_constants.dart';
import 'package:hrms/base/req_constants.dart';
import 'package:hrms/custom_widgets/custom_camera_screen.dart';
import 'package:hrms/custom_widgets/misc/custom_button.dart';
import 'package:hrms/custom_widgets/misc/user_image_alt.dart';
import 'package:hrms/custom_widgets/misc/no_internet_view.dart';
import 'package:hrms/main.dart';
import 'package:hrms/provider/permission/field_visibility_provider.dart';
import 'package:hrms/responsive_ui/responsive_ui.dart';
import '../../mixins/connectivity_mixin.dart';

import '../../base/common_methods.dart';
import '../../base/session_expire_alert.dart';
import '../../network/network.dart';
import '../../services/logout_service.dart';
import '../../models/getprofile_model.dart';

class ProfileScreen extends StatefulWidget {
  const ProfileScreen({super.key});

  @override
  State<ProfileScreen> createState() => _ProfileScreenState();
}

class _ProfileScreenState extends State<ProfileScreen> with ConnectivityMixin {
  static const String _profileCacheKey = 'profile_data';

  final ImagePicker _picker = ImagePicker();

  // Loading states
  UiState _state = UiState.initializing;
  bool _isUpdatingPhoto = false;
  bool _isLoggingOut = false;

  // Profile data
  File? _imageFile;
  String? _displayName;
  String? _designation;
  String? _companyName;
  String? _branchName;
  String? _department;
  String? _mobileNumber;
  String? _email;
  String? _dob;
  String? _employeeCode;
  String _address = "";
  String _profilePic = "";
  int _isPhotoLock = 0;
  bool _isPip = false;

  @override
  void initState() {
    super.initState();
    Network.currentPermission = "";
    _loadData();
  }

  @override
  Future<void> onConnectionRestored() async {
    _loadData();
  }

  Future<void> _loadData() async {
    if (!mounted) return;
    if (mounted && _displayName != null) {
      setState(() => _state = UiState.ready);
    } else {
      if (mounted) setState(() => _state = UiState.loading);
    }

    // 2️⃣ Refresh from network
    final hasConnection = await checkConnectivity();
    if (hasConnection) {
      try {
        if (_state == UiState.ready && mounted) {
          setState(() => _state = UiState.refreshing); // subtle refresh
        }

        await _loadProfileData(); // updates cache + UI
      } catch (e) {
        debugPrint('Refresh failed: $e');
      } finally {
        if (mounted) {
          // If we have data, go to ready. If not, go to empty.
          if (_displayName != null) {
            setState(() => _state = UiState.ready);
          } else {
            setState(() => _state = UiState.empty);
          }
        }
      }
    } else {
      if (_displayName == null && mounted) {
        setState(() => _state = UiState.empty);
      }
    }
  }

  Future<void> _updateProfilePic(File newImage) async {
    final hasConnection = await checkConnectivity();
    if (!hasConnection) {
      if (mounted) connectionToast(context);
      return;
    }

    if (!mounted) return;
    setState(() => _isUpdatingPhoto = true);

    try {
      String url = "${AppColors.baseURL}auth/v1/editprofile";
      final response = await Network().updateProfilePic(url, newImage.path);

      if (!mounted) return;

      if (response.status == 200) {
        setState(() => _imageFile = newImage);
        customToast(response.message ?? "Profile picture updated successfully");
        // Refresh profile data to get updated photo URL
        await _loadProfileData();
      } else if (response.status == sessionTimeout) {
        SessionExpireAlert().show(context);
      } else {
        customToast(response.message ?? 'Failed to update profile picture');
      }
    } catch (e) {
      debugPrint('Error updating profile pic: $e');
      if (mounted) customToast('Failed to update profile picture');
    } finally {
      if (mounted) setState(() => _isUpdatingPhoto = false);
    }
  }

  Future<void> _loadProfileData() async {
    try {
      final prefs = await SharedPreferences.getInstance();
      final userId = prefs.getString('userid');
      if (userId == null) {
        throw Exception('User ID not found');
      }

      final url = "${AppColors.baseURL}auth/v1/profile/$userId";
      final response = await Network().getProfileDetails(url: url);

      if (!mounted) return;

      if (response.status == 200 && response.data != null) {
        final data = response.data!;

        _displayName = data.name ?? "";
        _designation = data.designation ?? "";
        _department = data.department ?? "";
        _companyName = data.companyName;
        _branchName = data.branch;
        _mobileNumber = data.userNumber;
        _employeeCode = data.employeeCode ?? "";
        _email = data.email;
        _profilePic = data.profile ?? "";
        _isPhotoLock = data.isPhotoLock ?? 0;
        _isPip = data.isPIP ?? false;

        _dob = _formatDate(data.dob);
        _address = _formatAddress(data.address);
      } else if (response.status == sessionTimeout) {
        SessionExpireAlert().show(context);
      } else {
        customToast(response.message ?? 'Failed to load profile');
      }
    } on SocketException {
      if (mounted) customToast(AppColors.serverError);
    } catch (e) {
      debugPrint('Error loading profile: $e');
      // if (mounted) customToast('Error loading profile data');
    }
  }

  String _formatDate(String? dateStr) {
    if (dateStr == null || dateStr.isEmpty || dateStr == "-") return '';

    try {
      final date = DateTime.parse(dateStr);
      return DateFormat('dd-MM-yyyy').format(date);
    } catch (e) {
      return '';
    }
  }

  String _formatAddress(dynamic addressData) {
    if (addressData == null) return '';

    final parts = <String>[];
    if (addressData.houseNumber?.isNotEmpty == true) parts.add(addressData.houseNumber);
    if (addressData.houseName?.isNotEmpty == true) parts.add(addressData.houseName);
    if (addressData.landmark?.isNotEmpty == true) parts.add(addressData.landmark);
    if (addressData.area?.isNotEmpty == true) parts.add(addressData.area);
    if (addressData.city?.isNotEmpty == true) parts.add(addressData.city);
    if (addressData.zipcode != null) parts.add(addressData.zipcode.toString());

    return parts.join(', ');
  }

  Future<void> _callLogoutModel() async {
    if (!mounted) return;

    setState(() => _isLoggingOut = true);

    final hasConnection = await checkConnectivity();
    if (!hasConnection) {
      setState(() => _isLoggingOut = false);
      if (mounted) connectionToast(context);
      return;
    }

    try {
      final prefs = await SharedPreferences.getInstance();
      final userId = prefs.getString('userid') ?? '';
      final logoutApiUrl = AppColors.baseURL + logoutUrl;

      final request = {paramUserMasterId: userId};
      final response = await Network().postBaseApiCall(logoutApiUrl, jsonEncode(request), sendCurrentPermission: "");

      if (!mounted) return;

      if (response.status == 200) {
        if (mounted) {
          customToast(response.message ?? 'Logged out successfully');
          Navigator.pop(context); // Close loading dialog
          await LogoutService.performLogout(context);
        }
      } else if (response.status == sessionTimeout) {
        SessionExpireAlert().show(context);
      } else {
        _showErrorSnackBar(response.status.toString());
        Navigator.pop(context);
      }
    } on SocketException {
      _showErrorSnackBar('Check Your Internet Connection');
    } catch (e) {
      debugPrint('Logout error: $e');
      _showErrorSnackBar('Error occurred while logging out');
    } finally {
      if (mounted) setState(() => _isLoggingOut = false);
    }
  }

  void _showErrorSnackBar(String message) {
    if (!mounted) return;

    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(message, textAlign: TextAlign.center),
        duration: const Duration(seconds: 2),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final profileFields = Provider.of<ProfileFieldsProvider>(context);
    final size = MediaQuery.of(context).size;

    return WillPopScope(
      onWillPop: null,
      child: Scaffold(
        backgroundColor: const Color(0xffE0E0E0),
        body: SafeArea(
          child: SingleChildScrollView(
            child: Column(
              children: [
                _buildProfileCard(context, profileFields, size),
                _buildLogoutButton(size),
                SizedBox(height: size.height * 0.05),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildProfileCard(BuildContext context, ProfileFieldsProvider profileFields, Size size) {
    return Padding(
      padding: EdgeInsets.symmetric(
        horizontal: responsiveUi().adjustWidth(size.width) * 0.06,
        vertical: responsiveUi().adjustHeight(size.height) * 0.04,
      ),
      child: Stack(
        alignment: Alignment.topCenter,
        children: [
          _buildCardContent(context, profileFields, size),
          if (_displayName != null) _buildProfileImage(size),
        ],
      ),
    );
  }

  Widget _buildCardContent(BuildContext context, ProfileFieldsProvider profileFields, Size size) {
    return Padding(
      padding: EdgeInsets.only(top: size.width * 0.14),
      child: Container(
        width: responsiveUi().IncreaseWidth(size.width),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(15.0),
          color: Colors.white,
          boxShadow: const [
            BoxShadow(
              color: Colors.black26,
              blurRadius: 8.0,
              offset: Offset(0.0, 5.0),
            ),
          ],
        ),
        child: Builder(
          builder: (_) {
            switch (_state) {
              case UiState.initializing:
              case UiState.loading:
                return _buildLoadingIndicator(size);
              case UiState.empty:
                return _buildNoDataView(size);
              case UiState.ready:
              case UiState.refreshing:
                return Stack(
                  alignment: Alignment.topCenter,
                  children: [
                    _buildProfileContent(context, profileFields, size),
                  ],
                );
            }
          },
        ),
      ),
    );
  }

  Widget _buildLoadingIndicator(Size size) {
    return Container(
      color: Colors.transparent,
      height: size.height / 2,
      width: size.width,
      child: const Center(child: CircularProgressIndicator()),
    );
  }

  Widget _buildNoDataView(Size size) {
    return SizedBox(
      height: size.height / 2,
      width: size.width,
      child: GestureDetector(
        onTap: _loadData,
        child: const NoInternetView(),
      ),
    );
  }

  Widget _buildProfileContent(BuildContext context, ProfileFieldsProvider profileFields, Size size) {
    return SingleChildScrollView(
      child: Column(
        children: [
          SizedBox(height: responsiveUi().IncreaseHeight(size.height) * 0.07),
          _buildNameSection(context),
          _buildDesignationSection(context, profileFields),
          if (_isPip) ...[
            const SizedBox(height: 8),
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
              decoration: BoxDecoration(
                border: Border.all(color: Colors.red, width: 1),
                borderRadius: BorderRadius.circular(20),
              ),
              child: Text(
                "Under Performance Improvement",
                style: setGreySub2TitleStyle(context).copyWith(
                  color: Colors.red,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
          ],
          SizedBox(height: size.height * 0.03),
          _buildProfileDetails(context, profileFields, size),
        ],
      ),
    );
  }

  Widget _buildNameSection(BuildContext context) {
    return Column(
      children: [
        Text(
          _displayName ?? '',
          textAlign: TextAlign.center,
          style: setBigTitleStyle(context),
        ),
        if (_shouldShowEmployeeCode())
          GestureDetector(
            onLongPress: () => _copyToClipboard(_employeeCode ?? ''),
            child: Text(
              "( $_employeeCode )",
              textAlign: TextAlign.center,
              style: setTitleStyle(context),
            ),
          ),
      ],
    );
  }

  bool _shouldShowEmployeeCode() {
    return _employeeCode != null && _employeeCode != "-" && _employeeCode != "null" && _employeeCode!.trim().isNotEmpty;
  }

  Widget _buildDesignationSection(BuildContext context, ProfileFieldsProvider profileFields) {
    if (!profileFields.shouldShow(ProfileFieldKeys.designation) || _designation == "-") {
      return const SizedBox.shrink();
    }

    return Text(
      _designation ?? "",
      style: setHomePunchInPunchOut(context),
    );
  }

  Widget _buildProfileDetails(BuildContext context, ProfileFieldsProvider profileFields, Size size) {
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: size.height * 0.03),
      child: Column(
        children: [
          if (profileFields.shouldShow(ProfileFieldKeys.company))
            _buildProfileIcon(context, "assets/images/flat.png", _companyName ?? ""),
          if (profileFields.shouldShow(ProfileFieldKeys.branch))
            _buildProfileIcon(context, icBranch, _branchName ?? ""),
          if (profileFields.shouldShow(ProfileFieldKeys.department))
            _buildProfileIcon(context, "assets/images/teamwork.png", _department ?? ""),
          _buildProfileIcon(context, "assets/images/franchise.png", _address, maxLines: 3),
          if (profileFields.shouldShow(ProfileFieldKeys.contact))
            _buildProfileIcon(context, "assets/images/call_icon.png", _mobileNumber ?? ""),
          if (profileFields.shouldShow(ProfileFieldKeys.email))
            _buildProfileIcon(context, "assets/images/email.png", _email ?? ""),
          if (profileFields.shouldShow(ProfileFieldKeys.dob))
            _buildProfileIcon(context, "assets/images/dob_icon.png", _dob ?? ""),
          SizedBox(height: size.height * 0.03),
        ],
      ),
    );
  }

  Widget _buildProfileImage(Size size) {
    return Stack(
      clipBehavior: Clip.none,
      children: [
        Container(
          width: size.width * 0.25,
          height: size.width * 0.25,
          decoration: const BoxDecoration(
            shape: BoxShape.circle,
            boxShadow: [
              BoxShadow(
                color: Colors.black12,
                blurRadius: 8,
                offset: Offset(0, 4),
              ),
            ],
          ),
          child: _buildAvatarContent(size),
        ),
        _buildEditButton(size),
      ],
    );
  }

  Widget _buildAvatarContent(Size size) {
    if (_state == UiState.loading || _state == UiState.initializing) {
      return const Skeletonizer(child: Bone.circle(size: 48));
    }

    if (_imageFile != null) {
      return CircleAvatar(backgroundImage: FileImage(_imageFile!));
    }

    if (_profilePic.isEmpty) {
      return UserImageAlt(_displayName ?? "", size.width * 0.07);
    }

    return CachedNetworkImage(
      imageUrl: _profilePic,
      imageBuilder: (context, imageProvider) => CircleAvatar(
        backgroundImage: imageProvider,
      ),
      placeholder: (context, url) => const Skeletonizer(child: Bone.circle(size: 48)),
      errorWidget: (context, url, error) => UserImageAlt(_displayName ?? "", size.width * 0.07),
    );
  }

  Widget _buildEditButton(Size size) {
    return Positioned.fill(
      right: -5,
      bottom: 0,
      child: Align(
        alignment: Alignment.bottomRight,
        child: InkWell(
          onTap: () {
            if (_isPhotoLock != 1 && _state != UiState.loading && !_isUpdatingPhoto) {
              _showImagePickerDialog();
            }
          },
          child: Container(
            height: size.width * 0.08,
            width: size.width * 0.08,
            decoration: BoxDecoration(
              color: AppColors.primaryColor,
              shape: BoxShape.circle,
              border: Border.all(color: Colors.white, width: 2),
            ),
            child: _isUpdatingPhoto
                ? const SizedBox(
                    width: 16,
                    height: 16,
                    child: CircularProgressIndicator(
                      strokeWidth: 2,
                      valueColor: AlwaysStoppedAnimation<Color>(Colors.white),
                    ),
                  )
                : Icon(
                    _isPhotoLock == 1 ? Icons.lock : Icons.edit,
                    color: Colors.white,
                    size: responsiveUi().IncreaseWidth(size.width) * 0.030,
                  ),
          ),
        ),
      ),
    );
  }

  Widget _buildLogoutButton(Size size) {
    return CustomButton(
      title: "   LOGOUT",
      onPressed: (_state == UiState.loading || _isLoggingOut) ? () {} : _showLogoutDialog,
    );
  }

  Widget _buildProfileIcon(BuildContext context, String iconPath, String title, {int maxLines = 1}) {
    if (title == "null" || title.isEmpty || title == "-") {
      return const SizedBox.shrink();
    }

    final size = MediaQuery.of(context).size;

    return Padding(
      padding: EdgeInsets.symmetric(vertical: size.height * 0.01),
      child: Row(
        children: [
          Image.asset(
            iconPath,
            height: size.width * 0.06,
            width: size.width * 0.06,
          ),
          SizedBox(width: size.width * 0.03),
          Expanded(
            child: GestureDetector(
              onLongPress: () => _copyToClipboard(title),
              child: Text(
                title,
                maxLines: maxLines,
                style: setTitleStyle(context),
              ),
            ),
          ),
        ],
      ),
    );
  }

  void _copyToClipboard(String text) {
    Clipboard.setData(ClipboardData(text: text));
    customToast('Copied to clipboard!');
  }

  void _showLogoutDialog() {
    showDialog<void>(
      context: context,
      barrierDismissible: !_isLoggingOut,
      builder: (BuildContext dialogContext) {
        return WillPopScope(
          onWillPop: () async => !_isLoggingOut,
          child: StatefulBuilder(
            builder: (context, dialogState) => AlertDialog(
              shape: const RoundedRectangleBorder(
                borderRadius: BorderRadius.all(Radius.circular(20)),
              ),
              title: _buildDialogTitle(),
              content: _buildDialogContent(),
              actionsAlignment: MainAxisAlignment.center,
              actions: _buildDialogActions(dialogState),
            ),
          ),
        );
      },
    );
  }

  Widget _buildDialogTitle() {
    return Center(
      child: Column(
        children: [
          SizedBox(
            height: 50,
            child: Image.asset('assets/images/login_icon.png'),
          ),
          const Padding(
            padding: EdgeInsets.symmetric(vertical: 5.0),
            child: Divider(thickness: 1),
          ),
        ],
      ),
    );
  }

  Widget _buildDialogContent() {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        _isLoggingOut
            ? const Center(child: CircularProgressIndicator())
            : const Text(
                "Are you sure you want to logout?",
                style: TextStyle(fontSize: 17),
              ),
      ],
    );
  }

  List<Widget> _buildDialogActions(StateSetter dialogState) {
    if (_isLoggingOut) return [const SizedBox()];

    return [
      Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          ElevatedButton(
            style: ElevatedButton.styleFrom(
              minimumSize: const Size(100, 40),
              shape: const RoundedRectangleBorder(
                borderRadius: BorderRadius.all(Radius.circular(10)),
              ),
            ),
            onPressed: () async {
              dialogState(() {});
              await _callLogoutModel();
            },
            child: const Padding(
              padding: EdgeInsets.all(8.0),
              child: Text('Confirm'),
            ),
          ),
          const SizedBox(width: 10),
          OutlinedButton(
            style: OutlinedButton.styleFrom(
              minimumSize: const Size(100, 40),
              side: const BorderSide(color: Colors.transparent),
              backgroundColor: Colors.transparent,
              shape: const RoundedRectangleBorder(
                borderRadius: BorderRadius.all(Radius.circular(10)),
              ),
            ),
            onPressed: () => Navigator.pop(context),
            child: const Padding(
              padding: EdgeInsets.all(8.0),
              child: Text(
                'Cancel',
                style: TextStyle(color: Colors.red),
              ),
            ),
          ),
        ],
      ),
    ];
  }

  void _showImagePickerDialog() {
    final size = MediaQuery.of(context).size;

    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (context) => WillPopScope(
        onWillPop: () async => false,
        child: AlertDialog(
          backgroundColor: Colors.white,
          shape: OutlineInputBorder(
            borderRadius: BorderRadius.circular(10.0),
          ),
          title: Row(
            mainAxisAlignment: MainAxisAlignment.end,
            children: [
              IconButton(
                icon: const Icon(Icons.cancel, color: Colors.blueAccent),
                onPressed: () => Navigator.pop(context),
              ),
            ],
          ),
          titlePadding: const EdgeInsets.symmetric(horizontal: 10.0),
          contentPadding: const EdgeInsets.symmetric(
            horizontal: 10.0,
            vertical: 5.0,
          ),
          content: Wrap(
            alignment: WrapAlignment.spaceEvenly,
            children: [
              _buildImageSourceOption(
                icon: Icons.camera_alt,
                label: 'Camera',
                onTap: () {
                  Navigator.pop(context);
                  _pickImageFromCamera();
                },
                size: size,
              ),
              _buildImageSourceOption(
                icon: Icons.image,
                label: 'Gallery',
                onTap: () {
                  Navigator.pop(context);
                  _pickImageFromGallery();
                },
                size: size,
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildImageSourceOption({
    required IconData icon,
    required String label,
    required VoidCallback onTap,
    required Size size,
  }) {
    return InkWell(
      onTap: onTap,
      child: Column(
        children: [
          Icon(
            icon,
            size: size.height * 0.050,
            color: Colors.blueAccent,
          ),
          Text(label),
        ],
      ),
    );
  }

  Future<void> _pickImageFromGallery() async {
    try {
      final pickedFile = await _picker.pickImage(
        source: ImageSource.gallery,
        maxWidth: 1080,
        maxHeight: 1080,
        imageQuality: 25,
      );

      if (pickedFile != null) {
        await _cropAndSetImage(pickedFile.path);
      }
    } catch (e) {
      debugPrint('Error picking image from gallery: $e');
      if (mounted) customToast('Failed to pick image from gallery');
    }
  }

  Future<void> _pickImageFromCamera() async {
    if (Platform.isAndroid) {
      try {
        final File? result = await Navigator.push<File>(
          context,
          MaterialPageRoute(builder: (_) => const CustomCameraScreen()),
        );

        if (result != null && mounted) {
          await _updateProfilePic(result);
        }
      } catch (e) {
        debugPrint('Error using custom camera: $e');
        if (mounted) customToast('Failed to capture image');
      }
    } else {
      try {
        final pickedFile = await _picker.pickImage(
          source: ImageSource.camera,
          maxHeight: 1000,
          maxWidth: 1024,
          imageQuality: 70,
        );

        if (pickedFile != null) {
          await _cropAndSetImage(pickedFile.path);
        }
      } catch (e) {
        debugPrint('Error picking image from camera: $e');
        if (mounted) customToast('Failed to capture image');
      }
    }
  }

  Future<void> _cropAndSetImage(String imagePath) async {
    try {
      final croppedFile = await ImageCropper().cropImage(
        sourcePath: imagePath,
        uiSettings: [
          AndroidUiSettings(
            toolbarTitle: 'Crop Image',
            toolbarColor: Colors.amber,
            toolbarWidgetColor: Colors.white,
            initAspectRatio: CropAspectRatioPreset.square,
            lockAspectRatio: false,
            aspectRatioPresets: [
              CropAspectRatioPreset.square,
              CropAspectRatioPreset.ratio3x2,
              CropAspectRatioPreset.original,
              CropAspectRatioPreset.ratio4x3,
              CropAspectRatioPreset.ratio16x9,
            ],
          ),
          IOSUiSettings(
            title: 'Crop Image',
            aspectRatioPresets: [
              CropAspectRatioPreset.square,
              CropAspectRatioPreset.ratio3x2,
              CropAspectRatioPreset.original,
              CropAspectRatioPreset.ratio4x3,
              CropAspectRatioPreset.ratio16x9,
            ],
          ),
          WebUiSettings(context: context),
        ],
      );

      if (croppedFile != null && mounted) {
        await _updateProfilePic(File(croppedFile.path));
      }
    } catch (e) {
      debugPrint('Error cropping image: $e');
      if (mounted) customToast('Failed to crop image');
    }
  }
}
