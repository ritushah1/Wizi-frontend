import 'dart:convert';
import 'dart:io';
import 'package:flutter/cupertino.dart';
import 'package:hrms/custom_widgets/custom_form_field.dart';
import 'package:hrms/mixins/connectivity_mixin.dart';
import 'package:hrms/provider/permission/field_visibility_provider.dart';
import 'package:open_file/open_file.dart';
import 'package:path_provider/path_provider.dart';
import 'package:flutter/material.dart';
import 'package:flutter/scheduler.dart';
import 'package:provider/provider.dart';
import 'package:share_plus/share_plus.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:hrms/base/app_colors.dart';
import 'package:hrms/base/common_methods.dart';
import 'package:hrms/base/common_ui_methods.dart';
import 'package:hrms/base/req_constants.dart';
import 'package:hrms/base/session_expire_alert.dart';
import 'package:hrms/custom_widgets/misc/empty_widget.dart';
import 'package:hrms/main.dart';
import 'package:hrms/network/network.dart';
import 'package:hrms/responsive_ui/responsive_ui.dart';

import 'components/filter.dart';
import 'models/biometric_by_company_model.dart' as bi;
import 'models/unassigned_biometric_list_model.dart';

class UnassignBiometricCodeScreen extends StatefulWidget {
  const UnassignBiometricCodeScreen({super.key});

  @override
  State<UnassignBiometricCodeScreen> createState() => _UnassignBiometricCodeScreenState();
}

class _UnassignBiometricCodeScreenState extends State<UnassignBiometricCodeScreen> with ConnectivityMixin {
  bool _loading = true;
  List<Data> dataList = [];
  List<bi.Data> bioMetricList = [];
  int _page = 1;
  int totalCount = 0;
  late int _selectedCompany;
  var scrollController = ScrollController();
  final TextEditingController _biometricController = TextEditingController();

  @override
  void initState() {
    super.initState();
    SchedulerBinding.instance.addPostFrameCallback((_) async {
      scrollController.addListener(pagination);
      SharedPreferences pref = await SharedPreferences.getInstance();
      _selectedCompany = pref.getInt("companyId")!;
      await _loadBiometricData();
      await _loadData();
    });
  }

  @override
  void dispose() {
    scrollController.removeListener(pagination);
    scrollController.dispose();
    super.dispose();
  }

