import 'package:flutter/material.dart';
import 'package:flutter/scheduler.dart';
import 'package:flutter/services.dart';
import 'package:hrms/base/common_methods.dart';
import 'package:hrms/custom_widgets/misc/no_internet_view.dart';
import 'package:hrms/mixins/connectivity_mixin.dart';
import 'package:hrms/provider/permission/field_visibility_provider.dart';
import 'package:provider/provider.dart';
import 'package:share_plus/share_plus.dart';
import 'package:skeletonizer/skeletonizer.dart';
import 'package:hrms/base/app_colors.dart';
import 'package:hrms/base/constants.dart';
import 'package:hrms/base/session_expire_alert.dart';
import 'package:hrms/custom_widgets/misc/curve_clipper.dart';
import 'package:hrms/custom_widgets/misc/user_image_alt.dart';
import 'package:hrms/main.dart';
import 'package:hrms/network/network.dart';
import 'package:hrms/responsive_ui/responsive_ui.dart';
import 'package:url_launcher/url_launcher.dart';
import '../../models/misc/user_info_model.dart';

class UserInfoScreen extends StatefulWidget {
  final int? userId;

  const UserInfoScreen({super.key, required this.userId});

  @override
  State<UserInfoScreen> createState() => _UserInfoScreenState();
}

class _UserInfoScreenState extends State<UserInfoScreen> with ConnectivityMixin {
  bool _loading = true;
  Data? userData;

  @override
  void initState() {
    super.initState();
    SchedulerBinding.instance.addPostFrameCallback((_) async {
      await _loadData();
    });
  }

  @override
  Future<void> onConnectionRestored() async {
    setState(() {
      _loading = true;
    });
    _loadData();
  }

  _loadData() async {
    var result = await checkConnectivity();
    if (result) {
      String url = AppColors.baseURL + "companycontact/v1/getUserById/${widget.userId}";

      await Network.getRequest<UserInfoModel>(
        url: url,
        fromJson: (json) => UserInfoModel.fromJson(json),
      ).then((resp) {
        if (resp.status == 200) {
          userData = resp.data;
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
          customToast("Something went wrong");
        }
      }).catchError((e) {
        setState(() {
          _loading = false;
        });
        customToast(e.toString());
      });
    } else {
      setState(() {
        _loading = false;
      });
      connectionToast(context);
    }
  }

  void shareUserInfo(BuildContext context) {
    final profileFieldsProvider = Provider.of<ProfileFieldsProvider>(context, listen: false);

    if (userData != null) {
      final buffer = StringBuffer();

      buffer.writeln('👤 Name: ${userData?.displayName ?? ''}');
      buffer.writeln('🚻 Gender: ${userData?.gender ?? ''}');

      if (profileFieldsProvider.shouldShow(ProfileFieldKeys.contact)) {
        buffer.writeln('📞 Contact Number: ${userData?.userNumber ?? ''}');
      }

      if (profileFieldsProvider.shouldShow(ProfileFieldKeys.company)) {
        buffer.writeln('🏢 Company: ${userData?.companyMaster?.companyName ?? ''}');
      }

      if (profileFieldsProvider.shouldShow(ProfileFieldKeys.branch)) {
        buffer.writeln('🏬 Branch: ${getEmployeeBranch(userData)}');
      }

      if (profileFieldsProvider.shouldShow(ProfileFieldKeys.department)) {
        buffer.writeln('🏛️ Department: ${getEmployeeDepartment(userData)}');
      }

      if (profileFieldsProvider.shouldShow(ProfileFieldKeys.designation)) {
        buffer.writeln('💼 Designation: ${getEmployeeDesignation(userData)}');
      }

      final division = getEmployeeDivision(userData).trim();
      if (division.isNotEmpty) {
        buffer.writeln('🏢 Division: $division');
      }

      final workingArea = getEmployeeWorkingArea(userData).trim();
      if (workingArea.isNotEmpty) {
        buffer.writeln('🌍 Working Area: $workingArea');
      }

      Share.share(buffer.toString().trim());
    } else {
      customToast("No user data available to share.");
    }
  }

