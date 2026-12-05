import 'package:flutter/material.dart';
import 'package:flutter/scheduler.dart';
import 'package:hrms/base/common_ui_methods.dart';
import 'package:hrms/custom_widgets/misc/user_image_alt.dart';
import 'package:hrms/models/misc/user_info_model.dart';
import 'package:hrms/provider/permission/field_visibility_provider.dart';
import 'package:hrms/responsive_ui/responsive_ui.dart';
import 'package:provider/provider.dart';

import '../../base/app_colors.dart';
import '../../base/common_methods.dart';
import '../../base/constants.dart';
import '../../base/session_expire_alert.dart';
import '../../main.dart';
import '../../network/network.dart';
import '../calender.dart';

class UserCalendarDetailsWidget extends StatefulWidget {
  final String userId;
  final bool isFromMyTeam;
  const UserCalendarDetailsWidget({super.key, required this.userId, this.isFromMyTeam = false});

  @override
  State<UserCalendarDetailsWidget> createState() => _UserCalendarDetailsWidgetState();
}

class _UserCalendarDetailsWidgetState extends State<UserCalendarDetailsWidget> {
  bool loading = false;

  String? fname, mno, branch, department, designation, profilepic = "", cmpId;

  @override
  void initState() {
    super.initState();
    setState(() {
      loading = true;
    });

    SchedulerBinding.instance.addPostFrameCallback((_) async {
      var result = await checkConnectivity();
      if (result) {
        await _loadData();
      } else {
        setState(() {
          loading = false;
        });
        connectionToast(context);
      }
    });
  }

  _loadData() async {
    var result = await checkConnectivity();
    if (result) {
      String url = AppColors.baseURL + 'companycontact/v1/getUserById/${widget.userId}';

      await Network.getRequest<UserInfoModel>(
        url: url,
        fromJson: (json) => UserInfoModel.fromJson(json),
      ).then((resp) {
        if (resp.status == 200) {
          fname = resp.data?.displayName ?? '';
          mno = resp.data?.userNumber ?? '';

          cmpId = resp.data?.companyMaster == null || resp.data?.companyMaster?.companyMasterID == null
              ? ''
              : resp.data?.companyMaster?.companyMasterID.toString() ?? '';

          profilepic = resp.data?.photo == null || resp.data?.photo == "" ? "" : resp.data!.photo;

          branch = resp.data?.employeeBranches == null ||
                  resp.data!.employeeBranches!.isEmpty ||
                  resp.data?.employeeBranches?.first.branchMaster == null
              ? ''
              : resp.data?.employeeBranches?.first.branchMaster?.branchName ?? '';

          department = resp.data?.employeeDepartments == null ||
                  resp.data!.employeeDepartments!.isEmpty ||
                  resp.data?.employeeDepartments?.first.department == null
              ? ''
              : resp.data?.employeeDepartments?.first.department?.departmentName ?? '';

          designation = resp.data?.employeeDesignations == null ||
                  resp.data!.employeeDesignations!.isEmpty ||
                  resp.data?.employeeDesignations?.first.designation == null
              ? ''
              : resp.data?.employeeDesignations?.first.designation?.designationName ?? '';

          setState(() {
            loading = false;
          });
        } else if (resp.status == sessionTimeout) {
          setState(() {
            loading = false;
          });
          SessionExpireAlert().show(context);
        } else {
          setState(() {
            loading = false;
          });
          customToast(AppColors.baseError);
        }
      }).catchError((e) {
        if (mounted) {
          setState(() {
            loading = false;
          });
          customToast(AppColors.baseError);
        }
      });
    } else {
      customToast(AppColors.connectError);
    }
  }

