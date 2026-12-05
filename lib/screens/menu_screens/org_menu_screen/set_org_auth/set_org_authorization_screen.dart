import 'dart:convert';
import 'dart:io';
import 'package:dropdown_search/dropdown_search.dart';
import 'package:flutter/cupertino.dart';
import 'package:hrms/provider/permission/field_visibility_provider.dart';
import 'package:hrms/screens/menu_screens/org_menu_screen/set_org_auth/models/set_auth_org_list_model.dart' as al;
import 'package:open_file/open_file.dart';
import 'package:path_provider/path_provider.dart';
import 'package:provider/provider.dart';
import 'package:share_plus/share_plus.dart';
import 'package:hrms/base/common_methods.dart';
import 'package:flutter/material.dart';
import 'package:flutter/scheduler.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:hrms/base/common_ui_methods.dart';
import 'package:hrms/base/constants.dart';
import 'package:hrms/base/dialog_utils.dart';
import 'package:hrms/base/image_constants.dart';
import 'package:hrms/base/req_constants.dart';
import 'package:hrms/base/session_expire_alert.dart';
import 'package:hrms/custom_widgets/misc/empty_widget.dart';
import 'package:hrms/main.dart';
import 'package:hrms/network/network.dart';
import 'package:hrms/provider/permission/permission_provider.dart';
import 'package:hrms/screens/menu_screens/org_menu_screen/set_authorization/components/set_auth_filter.dart';
import 'package:hrms/custom_widgets/user_info/user_info_screen.dart';
import '../../../../base/app_colors.dart';
import '../../../../responsive_ui/responsive_ui.dart';
import 'add_org_authorization_screen.dart';
import 'components/set_org_auth_filter.dart';

class SetOrgAuthorizationScreen extends StatefulWidget {
  const SetOrgAuthorizationScreen({super.key});

  @override
  State<SetOrgAuthorizationScreen> createState() => _SetOrgAuthorizationScreenState();
}

class _SetOrgAuthorizationScreenState extends State<SetOrgAuthorizationScreen> {
  bool _loading = true;
  int _page = 1;
  int totalCount = 0;
  var scrollController = ScrollController();
  List<al.Data> dataList = [];
  bool isAdd = false;
  bool isEdit = false;
  bool isDelete = false;
  bool isView = false;
  int? companyId;
  int? branchId;
  int? siteId;

  @override
  void dispose() {
    scrollController.removeListener(pagination);
    scrollController.dispose();
    super.dispose();
  }

  @override
  void initState() {
    super.initState();
    SchedulerBinding.instance.addPostFrameCallback((_) async {
      scrollController.addListener(pagination);
      setState(() {
        _loading = true;
      });
      var result = await checkConnectivity();
      if (result) {
        await _loadPermissionData();
        SharedPreferences prefs = await SharedPreferences.getInstance();
        companyId = prefs.getInt("companyId");
        await _loadData();
      } else {
        setState(() {
          _loading = false;
        });
        connectionToast(context);
      }
    });
  }