  @override
  Widget build(BuildContext context) {
    double height = MediaQuery.of(context).size.height;
    double width = MediaQuery.of(context).size.width;
    final profileFields = Provider.of<ProfileFieldsProvider>(context);
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        title: Text("User Details", style: setAppBarStyle(context)),
        leadingWidth: MediaQuery.of(context).size.width * 0.10,
        centerTitle: true,
        toolbarHeight: responsiveUi().adjustHeight(height) * 0.05,
        iconTheme: setIconThemeStyle(context),
        shadowColor: Colors.transparent,
        actions: [
          IconButton(
            icon: const Icon(Icons.share),
            onPressed: () => shareUserInfo(context),
          )
        ],
      ),
      body: Skeletonizer(
          enabled: _loading,
          child: SingleChildScrollView(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.start,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Stack(
                  children: [
                    Container(
                      height: height * 0.16,
                      color: Colors.white,
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.start,
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Container(
                            height: height * 0.12,
                            color: Colors.white,
                            child: Center(
                              child: SizedBox(
                                height: height * 0.8,
                                child: ClipPath(
                                  clipper: CurveClipper(),
                                  child: Container(
                                    decoration: const BoxDecoration(color: AppColors.primaryColor),
                                  ),
                                ),
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                    Positioned(left: 0, bottom: 0, right: 0, child: profileCard(width, height)),
                  ],
                ),
                SizedBox(
                  height: height * 0.01,
                ),
                userInfoCard(width, height, profileFields)
              ],
            ),
          )),
    );
  }

  Widget profileCard(width, height) {
    return Padding(
      padding: EdgeInsets.only(top: height * 0.14),
      child: Column(
        children: [
          _loading
              ? const Bone.circle(size: 82)
              : userData != null && userData?.photo != null && userData!.photo != ''
                  ? CircleAvatar(
                      backgroundColor: Colors.white,
                      radius: 42,
                      backgroundImage: NetworkImage("${AppColors.baseURL}uploads/user/photo/${userData!.photo!}"))
                  : UserImageAlt(userData != null ? userData?.displayName ?? '' : '', width * 0.07, radius: 42)
        ],
      ),
    );
  }