  @override
  Future<void> onConnectionRestored() async {
    _loadData();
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

  Future<void> _loadBiometricData() async {
    setState(() {
      _loading = true;
    });
    var result = await checkConnectivity();

    if (result) {
      String url = "${AppColors.baseURL}$allChildParentCompanyBiometricIntegrationDropdownUrl";

      Map req = {
        "page": "",
        "limit": "",
        paramCompanyMasterId: _selectedCompany,
      };

      await Network.postRequest<bi.BiometricByCompanyModel>(
        url: url,
        body: jsonEncode(req),
        fromJson: (json) => bi.BiometricByCompanyModel.fromJson(json),
      ).then((resp) {
        if (resp.status == 200) {
          bioMetricList.clear();

          resp.data?.forEach((element) {
            bioMetricList.add(element);
          });
        } else if (resp.status == sessionTimeout) {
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

  Future<void> _loadData() async {
    setState(() {
      _loading = true;
    });
    var result = await checkConnectivity();

    if (result) {
      String url = "${AppColors.baseURL}biometricintegration/v1/checkunassignedEmployeeCodeData";

      Map req = {
        "page": _page,
        "limit": 10,
        "biometricSerialNo": bioMetricList
            .map(
              (e) => {
                "companyName": e.companyName,
                "companyMasterID": e.companyMasterID,
                "biometricSerialNo": e.biometricSerialNo,
                "displayText": e.displayText,
                "selectedAllGroup": "All"
              },
            )
            .toList(),
        paramCompanyMasterId: _selectedCompany,
        "exportData": false,
      };

      await Network.postRequest<UnAssignedBiometricListModel>(
        url: url,
        body: jsonEncode(req),
        fromJson: (json) => UnAssignedBiometricListModel.fromJson(json),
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
                          itemCount: dataList.length + 1,
                          controller: scrollController,
                          shrinkWrap: true,
                          itemBuilder: (context, index) {
                            if (index == dataList.length) {
                              return SizedBox(height: MediaQuery.of(context).size.width * 0.15);
                            }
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
                                          "assets/images/biometric_type.png",
                                          "Employee Code",
                                          dataList[index].employeeCode ?? "",
                                        ),
                                        _getField(
                                          "assets/images/barcode.png",
                                          "Serial No",
                                          dataList[index].serialnumber ?? "",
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
      floatingActionButton: SizedBox(
        height: MediaQuery.of(context).size.width * 0.12,
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Visibility(
              visible: dataList.isNotEmpty,
              child: FloatingActionButton(
                  heroTag: 'unassignBiometric',
                  onPressed: () {
                    showDialog(
                      context: context,
                      builder: (context) {
                        return StatefulBuilder(
                          builder: (context, dialogState) => AlertDialog(
                            insetPadding: setPaddingStyle(context),
                            shape: const RoundedRectangleBorder(
                              borderRadius: BorderRadius.all(
                                Radius.circular(15.0),
                              ),
                            ),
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
                              _loading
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
                                        Text(
                                          "Download Or Share Excel File",
                                          style: setTitleStyle(context),
                                        ),
                                        SizedBox(height: height * 0.02),
                                        Padding(
                                          padding: const EdgeInsets.all(8.0),
                                          child: Row(
                                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                            children: [
                                              ElevatedButton.icon(
                                                onPressed: () async {
                                                  dialogState(() {});
                                                  setState(() {
                                                    _loading = true;
                                                  });
                                                  downloadAndSaveExcel(true);

                                                  Navigator.pop(context);
                                                },
                                                icon: const Icon(Icons.download),
                                                label: const Text("Download"),
                                              ),
                                              ElevatedButton.icon(
                                                onPressed: () async {
                                                  dialogState(() {});
                                                  setState(() {
                                                    _loading = true;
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
                      },
                    );
                  },
                  backgroundColor: AppColors.primaryColor,
                  foregroundColor: AppColors.primaryColor,
                  child: const Icon(
                    Icons.download,
                    color: Colors.white,
                  )),
            ),
            FloatingActionButton(
                heroTag: 'unassign_biometric_filter',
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
                              content: _biometricFilter(),
                            ));
                    if (data != null) {
                      bioMetricList = data['id'];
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

  Future<void> downloadAndSaveExcel(bool isDownload) async {
    var result = await checkConnectivity();
    if (result) {
      setState(() {
        _loading = true;
      });

      String url = "${AppColors.baseURL}biometricintegration/v1/checkunassignedEmployeeCodeData";

      Map req = {
        "page": _page,
        "limit": 10,
        "biometricSerialNo": bioMetricList
            .map(
              (e) => {
                "companyName": e.companyName,
                "companyMasterID": e.companyMasterID,
                "biometricSerialNo": e.biometricSerialNo,
                "displayText": e.displayText,
                "selectedAllGroup": "All"
              },
            )
            .toList(),
        paramCompanyMasterId: _selectedCompany,
        "exportData": true,
      };
      await Network().downloadGatePassSheet(url, jsonEncode(req)).then((resp) async {
        String timestamp = DateTime.now().millisecondsSinceEpoch.toString();
        final directory = await getTemporaryDirectory();
        final filePath = "${directory.path}/UnAssignBiometricSheet_$timestamp.xlsx";
        final file = File(filePath);
        try {
          await file.writeAsBytes(resp.bodyBytes!);
          if (isDownload) {
            OpenFile.open(file.path);
          } else {
            Share.shareXFiles([XFile(filePath)], text: 'Excel Sheet');
          }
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
        if (mounted) {
          setState(() {
            _loading = false;
          });
        }
        if (mounted) customToast("Error : ${e.toString()}");
      });
    } else {
      setState(() {
        _loading = false;
      });

      connectionToast(context);
    }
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
            value,
            style: setTitleStyle(context),
            overflow: TextOverflow.fade,
          )),
        ],
      ),
    );
  }

  Widget _biometricFilter() {
    return Padding(
      padding: setTextFormPaddingStyle(context),
      child: KFormField(
        controller: _biometricController,
        readOnly: true,
        maxLines: 4,
        onTap: () async {
          var data = await Navigator.push(
              context,
              MaterialPageRoute(
                builder: (context) => BiometricListFilter(),
              ));
          if (data != null) {
            FilterBiometricData mydata = data as FilterBiometricData;
            bioMetricList = mydata.selectedIds;
            _biometricController.text = mydata.selectedUsers.join("\n");
          }
        },
        label: "Select Biometric",
        suffix: Icon(
          Icons.arrow_forward_ios,
          size: MediaQuery.of(context).size.height * 0.025,
        ),
      ),
    );
  }
}