  _loadPermissionData() async {
    setState(() {
      _loading = true;
    });

    var provider = Provider.of<PermissionProvider>(context, listen: false);

    await provider.objPermissions!.then((resp) {
      if (resp.status == 200) {
        resp.data!.forEach((value) {
          if (value.formName == "OrganizationAuthorization") {
            if (value.operationName!.contains(createPermission)) {
              isAdd = true;
            }
            if (value.operationName!.contains(editPermission)) {
              isEdit = true;
            }
            if (value.operationName!.contains(viewPermission)) {
              isView = true;
            }
            if (value.operationName!.contains(deletePermission)) {
              isDelete = true;
            }
          }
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

        if (mounted) customToast(resp.message.toString());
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
        setState(() {
          _loading = false;
        });
      }
    }
  }

  _loadData() async {
    setState(() {
      _loading = true;
    });
    var result = await checkConnectivity();
    if (result) {
      String url = AppColors.baseURL + "organizationAuthorization/v1/getalldata";
      Map req = {
        "page": _page,
        "limit": 10,
        paramCompanyMasterId: companyId,
        "branchMasterID": branchId,
        "exportData": false,
        "orgAuthorizationTypeID": null,
        "siteID": siteId
      };

      await Network.postRequest<al.SetAuthOrgListModel>(
        url: url,
        body: jsonEncode(req),
        fromJson: (json) => al.SetAuthOrgListModel.fromJson(json),
      ).then((resp) {
        if (resp.status == 200) {
          if (totalCount == 0) {
            dataList.clear();
            totalCount = resp.totalcount!;
          }
          resp.data!.forEach((element) {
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
        if (mounted)
          setState(() {
            _loading = false;
          });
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
    final profileFields = Provider.of<ProfileFieldsProvider>(context);
    return Scaffold(
      appBar: AppBar(
        title: Text(
          "Set Organization Authorization",
          style: setAppBarStyle(context),
        ),
        centerTitle: true,
        leadingWidth: MediaQuery.of(context).size.width * 0.10,
        toolbarHeight: responsiveUi().adjustHeight(height) * 0.05,
        iconTheme: setIconThemeStyle(context),
        actions: [
          Visibility(
            visible: isAdd,
            child: setActionIconStyle(
              context,
              icon: Icons.add,
              onTap: () async {
                var result = await checkConnectivity();
                if (result) {
                  Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => AEOrgAuthorizationScreen(
                          cmpId: companyId,
                        ),
                      )).then((data) async {
                    if (data == true) {
                      dataList.clear();
                      _page = 1;
                      totalCount = 0;
                      _loading = true;
                      await _loadData();
                    }
                  });
                } else {
                  if (mounted) customToast(AppColors.connectError);
                }
              },
            ),
          ),
          setActionIconStyle(
            context,
            icon: Icons.filter_alt_sharp,
            onTap: () async {
              var data = await showDialog(
                  context: context,
                  barrierDismissible: false,
                  builder: (BuildContext context) => AlertDialog(
                        title: Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Flexible(
                              child: Text(
                                "Set Organization Authorization Filter",
                                style: setFilterTextStyle(context),
                                textAlign: TextAlign.start,
                              ),
                            ),
                            setCloseIconStyle(context),
                          ],
                        ),
                        insetPadding: setPaddingStyle(context),
                        shape: const RoundedRectangleBorder(borderRadius: BorderRadius.all(Radius.circular(15.0))),
                        content: const SetOrgAuthFilter(),
                      ));
              if (data != null) {
                siteId = data['siteId'];
                branchId = data['branchId'];
                companyId = data['companyId'];
                _page = 1;
                totalCount = 0;
                await _loadData();
              }
            },
          ),
          Visibility(
            visible: dataList.isNotEmpty,
            child: setActionIconStyle(context, icon: Icons.download, onTap: () {
              bool loading = false;
              showDialog(
                  context: context,
                  builder: (context) {
                    return StatefulBuilder(
                      builder: (context, dialogState) => AlertDialog(
                        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
                        title: Column(
                          children: [
                            Row(
                              crossAxisAlignment: CrossAxisAlignment.end,
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                Flexible(
                                  child: SizedBox(
                                    child: Image.asset(
                                      'assets/images/login_icon.png',
                                      height: 50,
                                      width: 200,
                                    ),
                                  ),
                                ),
                                IconButton(
                                    onPressed: () {
                                      Navigator.pop(context);
                                    },
                                    icon: const Icon(Icons.close))
                              ],
                            ),
                            const Padding(
                              padding: EdgeInsets.symmetric(vertical: 5.0),
                              child: Divider(
                                thickness: 1,
                              ),
                            ),
                          ],
                        ),
                        actions: [
                          loading
                              ? const Padding(
                                  padding: EdgeInsets.symmetric(vertical: 30.0),
                                  child: Center(
                                    child: CircularProgressIndicator(),
                                  ),
                                )
                              : Column(
                                  mainAxisAlignment: MainAxisAlignment.start,
                                  crossAxisAlignment: CrossAxisAlignment.center,
                                  children: [
                                    Padding(
                                      padding: const EdgeInsets.all(8.0),
                                      child: Row(
                                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                        children: [
                                          ElevatedButton.icon(
                                            onPressed: () async {
                                              FocusScope.of(context).unfocus();
                                              dialogState(() {});
                                              setState(() {
                                                loading = true;
                                              });
                                              downloadAndSaveExcel(true);

                                              Navigator.pop(context);
                                            },
                                            icon: const Icon(Icons.download),
                                            label: const Text("Download"),
                                          ),
                                          ElevatedButton.icon(
                                            onPressed: () async {
                                              FocusScope.of(context).unfocus();
                                              dialogState(() {});
                                              setState(() {
                                                loading = true;
                                              });
                                              downloadAndSaveExcel(false);
                                              Navigator.pop(context);
                                            },
                                            icon: const Icon(Icons.share),
                                            label: const Text("Share"),
                                          ),
                                        ],
                                      ),
                                    ),
                                  ],
                                ),
                        ],
                      ),
                    );
                  });
            }),
          ),
        ],
      ),
      body: Stack(
        children: [
          Visibility(
            visible: dataList.isNotEmpty && isView,
            child: ListView.builder(
              shrinkWrap: true,
              controller: scrollController,
              itemCount: dataList.length,
              itemBuilder: (context, index) {
                return _getAuthList(index, profileFields);
              },
            ),
          ),
          Visibility(
              visible: dataList.isEmpty && isView && !_loading, child: const EmptyWidget(msg: 'No data available!')),
          Visibility(
            visible: !isView && !_loading,
            child: const Padding(
              padding: EdgeInsets.all(8.0),
              child: EmptyWidget(msg: 'You have no permission to access the Auth data!'),
            ),
          ),
          Visibility(visible: _loading, child: loadingProgressbar())
        ],
      ),
    );
  }

  Future<void> downloadAndSaveExcel(bool isDownload) async {
    var result = await checkConnectivity();
    if (result) {
      setState(() {
        _loading = true;
      });

      String url = AppColors.baseURL + "organizationAuthorization/v1/getalldata";

      Map req = {
        "page": _page,
        "limit": 10,
        paramCompanyMasterId: companyId,
        "branchMasterID": branchId,
        "exportData": true,
        "orgAuthorizationTypeID": null,
        "siteID": siteId
      };

      await Network().downloadGatePassSheet(url, jsonEncode(req)).then((resp) async {
        String timestamp = DateTime.now().millisecondsSinceEpoch.toString();
        final directory = await getTemporaryDirectory();
        final filePath = "${directory.path}/Authorization_$timestamp.xlsx";
        final file = File(filePath);
        try {
          await file.writeAsBytes(resp.bodyBytes!);
          if (isDownload)
            OpenFile.open(file.path);
          else
            Share.shareXFiles([XFile(filePath)], text: 'Organization Authorization Excel Sheet');
        } catch (e) {
          ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(
              content: Text('Error saving or opening file'),
              duration: Duration(seconds: 1),
            ),
          );
        }
        setState(() {
          _loading = false;
        });
      }).catchError((e) {
        if (mounted)
          setState(() {
            _loading = false;
          });
        if (mounted) customToast("Error : ${e.toString()}");
      });
    } else {
      setState(() {
        _loading = false;
      });

      connectionToast(context);
    }
  }

  _getAuthList(int index, ProfileFieldsProvider profileFields) {
    double height = MediaQuery.of(context).size.height;
    double width = MediaQuery.of(context).size.width;
    return Column(
      children: [
        countWidget(index, totalCount, context),
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 8),
          child: Dismissible(
            key: Key(dataList[index].toString()),
            confirmDismiss: (direction) async {
              if (direction == DismissDirection.startToEnd) {
                showOkCancelAlertDialog(
                    context: context,
                    message: "Are you sure to delete this data?",
                    okButtonTitle: 'Yes',
                    okButtonAction: () {
                      if (isDelete) {
                        _delete(dataList[index].organizationAuthorizationID, dataList[index].branchMasterID);
                      } else {
                        customToast("You have no permission to delete the Auth");
                      }
                    },
                    cancelButtonAction: () {});
              } else if (direction == DismissDirection.endToStart) {
                if (isEdit) {
                  var result = await checkConnectivity();
                  if (result) {
                    Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) => AEOrgAuthorizationScreen(
                            isEdit: true,
                            orgAuthId: dataList[index].organizationAuthorizationID,
                            cmpId: companyId,
                          ),
                        )).then((data) async {
                      if (data == true) {
                        dataList.clear();
                        setState(() {
                          _loading = true;
                        });
                        _page = 1;
                        totalCount = 0;
                        await _loadData();
                      }
                    });
                  } else {
                    if (mounted) customToast(AppColors.connectError);
                  }
                } else {
                  customToast("You have no permission to Edit the Auth");
                }
              }
              return null;
            },
            background: Container(
              color: Colors.red,
              child: Padding(
                padding: const EdgeInsets.all(8.0),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    SizedBox(
                      width: responsiveUi().IncreaseWidth(width) * 0.012,
                      child: Center(
                        child: Icon(
                          Icons.delete,
                          size: responsiveUi().adjustWidth(width) * 0.07,
                          color: Colors.white,
                        ),
                      ),
                    ),
                    SizedBox(height: MediaQuery.of(context).size.height * 0.01),
                    SizedBox(
                      width: responsiveUi().IncreaseWidth(width) * 0.09,
                      child: Center(
                        child: Text(
                          'Delete',
                          style: TextStyle(
                            color: Colors.white,
                            fontSize: responsiveUi().adjustWidth(width) * 0.030,
                          ),
                          overflow: TextOverflow.ellipsis,
                        ),
                      ),
                    )
                  ],
                ),
              ),
            ),
            secondaryBackground: Container(
              color: Colors.green,
              child: Padding(
                padding: const EdgeInsets.all(8.0),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  crossAxisAlignment: CrossAxisAlignment.end,
                  children: [
                    SizedBox(
                      width: responsiveUi().IncreaseWidth(width) * 0.09,
                      child: Center(
                        child: Icon(
                          Icons.edit,
                          size: responsiveUi().adjustWidth(width) * 0.07,
                          color: Colors.white,
                        ),
                      ),
                    ),
                    SizedBox(height: MediaQuery.of(context).size.height * 0.01),
                    SizedBox(height: MediaQuery.of(context).size.height * 0.01),
                    SizedBox(
                      width: responsiveUi().IncreaseWidth(width) * 0.09,
                      child: Center(
                        child: Text(
                          'Edit',
                          style: TextStyle(
                            color: Colors.white,
                            fontSize: responsiveUi().adjustWidth(width) * 0.030,
                          ),
                          overflow: TextOverflow.ellipsis,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
            child: Container(
                padding: EdgeInsets.only(left: MediaQuery.of(context).size.width * 0.02),
                decoration: primaryDecoration(),
                child: Column(
                  children: [
                    if (profileFields.shouldShow(ProfileFieldKeys.company))
                      _getField(
                        icCompanyName,
                        "Company ",
                        dataList[index].branchMaster?.companyMaster?.companyName ?? '',
                      ),
                    if (profileFields.shouldShow(ProfileFieldKeys.company))
                      Divider(
                        thickness: 1.5,
                      ),
                    if (profileFields.shouldShow(ProfileFieldKeys.branch))
                      _getField(
                        icBranchIcon,
                        "Branch",
                        dataList[index].branchMaster?.branchName ?? "",
                      ),
                    _getField(
                      assignment,
                      "Site Name",
                      dataList[index].site?.siteName ?? '',
                    ),
                    _getField(
                      auth,
                      "Auth Criteria",
                      "${dataList[index].authorizationCriteriaMaster!.authorizationCriteria == null || dataList[index].authorizationCriteriaMaster!.authorizationCriteria! == "" ? "" : dataList[index].authorizationCriteriaMaster!.authorizationCriteria}",
                    ),
                    _getField(
                      assignment,
                      "Org Auth Type",
                      dataList[index].orgAuthorizationType?.orgAuthorizationType ?? '',
                    ),
                  ],
                )),
          ),
        ),
        paddingWidget(index, totalCount)
      ],
    );
  }

  Widget _getField(String image, String title, String value) {
    double height = MediaQuery.of(context).size.height;
    double width = MediaQuery.of(context).size.width;
    return Padding(
      padding: EdgeInsets.symmetric(
        horizontal: responsiveUi().adjustWidth(width) * 0.02,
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

  _delete(String? authId, String? branchId) async {
    var connectivityResult = await checkConnectivity();
    if (connectivityResult) {
      setState(() {
        _loading = true;
      });
      String url = AppColors.baseURL + "organizationAuthorization/v1/deletebyid";
      Map req = {
        "organizationAuthorizationID": authId,
        "branchMasterID": authId,
      };
      await Network().postBaseApiCall(url, jsonEncode(req)).then((resp) {
        if (resp.status == 200) {
          dataList.clear();
          setState(() {
            _loading = false;
          });

          if (mounted) customToast('${resp.message}');

          _page = 1;
          totalCount = 0;
          _loadData();
        } else if (resp.status == sessionTimeout) {
          setState(() {
            _loading = false;
          });
          SessionExpireAlert().show(context);
        } else {
          setState(() {
            _loading = false;
          });
          if (mounted) customToast('${resp.message}');
        }
      }).catchError((e) {
        debugPrint(e.toString());
        if (mounted)
          setState(() {
            _loading = false;
          });
        if (mounted) customToast(e.toString());
      });
    } else {
      if (mounted) customToast(AppColors.connectError);
    }
  }
}
