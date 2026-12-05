import 'package:flutter/material.dart';
import 'package:flutter/scheduler.dart';
import 'package:hrms/base/common_ui_methods.dart';
import 'package:hrms/base/image_constants.dart';
import 'package:hrms/custom_widgets/misc/user_image_alt.dart';
import 'package:hrms/responsive_ui/responsive_ui.dart';
import '../../../../../base/app_colors.dart';
import '../../../../base/common_methods.dart';
import '../../../../custom_widgets/user_info/user_info_card.dart';
import '../../../../custom_widgets/user_info/user_info_screen.dart';
import '../../../../main.dart';
import '../../../../models/menu/payroll/Compensatory_Off/view_comp_off_model.dart';
import '../../../../network/network.dart';

class ViewCompOffAuth extends StatefulWidget {
  final int id;
  final String? photo;
  const ViewCompOffAuth({
    super.key,
    required this.id,
    this.photo,
  });

  @override
  State<ViewCompOffAuth> createState() => _ViewCompOffAuthState();
}

class _ViewCompOffAuthState extends State<ViewCompOffAuth> {
  bool _loading = false;
  @override
  void initState() {
    super.initState();
    SchedulerBinding.instance.addPostFrameCallback((_) async {
      setState(() {
        _loading = true;
      });
      var result = await checkConnectivity();
      if (result) {
        await _loadData();
      } else {
        setState(() {
          _loading = false;
        });
        connectionToast(context);
      }
    });
  }

  Data? viewDataObj;
  _loadData() async {
    setState(() {
      _loading = true;
    });
    var result = await checkConnectivity();
    if (result) {
      String url = AppColors.baseURL +
          "compensatoryOffAuthorizationRequest/getcompensatoryOffAuthorizationRequestById/${widget.id}";

      await Network.getRequest<ViewCompOffAuthModel>(
        url: url,
        fromJson: (json) => ViewCompOffAuthModel.fromJson(json),
      ).then((resp) {
        if (resp.status == 200) {
          viewDataObj = resp.data;

          setState(() {
            _loading = false;
          });
        } else {
          setState(() {
            _loading = false;
          });
        }
      }).catchError((e) {
        if (mounted)
          setState(() {
            _loading = false;
          });
        debugPrint(e.toString());
      });
    } else {
      setState(() {
        _loading = false;
      });
      connectionToast(context);
    }
  }

