import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:flutter/scheduler.dart';
import 'package:hrms/base/app_colors.dart';
import 'package:hrms/base/common_methods.dart';
import 'package:hrms/base/common_ui_methods.dart';
import 'package:hrms/base/constants.dart';
import 'package:hrms/base/image_constants.dart';
import 'package:hrms/base/req_constants.dart';
import 'package:hrms/base/session_expire_alert.dart';
import 'package:hrms/custom_widgets/company_filter/singleCompanyFilter.dart';
import 'package:hrms/custom_widgets/custom_elevated_btn.dart';
import 'package:hrms/custom_widgets/misc/empty_widget.dart';
import 'package:hrms/main.dart';
import 'package:hrms/mixins/connectivity_mixin.dart';
import 'package:hrms/network/network.dart';
import 'package:hrms/provider/permission/field_visibility_provider.dart';
import 'package:hrms/responsive_ui/responsive_ui.dart';
import 'package:provider/provider.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../../../../models/menu/HR_Dashboard/tab_view/hr_expiry_org_doc_model.dart';
import '../../../../provider/permission/permission_provider.dart';

class ExpiryOrgDocumentScreen extends StatefulWidget {
  const ExpiryOrgDocumentScreen({super.key});

  @override
  State<ExpiryOrgDocumentScreen> createState() => _ExpiryOrgDocumentScreenState();
}

class _ExpiryOrgDocumentScreenState extends State<ExpiryOrgDocumentScreen> with ConnectivityMixin {
  bool _loading = false;
  List<Data> dataList = [];
  int _page = 1;
  int totalCount = 0;
  late int _selectedCompany;
  var scrollController = ScrollController();

  @override
  void dispose() {
    scrollController.removeListener(pagination);
    scrollController.dispose();
    super.dispose();
  }

  @override
  void initState() {
    setState(() {
      _loading = true;
    });
    super.initState();
    SchedulerBinding.instance.addPostFrameCallback((_) async {
      scrollController.addListener(pagination);
      SharedPreferences pref = await SharedPreferences.getInstance();
      _selectedCompany = pref.getInt("companyId")!;
      await _loadPermissionData();
      var result = await checkConnectivity();
      if (result) {
        await _loadData();
      } else {
        if (mounted) {
          connectionToast(context);
        }
      }
    });
  }

  @override
  Future<void> onConnectionRestored() async {
    _loadData();
  }

  bool isView = false;