  Widget userInfoCard(width, height, ProfileFieldsProvider profileFields) {
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: width * 0.04),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.start,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          userData == null && !_loading && !wasOffline
              ? Center(
                  child: Text(
                  "Data not found",
                  style: setGreyTitleStyle(context),
                ))
              : Center(
                  child: _loading
                      ? Text(style: setBigTitleStyle(context), textAlign: TextAlign.center, '------------------')
                      : Text(
                          userData != null ? userData?.displayName ?? '' : '',
                          style: setBigTitleStyle(context),
                          textAlign: TextAlign.center,
                        ),
                ),
          Center(
            child: _loading
                ? Text(style: setSubTitleStyle(context), textAlign: TextAlign.center, '--------')
                : Visibility(
                    visible: (profileFields.shouldShow(ProfileFieldKeys.designation)),
                    child: Text(
                      style: setSubTitleStyle(context),
                      textAlign: TextAlign.center,
                      userData != null && userData?.employeeDesignations != null
                          ? userData!.employeeDesignations!.isNotEmpty &&
                                  userData?.employeeDesignations?.first.designation != null
                              ? userData!.employeeDesignations!.first.designation!.designationName.toString()
                              : ''
                          : '',
                    ),
                  ),
          ),
          Padding(
            padding: EdgeInsets.symmetric(vertical: height * 0.02),
            child: const Divider(
              thickness: 1.5,
            ),
          ),
          Padding(
            padding: EdgeInsets.only(bottom: height * 0.02),
            child: wasOffline && userData == null
                ? const NoInternetView()
                : Column(
                    mainAxisAlignment: MainAxisAlignment.start,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Skeleton.keep(
                        child: Text(
                          style: setBigTitleStyle(context),
                          textAlign: TextAlign.center,
                          "Personal Information",
                        ),
                      ),
                      SizedBox(
                        height: height * 0.01,
                      ),
                      Container(
                        width: width,
                        padding: EdgeInsets.all(width * 0.02),
                        decoration: const BoxDecoration(
                            borderRadius: BorderRadius.all(Radius.circular(16)),
                            boxShadow: [
                              BoxShadow(
                                color: Colors.black26,
                                blurRadius: 8.0,
                                offset: Offset(
                                  0.0,
                                  5.0,
                                ),
                              ),
                            ],
                            color: Colors.white),
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.start,
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            if (profileFields.shouldShow(ProfileFieldKeys.contact))
                              Column(
                                children: [
                                  Padding(
                                    padding: EdgeInsets.symmetric(horizontal: width * 0.02, vertical: height * 0.01),
                                    child: Row(
                                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                      children: [
                                        Flexible(child: copyableText("Contact Number", userData?.userNumber ?? '')),
                                        userData != null && userData?.userNumber != '' && userData?.userNumber != ''
                                            ? Padding(
                                                padding: EdgeInsets.only(left: 8),
                                                child: InkWell(
                                                  onTap: () async {
                                                    Uri phoneNo = Uri.parse('tel:+91${userData?.userNumber}');
                                                    if (await launchUrl(phoneNo)) {
                                                    } else {
                                                      customToast("Contact number not found!");
                                                    }
                                                  },
                                                  child: const CircleAvatar(
                                                    radius: 14,
                                                    backgroundColor: AppColors.primaryBtnColor,
                                                    child: Icon(
                                                      Icons.call,
                                                      color: Colors.white,
                                                      size: 16,
                                                    ),
                                                  ),
                                                ),
                                              )
                                            : Container()
                                      ],
                                    ),
                                  ),
                                  const Divider(
                                    thickness: 1,
                                  ),
                                ],
                              ),
                            Padding(
                              padding: EdgeInsets.symmetric(horizontal: width * 0.02, vertical: height * 0.01),
                              child: Text(
                                style: setSubTitleStyle(context).copyWith(color: Colors.grey[700]),
                                textAlign: TextAlign.center,
                                "Gender : ${userData != null ? userData?.gender ?? '' : ''}",
                              ),
                            ),
                          ],
                        ),
                      ),
                      SizedBox(
                        height: height * 0.02,
                      ),
                      if (!profileFields.visibleFields.contains(ProfileFieldKeys.none))
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Skeleton.keep(
                              child: Text(
                                style: setBigTitleStyle(context),
                                textAlign: TextAlign.center,
                                "Company Information",
                              ),
                            ),
                            SizedBox(
                              height: height * 0.01,
                            ),
                            Container(
                              width: width,
                              padding: EdgeInsets.all(width * 0.02),
                              decoration: const BoxDecoration(
                                  borderRadius: BorderRadius.all(Radius.circular(16)),
                                  boxShadow: [
                                    BoxShadow(
                                      color: Colors.black26,
                                      blurRadius: 8.0,
                                      offset: Offset(
                                        0.0,
                                        5.0,
                                      ),
                                    ),
                                  ],
                                  color: Colors.white),
                              child: Column(
                                mainAxisAlignment: MainAxisAlignment.start,
                                children: [
                                  _buildField(
                                      label: "Company",
                                      value: userData?.companyMaster?.companyName ?? '',
                                      visible: profileFields.shouldShow(ProfileFieldKeys.company),
                                      isFirst: true),
                                  _buildField(
                                    label: "Branch",
                                    value: getEmployeeBranch(userData),
                                    visible: profileFields.shouldShow(ProfileFieldKeys.branch),
                                  ),
                                  _buildField(
                                    label: "Department",
                                    value: getEmployeeDepartment(userData),
                                    visible: profileFields.shouldShow(ProfileFieldKeys.department),
                                  ),
                                  _buildField(
                                    label: "Designation",
                                    value: getEmployeeDesignation(userData),
                                    visible: profileFields.shouldShow(ProfileFieldKeys.designation),
                                  ),
                                  _buildField(
                                    label: "Division",
                                    value: getEmployeeDivision(userData),
                                    visible: getEmployeeDivision(userData).trim().isNotEmpty,
                                  ),
                                  _buildField(
                                      label: "Working Area",
                                      value: getEmployeeWorkingArea(userData),
                                      visible: getEmployeeWorkingArea(userData).trim().isNotEmpty),
                                  SizedBox(height: height * 0.01),
                                ],
                              ),
                            ),
                          ],
                        )
                    ],
                  ),
          ),
        ],
      ),
    );
  }

  Widget _buildField({
    required String label,
    required String value,
    bool isFirst = false,
    required bool visible,
  }) {
    double height = MediaQuery.of(context).size.height;
    double width = MediaQuery.of(context).size.width;
    if (!visible) return const SizedBox.shrink();
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        if (!isFirst) const Divider(thickness: 1),
        Padding(
          padding: EdgeInsets.symmetric(horizontal: width * 0.02, vertical: height * 0.01),
          child: copyableText(label, value),
        ),
      ],
    );
  }

  Widget copyableText(String label, String value) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Expanded(
          child: GestureDetector(
            onLongPress: () {
              Clipboard.setData(ClipboardData(text: value));
              customToast("$label copied to clipboard");
            },
            child: Text(
              "$label : $value",
              style: setSubTitleStyle(context).copyWith(color: Colors.grey[700]),
              textAlign: TextAlign.start,
            ),
          ),
        ),
        GestureDetector(
            onTap: () {
              Clipboard.setData(ClipboardData(text: value));
              customToast("$label copied to clipboard");
            },
            child: Icon(Icons.copy, size: 16, color: Colors.grey[400]))
      ],
    );
  }

  String getEmployeeBranch(dynamic details) {
    Data? userMaster = details is Data ? details : null;

    if (userMaster == null ||
        userMaster.employeeBranches == null ||
        userMaster.employeeBranches!.isEmpty ||
        userMaster.employeeBranches?.first.branchMaster == null ||
        userMaster.employeeBranches?.first.branchMaster?.branchName == null ||
        userMaster.employeeBranches?.first.branchMaster?.branchName.toString().trim() == '') {
      return '';
    } else {
      return userMaster.employeeBranches!.first.branchMaster!.branchName!;
    }
  }

  String getEmployeeDesignation(dynamic details) {
    Data? userMaster = details is Data ? details : null;

    if (userMaster == null ||
        userMaster.employeeDesignations == null ||
        userMaster.employeeDesignations!.isEmpty ||
        userMaster.employeeDesignations?.first.designation == null ||
        userMaster.employeeDesignations?.first.designation?.designationName == null ||
        userMaster.employeeDesignations?.first.designation?.designationName.toString().trim() == '') {
      return '';
    } else {
      return userMaster.employeeDesignations!.first.designation!.designationName!;
    }
  }

  String getEmployeeDepartment(dynamic details) {
    Data? userMaster = details is Data ? details : null;

    if (userMaster == null ||
        userMaster.employeeDepartments == null ||
        userMaster.employeeDepartments!.isEmpty ||
        userMaster.employeeDepartments?.first.department == null ||
        userMaster.employeeDepartments?.first.department?.departmentName == null ||
        userMaster.employeeDepartments?.first.department?.departmentName.toString().trim() == '') {
      return '';
    } else {
      return userMaster.employeeDepartments!.first.department!.departmentName!;
    }
  }

  String getEmployeeWorkingArea(dynamic details) {
    Data? userMaster = details is Data ? details : null;

    if (userMaster == null ||
        userMaster.employeeWorkingAreas == null ||
        userMaster.employeeWorkingAreas!.isEmpty ||
        userMaster.employeeWorkingAreas?.first.workingArea == null ||
        userMaster.employeeWorkingAreas?.first.workingArea?.workingAreaName == null ||
        userMaster.employeeWorkingAreas?.first.workingArea?.workingAreaName.toString().trim() == '') {
      return '';
    } else {
      return userMaster.employeeWorkingAreas!.first.workingArea!.workingAreaName!;
    }
  }

  String getEmployeeDivision(dynamic details) {
    Data? userMaster = details is Data ? details : null;

    if (userMaster == null ||
        userMaster.employeeDivisions == null ||
        userMaster.employeeDivisions!.isEmpty ||
        userMaster.employeeDivisions?.first.division == null ||
        userMaster.employeeDivisions?.first.division?.divisionName == null ||
        userMaster.employeeDivisions?.first.division?.divisionName.toString().trim() == '') {
      return '';
    } else {
      return userMaster.employeeDivisions!.first.division!.divisionName!;
    }
  }
}