  @override
  Widget build(BuildContext context) {
    double height = MediaQuery.of(context).size.height;
    final profileFields = Provider.of<ProfileFieldsProvider>(context);

    return Scaffold(
      appBar: AppBar(
        title: Text(
          "User Info",
          style: setAppBarStyle(context),
        ),
        centerTitle: true,
        leadingWidth: MediaQuery.of(context).size.width * 0.10,
        toolbarHeight: responsiveUi().adjustHeight(height) * 0.05,
        iconTheme: setIconThemeStyle(context),
      ),
      body: loading
          ? Visibility(visible: loading, child: loadingProgressbar())
          : SingleChildScrollView(
              child: SafeArea(
                child: Container(
                  decoration: const BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.only(
                      topLeft: Radius.circular(20),
                      topRight: Radius.circular(0),
                      bottomLeft: Radius.circular(0),
                      bottomRight: Radius.circular(20),
                    ),
                  ),
                  child: Padding(
                    padding: const EdgeInsets.all(10.0),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Padding(
                          padding: const EdgeInsets.all(8.0),
                          child: Column(
                            children: [
                              Row(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Container(
                                    decoration: BoxDecoration(
                                      shape: BoxShape.circle,
                                      border: Border.all(color: Colors.grey),
                                    ),
                                    child: Center(
                                      child: profilepic != null && profilepic != ''
                                          ? CircleAvatar(
                                              radius: MediaQuery.of(context).size.width * 0.09,
                                              backgroundColor: Colors.transparent,
                                              child: ClipOval(
                                                child: Image.network(
                                                  '${AppColors.baseURL}uploads/user/photo/${profilepic ?? ""}',
                                                  fit: BoxFit.cover,
                                                  width: MediaQuery.of(context).size.width * 0.18,
                                                  height: MediaQuery.of(context).size.width * 0.18,
                                                  errorBuilder: (context, error, stackTrace) => UserImageAlt(
                                                    fname.toString(),
                                                    MediaQuery.of(context).size.width * 0.06,
                                                    radius: MediaQuery.of(context).size.width * 0.09,
                                                  ),
                                                ),
                                              ),
                                            )
                                          : UserImageAlt(
                                              fname.toString(),
                                              MediaQuery.of(context).size.width * 0.06,
                                              radius: MediaQuery.of(context).size.width * 0.09,
                                            ),
                                    ),
                                  ),
                                  Expanded(
                                    child: Padding(
                                      padding: const EdgeInsets.only(left: 20),
                                      child: Column(
                                        crossAxisAlignment: CrossAxisAlignment.start,
                                        children: [
                                          const SizedBox(height: 5),
                                          Text(
                                            fname.toString(),
                                            style: setBigTitleStyle(context),
                                          ),
                                          const SizedBox(height: 2),
                                          if (profileFields.shouldShow(ProfileFieldKeys.contact))
                                            Text(
                                              mno.toString(),
                                              style: setSubTitleStyle(context),
                                            ),
                                        ],
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                              const SizedBox(height: 10),
                              Column(
                                children: [
                                  if (profileFields.shouldShow(ProfileFieldKeys.branch))
                                    Userinfo(
                                      image: 'assets/images/flat.png',
                                      title: 'Branch',
                                      value: branch.toString(),
                                    ),
                                  if (profileFields.shouldShow(ProfileFieldKeys.department))
                                    Userinfo(
                                      image: 'assets/images/department_icon.png',
                                      title: 'Department',
                                      value: department.toString(),
                                    ),
                                  if (profileFields.shouldShow(ProfileFieldKeys.designation))
                                    Userinfo(
                                      image: 'assets/images/job-description.png',
                                      title: 'Designation',
                                      value: designation.toString(),
                                    ),
                                ],
                              ),
                            ],
                          ),
                        ),
                        const SizedBox(height: 20),
                        Container(
                          height: MediaQuery.of(context).size.width * 1.7,
                          decoration: BoxDecoration(
                            color: Colors.white,
                            borderRadius: BorderRadius.circular(15),
                            border: Border.all(color: AppColors.primaryColor),
                          ),
                          padding: const EdgeInsets.all(10),
                          child: cmpId.toString().trim().isNotEmpty && cmpId.toString().trim() != 'null'
                              ? calenderScreen(
                                  empName: fname.toString(),
                                  empId: widget.userId,
                                  compId: cmpId.toString(),
                                  isFromMyTeam: widget.isFromMyTeam,
                                )
                              : const Center(
                                  child: Text("Data not found"),
                                ),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            ),
    );
  }

  Widget Userinfo({required String image, required String title, required String value}) {
    return Padding(
      padding: const EdgeInsets.only(top: 5),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Image.asset(
            image,
            width: MediaQuery.of(context).size.height * 0.03,
          ),
          const SizedBox(width: 7),
          Text(
            "$title :",
            style: setTitleStyle(context),
          ),
          const SizedBox(
            width: 5,
          ),
          value.toString().trim().isEmpty
              ? const SizedBox()
              : Flexible(
                  child: Container(
                    decoration: BoxDecoration(color: Colors.grey.shade400, borderRadius: BorderRadius.circular(5)),
                    child: Padding(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 4.0,
                      ),
                      child: Text(
                        '${value.toString()}',
                        style: setButtonTextStyle(context),
                      ),
                    ),
                  ),
                ),
        ],
      ),
    );
  }
}