  _loadPermissionData() async {
    setState(() {
      _loading = true;
    });

    var provider = Provider.of<PermissionProvider>(context, listen: false);

    await provider.objPermissions!.then((resp) {
      if (resp.status == 200) {
        resp.data?.forEach((value) {
          if (value.formName == "EmployeeMaster") {
            if (value.operationName!.contains(viewPermission)) {
              isView = true;
            }
          }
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
        customToast(resp.message.toString());
      }
    }).catchError((e) {
      if (mounted)
        setState(() {
          _loading = false;
        });
      if (mounted) customToast(e.toString());
    });
  }

  Future<void> pagination() async {
    if ((scrollController.position.pixels == scrollController.position.maxScrollExtent) &&
        (dataList.length < totalCount)) {
      var result = await checkConnectivity();
      if (result) {
        setState(() {
          _loading = true;
          _page += 1;
        });
        await _loadData();
      } else {
        connectionToast(context);
      }
    }
  }

  _loadData() async {
    setState(() {
      _loading = true;
    });
    var result = await checkConnectivity();

    if (result) {
      String url = AppColors.baseURL + "organizationDocuments/v1/getAllOrganizationDocuments";

      Map req = {
        "page": _page,
        "limit": 10,
        paramCompanyMasterId: _selectedCompany,
        "expiryDays": 7,
      };

      await Network.postRequest<HrExpiryOrgDocModel>(
        url: url,
        body: jsonEncode(req),
        fromJson: (json) => HrExpiryOrgDocModel.fromJson(json),
      ).then((resp) {
        if (resp.status == 200) {
          if (totalCount == 0) {
            dataList.clear();
          }
          totalCount = resp.totalcount ?? 0;
          resp.data?.forEach((element) {
            dataList.add(element);
          });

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
        }
      }).catchError((e) {
        if (mounted) {
          setState(() {
            _loading = false;
          });
          customToast(AppColors.serverError);
        }
      });
    } else {
      if (mounted) {
        setState(() {
          _loading = false;
        });
        connectionToast(context);
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    double height = MediaQuery.of(context).size.height;
    final profileFields = Provider.of<ProfileFieldsProvider>(context);

    return Scaffold(
      body: Stack(
        children: [
          Visibility(
            visible: !_loading,
            child: Column(
              children: [
                dataList.isNotEmpty
                    ? Expanded(
                        child: ListView.builder(
                          itemCount: dataList.length,
                          controller: scrollController,
                          shrinkWrap: true,
                          itemBuilder: (context, index) {
                            return Column(
                              children: [
                                countWidget(index, totalCount, context),
                                Padding(
                                  padding: const EdgeInsets.symmetric(horizontal: 8),
                                  child: Container(
                                    padding: const EdgeInsets.symmetric(vertical: 4, horizontal: 15),
                                    decoration: primaryDecoration(),
                                    child: Column(
                                      children: [
                                        _getField(
                                          "assets/images/my_resignation.png",
                                          "Document Name",
                                          "${dataList[index].documentName}",
                                        ),
                                        _getField(
                                          icRemark,
                                          "Description",
                                          "${dataList[index].documentName}",
                                        ),
                                        _getField(
                                          "assets/images/date.png",
                                          "Expiry Date",
                                          "${dataList[index].expireDate}",
                                        ),
                                        _getField(
                                          "assets/images/customer.png",
                                          "Created By",
                                          "${dataList[index].createdBy?.displayName ?? ''}",
                                        ),
                                        _getField(
                                          "assets/images/date.png",
                                          "Created At",
                                          "${formatIndianDateAndTime(dataList[index].createdAt)}",
                                        ),
                                      ],
                                    ),
                                  ),
                                ),
                                paddingWidget(index, totalCount)
                              ],
                            );
                          },
                        ),
                      )
                    : Visibility(
                        visible: !_loading,
                        child: const Expanded(
                          child: Center(
                            child: EmptyWidget(
                              msg: "Data not found",
                            ),
                          ),
                        ),
                      ),
              ],
            ),
          ),
          Visibility(
            visible: _loading,
            child: loadingProgressbar(),
          ),
        ],
      ),
      floatingActionButton: Container(
        height: MediaQuery.of(context).size.width * 0.12,
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            FloatingActionButton(
                heroTag: 'differenttoo',
                onPressed: () async {
                  var result = await checkConnectivity();
                  if (result) {
                    var data = await showDialog(
                        context: context,
                        barrierDismissible: false,
                        builder: (BuildContext context) => AlertDialog(
                            title: Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                Text(
                                  "Filter",
                                  style: setFilterTextStyle(context),
                                  textAlign: TextAlign.start,
                                ),
                                setCloseIconStyle(context),
                              ],
                            ),
                            insetPadding: setPaddingStyle(context),
                            shape: const RoundedRectangleBorder(
                              borderRadius: BorderRadius.all(
                                Radius.circular(15.0),
                              ),
                            ),
                            content: const SingleCompanyFilter()));
                    if (data != null) {
                      _selectedCompany = data['id'];
                      if (mounted)
                        setState(() {
                          _loading = true;
                        });
                      totalCount = 0;
                      _page = 1;
                      await _loadData();
                    }
                  } else {
                    customToast(AppColors.connectError);
                  }
                },
                backgroundColor: AppColors.primaryColor,
                foregroundColor: AppColors.primaryColor,
                child: const Icon(
                  Icons.filter_alt,
                  color: Colors.white,
                )),
          ],
        ),
      ),
    );
  }

  Widget _getField(String image, String title, String value) {
    double height = MediaQuery.of(context).size.height;
    double width = MediaQuery.of(context).size.width;
    return Padding(
      padding: EdgeInsets.symmetric(
        horizontal: responsiveUi().adjustWidth(width) * 0.015,
        vertical: responsiveUi().adjustHeight(height) * 0.01,
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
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
              "$title :",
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
}