  @override
  Widget build(BuildContext context) {
    double height = MediaQuery.of(context).size.height;
    double width = MediaQuery.of(context).size.width;
    return Scaffold(
      appBar: AppBar(
        title: Text(
          "View Compensatory Auth Data",
          style: setAppBarStyle(context),
        ),
        centerTitle: true,
        leadingWidth: MediaQuery.of(context).size.width * 0.10,
        toolbarHeight: responsiveUi().adjustHeight(height) * 0.05,
        iconTheme: IconThemeData(
          size: responsiveUi().adjustWidth(width) * 0.060,
          color: Colors.white,
        ),
      ),
      body: _loading
          ? const Center(
              child: CircularProgressIndicator(),
            )
          : SingleChildScrollView(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                mainAxisSize: MainAxisSize.max,
                children: [
                  const SizedBox(
                    height: 5,
                  ),
                  Column(
                    children: [
                      Padding(
                        padding: EdgeInsets.symmetric(
                          vertical: MediaQuery.of(context).size.height * 0.01,
                          horizontal: MediaQuery.of(context).size.width * 0.015,
                        ),
                        child: Container(
                          padding: EdgeInsets.only(left: MediaQuery.of(context).size.width * 0.03),
                          decoration: primaryDecoration(),
                          child: Padding(
                            padding: EdgeInsets.all(
                              MediaQuery.of(context).size.width * 0.015,
                            ),
                            child: Column(
                              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                // getWidget(
                                //   "assets/images/customer.png",
                                //   "Employee Name",
                                //   "${viewDataObj?.displayName}",
                                // ),
                                // getWidget(
                                //   "assets/images/employee_pass_icon.png",
                                //   "Employee Code :",
                                //   "${viewDataObj?.employeeCode ?? ''}",
                                // ),
                                // getWidget(
                                //   "assets/images/branch.png",
                                //   "Branch :",
                                //   "${viewDataObj?.branch ?? ""}",
                                // ),
                                // getWidget(
                                //   "assets/images/department.png",
                                //   "Department :",
                                //   "${viewDataObj?.department ?? ''}",
                                // ),
                                // getWidget(
                                //   "assets/images/designation.png",
                                //   "Designation :",
                                //   "${viewDataObj?.designation ?? ''}",
                                // ),
                                EmployeeCard(
                                  width: width,
                                  profilePicUrl: widget.photo,
                                  displayName: viewDataObj?.displayName ?? '',
                                  userMasterID: viewDataObj?.userMasterID,
                                  code: viewDataObj?.employeeCode ?? '',
                                  branch: viewDataObj?.branch ?? '',
                                  designation: viewDataObj?.designation ?? '',
                                  department: viewDataObj?.department ?? '',
                                  context: context,
                                  withDivider: false,
                                ),

                                if (viewDataObj != null &&
                                    viewDataObj?.workingArea != null &&
                                    viewDataObj!.workingArea.toString().trim().isNotEmpty)
                                  const Divider(
                                    thickness: 1,
                                  ),
                                if (viewDataObj != null &&
                                    viewDataObj?.workingArea != null &&
                                    viewDataObj!.workingArea.toString().trim().isNotEmpty)
                                  getWidget(
                                    "assets/images/workingarea.png",
                                    "Working Area :",
                                    "${viewDataObj?.workingArea ?? ''}",
                                  ),
                                if (viewDataObj != null &&
                                    viewDataObj?.division != null &&
                                    viewDataObj!.division.toString().trim().isNotEmpty)
                                  getWidget(
                                    "assets/images/division.png",
                                    "Division :",
                                    "${viewDataObj?.division ?? ''}",
                                  ),
                              ],
                            ),
                          ),
                        ),
                      ),
                      Padding(
                        padding: EdgeInsets.symmetric(
                          vertical: MediaQuery.of(context).size.height * 0.01,
                          horizontal: MediaQuery.of(context).size.width * 0.015,
                        ),
                        child: Container(
                          padding: EdgeInsets.only(left: MediaQuery.of(context).size.width * 0.03),
                          decoration: primaryDecoration(),
                          child: Padding(
                            padding: EdgeInsets.only(
                              left: MediaQuery.of(context).size.width * 0.015,
                              right: MediaQuery.of(context).size.width * 0.015,
                              top: MediaQuery.of(context).size.height * 0.015,
                            ),
                            child: Column(
                              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                getWidget(
                                  icDate,
                                  'Date :',
                                  viewDataObj?.leaveCreatedDate ?? '',
                                ),
                                getWidget(
                                  icDate,
                                  'Applied On :',
                                  formatIndianDateAndTime(viewDataObj?.createdAt ?? ''),
                                ),
                                getWidget(
                                  icCustomer,
                                  'Created by :',
                                  viewDataObj?.createdByUser ?? '',
                                ),
                                if (viewDataObj?.inDateTime != null)
                                  getWidget(
                                    icDate,
                                    'In Time :',
                                    formatIndianDateAndTime(viewDataObj?.inDateTime ?? ''),
                                  ),
                                if (viewDataObj?.outDateTime != null)
                                  getWidget(
                                    icDate,
                                    'Out Time :',
                                    formatIndianDateAndTime(viewDataObj?.outDateTime ?? ''),
                                  ),
                                getWidget(
                                  icRemark,
                                  'Request Compensatory Off :',
                                  viewDataObj?.leaveAddNew ?? '',
                                ),
                              ],
                            ),
                          ),
                        ),
                      ),
                      viewDataObj?.authUserStatus != null && viewDataObj!.authUserStatus!.isNotEmpty
                          ? Padding(
                              padding: const EdgeInsets.all(8.0),
                              child: Material(
                                borderRadius: BorderRadius.circular(10),
                                elevation: 5,
                                child: Container(
                                  width: width,
                                  decoration: primaryDecoration(),
                                  padding: EdgeInsets.only(
                                    left: MediaQuery.of(context).size.width * 0.03,
                                  ),
                                  child: Padding(
                                    padding: EdgeInsets.only(
                                      left: MediaQuery.of(context).size.width * 0.015,
                                      right: MediaQuery.of(context).size.width * 0.03,
                                      top: MediaQuery.of(context).size.height * 0.015,
                                    ),
                                    child: Column(
                                      children: [
                                        Row(
                                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                          children: [
                                            Text(
                                              "Authorizer List",
                                              style: setTitleStyle(context)
                                                  .copyWith(fontWeight: FontWeight.bold),
                                            ),
                                            Container(
                                              child: Text(viewDataObj?.authorizationCriteria ?? ''),
                                            )
                                          ],
                                        ),
                                        const Divider(thickness: 1.5, endIndent: 10),
                                        ListView.builder(
                                            itemCount: viewDataObj!.authUserStatus!.length,
                                            shrinkWrap: true,
                                            physics: const NeverScrollableScrollPhysics(),
                                            itemBuilder: (context, index) {
                                              var authData = viewDataObj!.authUserStatus![index];
                                              var authStatus =
                                                  viewDataObj!.authUserStatus![index].authstatus;
                                              return ListTile(
                                                contentPadding: const EdgeInsets.all(0),
                                                leading: UserImageAlt(
                                                  authData.displayName ?? "",
                                                  MediaQuery.of(context).size.width * 0.04,
                                                  radius: MediaQuery.of(context).size.width * 0.061,
                                                ),
                                                title: Row(
                                                  children: [
                                                    Flexible(
                                                      child: Text(
                                                        "${authData.displayName}",
                                                        style: setTitleStyle(context),
                                                      ),
                                                    ),
                                                    InkWell(
                                                        onTap: () async {
                                                          var result = await checkConnectivity();
                                                          if (result) {
                                                            Navigator.push(
                                                              context,
                                                              MaterialPageRoute(
                                                                builder: (context) =>
                                                                    UserInfoScreen(
                                                                  userId: authData.userMasterID,
                                                                ),
                                                              ),
                                                            );
                                                          } else {
                                                            connectionToast(context);
                                                          }
                                                        },
                                                        child: Padding(
                                                          padding: const EdgeInsets.only(left: 4.0),
                                                          child: const Icon(
                                                            Icons.info_outline,
                                                            color: AppColors.infoIconColor,
                                                            size: 20,
                                                          ),
                                                        )),
                                                  ],
                                                ),
                                                subtitle: (authData.remarks != null &&
                                                        authData.remarks
                                                            .toString()
                                                            .trim()
                                                            .isNotEmpty)
                                                    ? Text(
                                                        "Remarks : ${authData.remarks ?? ''}",
                                                        style: setSubTitleStyle(context),
                                                      )
                                                    : SizedBox.shrink(),
                                                trailing: Container(
                                                  padding: EdgeInsets.symmetric(
                                                      vertical: 6, horizontal: 8),
                                                  decoration: BoxDecoration(
                                                    borderRadius: BorderRadius.circular(10.0),
                                                    color: authStatus == 0
                                                        ? Colors.red
                                                        : authStatus == 1
                                                            ? Colors.green
                                                            : Colors.yellowAccent.shade700,
                                                  ),
                                                  child: Text(
                                                      authStatus == 0
                                                          ? "Rejected"
                                                          : authStatus == 1
                                                              ? "Approved"
                                                              : "Pending",
                                                      style: setButtonTextStyle(context)),
                                                ),
                                              );
                                            }),
                                      ],
                                    ),
                                  ),
                                ),
                              ),
                            )
                          : Container(),
                    ],
                  ),
                  const SizedBox(
                    height: 5,
                  ),
                ],
              ),
            ),
    );
  }

  Widget getWidget(String image, String title, String value) {
    double height = MediaQuery.of(context).size.height;
    double width = MediaQuery.of(context).size.width;
    return Padding(
      padding: EdgeInsets.symmetric(
        horizontal: responsiveUi().adjustWidth(width) * 0.015,
        vertical: responsiveUi().adjustHeight(height) * 0.01,
      ),
      child: Row(
        children: [
          Image.asset(
            image,
            width: responsiveUi().IncreaseWidth(width) * 0.05,
            fit: BoxFit.cover,
            errorBuilder: (context, obj, stacktrace) {
              return const Icon(Icons.error);
            },
          ),
          Padding(
            padding: EdgeInsets.symmetric(
              horizontal: MediaQuery.of(context).size.width * 0.015,
            ),
            child: Text(
              "$title",
              style: setTitleStyle(context),
            ),
          ),
          Expanded(
              child: Text(
            "$value",
            style: setTitleStyle(context),
            overflow: TextOverflow.fade,
          )),
        ],
      ),
    );
  }

  Widget CustomCard({required IconData icon, required String title}) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.center,
      mainAxisAlignment: MainAxisAlignment.start,
      children: [
        Icon(
          icon,
          size: MediaQuery.of(context).size.width / 14,
          color: Colors.grey,
        ),
        const SizedBox(width: 10),
        Expanded(
          child: Text(
            "${title}",
            style: setTitleStyle(context),
            overflow: TextOverflow.ellipsis,
          ),
        )
      ],
    );
  }
}
