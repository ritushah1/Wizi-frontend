import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:flutter/scheduler.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:hrms/custom_widgets/custom_form_field.dart';
import 'package:hrms/models/menu/Me menu/address/view_address_model.dart' as address;
import '../../../../base/app_colors.dart';
import '../../../../base/common_methods.dart';
import '../../../../base/common_ui_methods.dart';
import '../../../../base/dialog_utils.dart';
import '../../../../base/session_expire_alert.dart';
import '../../../../custom_widgets/misc/empty_widget.dart';
import '../../../../main.dart';
import '../../../../network/network.dart';
import '../../../../responsive_ui/responsive_ui.dart';
import 'ae_address_screen.dart';

class AddressScreen extends StatefulWidget {
  final int? empid;
  const AddressScreen({super.key, this.empid});

  @override
  State<AddressScreen> createState() => _AddressScreenState();
}

class _AddressScreenState extends State<AddressScreen> {
  bool _loading = true;
  List<address.Data> dataList = [];

  TextEditingController rejectCtrl = TextEditingController();

  @override
  void initState() {
    super.initState();
    SchedulerBinding.instance.addPostFrameCallback((_) async {
      await _loadData();
    });
  }

  _loadData() async {
    var result = await checkConnectivity();
    if (result) {
      String url;
      if (widget.empid != null) {
        url = "${AppColors.baseURL}useraddress//v1/getbyid/${widget.empid.toString()}";
      } else {
        url = "${AppColors.baseURL}myDetails/v1/getMyAddress";
      }

      await Network().addressview(url).then((resp) {
        if (resp.status == 200) {
          dataList.clear();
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
          customToast("Address not found!");
        }
      }).catchError((e) {
        if (mounted)
          setState(() {
            _loading = false;
          });
        if (mounted) customToast(e.toString());
      });
    } else {
      if (mounted)
        setState(() {
          _loading = false;
        });
      connectionToast(context);
    }
  }

  _DeleteData(int i) async {
    var result = await checkConnectivity();
    if (result) {
      setState(() {
        _loading = true;
      });

      String url;
      if (widget.empid != null) {
        url = "${AppColors.baseURL}useraddress/v1/deletebyid";
      } else {
        url = "${AppColors.baseURL}myDetails/v1/deleteMyAddress";
      }

      Map req = {"userAddressID": dataList[i].userAddressID};

      await Network().postBaseApiCall(url, jsonEncode(req)).then((resp) {
        if (resp.status == 200) {
          setState(() {
            dataList.removeAt(i);
          });
          _loadData();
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
          customToast("Address not found!");
        }
      }).catchError((e) {
        if (mounted)
          setState(() {
            _loading = false;
          });
        if (mounted) customToast(e.toString());
      });
    } else {
      connectionToast(context);
    }
  }

  @override
  Widget build(BuildContext context) {
    double height = MediaQuery.of(context).size.height;
    return Scaffold(
      appBar: AppBar(
        title: Text(
          widget.empid != null ? "Assigned Address" : "Address",
          style: setAppBarStyle(context),
        ),
        centerTitle: true,
        leadingWidth: MediaQuery.of(context).size.width * 0.10,
        toolbarHeight: responsiveUi().adjustHeight(height) * 0.05,
        iconTheme: setIconThemeStyle(context),
        actions: [
          setActionIconStyle(context, onTap: () async {
            var result = await checkConnectivity();
            if (result) {
              await Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => AeAddressScreen(
                    isEdit: false,
                    empId: widget.empid,
                  ),
                ),
              ).then((data) {
                if (data == true) {
                  setState(() {
                    _loading = true;
                  });
                  _loadData();
                }
              });
            } else {
              connectionToast(context);
            }
          }, icon: Icons.add)
        ],
      ),
      body: Stack(
        children: [
          Visibility(
              visible: !_loading || dataList.isNotEmpty,
              child: dataList.isNotEmpty
                  ? ListView.builder(
                      shrinkWrap: true,
                      itemCount: dataList.length,
                      itemBuilder: (context, index) {
                        return Address(index);
                      },
                    )
                  : const EmptyWidget(msg: 'No data available!')),
          Visibility(visible: _loading, child: loadingProgressbar())
        ],
      ),
    );
  }

  Widget Address(i) {
    double height = MediaQuery.of(context).size.height;
    double width = MediaQuery.of(context).size.width;
    return Column(
      children: [
        countWidget(i, dataList.length, context),
        Padding(
          padding: EdgeInsets.symmetric(
            horizontal: MediaQuery.of(context).size.width * 0.02,
          ),
          child: Dismissible(
            key: Key(dataList[i].toString()),
            direction: widget.empid != null
                ? DismissDirection.horizontal
                : (dataList[i].verifyStatus != 1 &&
                        (dataList[i].rejectionRemarks!.trim().isNotEmpty || dataList[i].verifyStatus == 2))
                    ? DismissDirection.endToStart
                    : dataList[i].verifyStatus == 0
                        ? DismissDirection.horizontal
                        : DismissDirection.none,
            background: Container(
              color: Colors.red,
              child: Padding(
                padding: const EdgeInsets.all(8.0),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    SizedBox(
                      width: responsiveUi().IncreaseWidth(width) * 0.09,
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
            confirmDismiss: (direction) async {
              if (direction == DismissDirection.startToEnd) {
                if (dataList[i].verifyStatus == 0 || widget.empid != null) {
                  showOkCancelAlertDialog(
                      context: context,
                      message: "Are you sure you want to delete this Address Detail?",
                      okButtonTitle: 'Yes',
                      okButtonAction: () async {
                        setState(() {
                          _loading = true;
                        });
                        var result = await checkConnectivity();
                        if (result) {
                          await _DeleteData(i);
                        } else {
                          connectionToast(context);
                        }
                      },
                      cancelButtonAction: () {});
                } else {
                  return null;
                }
              } else if (direction == DismissDirection.endToStart) {
                if (dataList[i].verifyStatus == 0 || dataList[i].verifyStatus == 2 || widget.empid != null) {
                  var result = await checkConnectivity();
                  if (result) {
                    await Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => AeAddressScreen(
                          isEdit: true,
                          empId: widget.empid,
                          cityId: dataList[i].cityMasterID,
                          countryId: dataList[i].cityMaster?.stateMaster?.countryMasterID,
                          stateId: dataList[i].cityMaster?.stateMasterID,
                          userAddId: dataList[i].userAddressID,
                          isAdmin: widget.empid != null ? true : false,
                        ),
                      ),
                    ).then((data) async {
                      if (data == true) {
                        setState(() {
                          _loading = true;
                        });
                        await _loadData();
                      }
                    });
                  } else {
                    connectionToast(context);
                  }
                }
              }
              return null;
            },
            child: Container(
              decoration: primaryDecoration(),
              padding: EdgeInsets.all(
                MediaQuery.of(context).size.width * 0.02,
              ),
              child: Padding(
                padding: EdgeInsets.all(
                  MediaQuery.of(context).size.width * 0.02,
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Expanded(
                          flex: 1,
                          child: getWidget(
                            "assets/images/placeholder.png",
                            ' Address Type :',
                            dataList[i].addressType == null ? '' : dataList[i].addressType!.toUpperCase(),
                          ),
                        ),
                        dataList[i].verifyStatus == 1
                            ? Container(
                                alignment: Alignment.center,
                                height: height * 0.035,
                                width: width * 0.2,
                                decoration: BoxDecoration(
                                    borderRadius: BorderRadius.circular(10), color: const Color(0xFFDBF9E8)),
                                child: const Text(
                                  "Verified",
                                  style: TextStyle(color: Color(0xFF4FA365), fontSize: 13),
                                ),
                              )
                            : dataList[i].verifyStatus == 2
                                ? Container(
                                    alignment: Alignment.center,
                                    height: height * 0.035,
                                    width: width * 0.2,
                                    decoration: BoxDecoration(
                                        borderRadius: BorderRadius.circular(10), color: const Color(0xFFFFC3BF)),
                                    child: const Text(
                                      "Rejected",
                                      style: TextStyle(color: Color(0xFFF64D43), fontSize: 13),
                                    ),
                                  )
                                : dataList[i].verifyStatus == 0
                                    ? Container(
                                        alignment: Alignment.center,
                                        height: height * 0.035,
                                        width: width * 0.2,
                                        decoration: BoxDecoration(
                                            borderRadius: BorderRadius.circular(10), color: const Color(0xFFFFE5B7)),
                                        child: const Text(
                                          "Pending",
                                          style: TextStyle(color: Color(0xFFFCB63B), fontSize: 13),
                                        ),
                                      )
                                    : const SizedBox()
                      ],
                    ),
                    Row(
                      children: [
                        Expanded(
                          child: getWidget("assets/images/flat.png", "House Number :",
                              "${dataList[i].houseName == null ? "" : dataList[i].houseNumber}"),
                        ),
                        if (dataList[i].status == 0)
                          Padding(
                            padding: const EdgeInsets.only(top: 8.0),
                            child: Container(
                              alignment: Alignment.center,
                              height: height * 0.035,
                              width: width * 0.2,
                              decoration: BoxDecoration(
                                  borderRadius: BorderRadius.circular(10), color: const Color(0xFFFFC3BF)),
                              child: const Text(
                                "Deactivate",
                                style: TextStyle(color: Color(0xFFF64D43), fontSize: 13),
                              ),
                            ),
                          )
                      ],
                    ),
                    SizedBox(height: MediaQuery.of(context).size.height * 0.01),
                    getWidget("assets/images/house.png", "Name :",
                        "${dataList[i].houseName == null ? "" : dataList[i].houseName}"),
                    SizedBox(height: MediaQuery.of(context).size.height * 0.01),
                    getWidget("assets/images/location tracking.png", "Landmark :",
                        "${dataList[i].landmark == null ? "" : dataList[i].landmark}"),
                    SizedBox(height: MediaQuery.of(context).size.height * 0.01),
                    getWidget(
                        "assets/images/franchise.png", "Area :", "${dataList[i].area == null ? "" : dataList[i].area}"),
                    SizedBox(height: MediaQuery.of(context).size.height * 0.01),
                    dataList[i].cityMaster != null
                        ? getWidget("assets/images/city.png", "Country :",
                            "${dataList[i].cityMaster!.cityName == null ? "" : dataList[i].cityMaster!.cityName} , ${dataList[i].cityMaster!.stateMaster!.stateName == null ? "" : dataList[i].cityMaster!.stateMaster!.stateName} , ${dataList[i].cityMaster!.stateMaster!.countryMaster!.countryName == null ? "" : dataList[i].cityMaster!.stateMaster!.countryMaster!.countryName}")
                        : const SizedBox(),
                    dataList[i].cityMaster != null
                        ? SizedBox(height: MediaQuery.of(context).size.height * 0.01)
                        : const SizedBox(),
                    getWidget("assets/images/zipcode.png", "Zipcode :",
                        "${dataList[i].zipcode == null ? "" : dataList[i].zipcode}"),
                    SizedBox(height: MediaQuery.of(context).size.height * 0.01),
                    getWidget("assets/images/officer.png", "Created by :",
                        "${dataList[i].createBy == null ? "" : dataList[i].createBy}"),
                    SizedBox(height: MediaQuery.of(context).size.height * 0.01),
                    if (dataList[i].verifyBy != null && dataList[i].verifyBy != '')
                      getWidget("assets/images/verify.png", "Verified by :",
                          "${dataList[i].verifyBy == null ? "" : dataList[i].verifyBy}"),
                    SizedBox(height: MediaQuery.of(context).size.height * 0.01),
                    if (dataList[i].rejectionRemarks != null &&
                        dataList[i].rejectionRemarks!.isNotEmpty &&
                        dataList[i].verifyStatus == 2)
                      getWidget("assets/images/reject.png", "Rejection Remarks :",
                          "${dataList[i].rejectionRemarks == null ? "" : dataList[i].rejectionRemarks}"),
                    if (dataList[i].verifyStatus == 2) SizedBox(height: MediaQuery.of(context).size.height * 0.01),
                    if (widget.empid != null && widget.empid != "" && dataList[i].verifyStatus == 0)
                      Row(
                        crossAxisAlignment: CrossAxisAlignment.end,
                        mainAxisAlignment: MainAxisAlignment.end,
                        children: [
                          Padding(
                            padding: const EdgeInsets.fromLTRB(0, 0, 6, 6),
                            child: ElevatedButton(
                              style: ElevatedButton.styleFrom(
                                backgroundColor: Colors.green,
                              ),
                              onPressed: () {
                                _acceptDialog(context, i);
                              },
                              child: Padding(
                                padding: const EdgeInsets.fromLTRB(10, 8, 10, 8),
                                child: Text(
                                  "Verify",
                                  style: setButtonTextStyle(context),
                                ),
                              ),
                            ),
                          ),
                          Padding(
                            padding: const EdgeInsets.fromLTRB(0, 0, 6, 6),
                            child: ElevatedButton(
                              style: ElevatedButton.styleFrom(
                                backgroundColor: Colors.red,
                              ),
                              onPressed: () {
                                _rejectDialog(context, i);
                              },
                              child: Padding(
                                padding: const EdgeInsets.fromLTRB(10, 8, 10, 8),
                                child: Text(
                                  "Reject",
                                  style: setButtonTextStyle(context),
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
        ),
        paddingWidget(i, dataList.length)
      ],
    );
  }

  final GlobalKey<FormState> _formKey = GlobalKey<FormState>();

  Future<void> _acceptDialog(BuildContext context, int i) {
    return showDialog<void>(
      context: context,
      barrierDismissible: false,
      builder: (BuildContext context) {
        return AlertDialog(
          title: const Text("Address Verification"),
          content: const Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisSize: MainAxisSize.min,
            children: [
              Text("Are you sure you want to verify address detail?"),
            ],
          ),
          actions: <Widget>[
            // No Button
            TextButton(
              style: TextButton.styleFrom(
                textStyle: Theme.of(context).textTheme.labelLarge,
              ),
              child: const Text('No'),
              onPressed: () {
                Navigator.of(context).pop();
              },
            ),
            // Yes Button
            TextButton(
              style: TextButton.styleFrom(
                textStyle: Theme.of(context).textTheme.labelLarge,
              ),
              child: const Text('Yes'),
              onPressed: () async {
                var result = await checkConnectivity();
                if (result) {
                  await getVerifyReject(i, context, true);
                } else {
                  Navigator.of(context).pop();
                }
              },
            ),
          ],
        );
      },
    );
  }

  Future<void> _rejectDialog(BuildContext context, int i) {
    return showDialog<void>(
      context: context,
      barrierDismissible: false,
      builder: (BuildContext context) {
        return AlertDialog(
          title: const Text("Address Rejection"),
          content: Form(
            key: _formKey,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisSize: MainAxisSize.min,
              children: [
                const Text("Are you sure you want to reject this address?"),
                const SizedBox(
                  height: 15,
                ),
                KFormField(
                    controller: rejectCtrl,
                    minLines: 1,
                    maxLines: 3,
                    label: 'Remark *',
                    validator: (String? args) {
                      if (args!.isEmpty || rejectCtrl.text.trim().isEmpty) {
                        return 'This field is required';
                      } else {
                        return null;
                      }
                    }),
              ],
            ),
          ),
          actions: <Widget>[
            // No Button
            TextButton(
              style: TextButton.styleFrom(
                textStyle: Theme.of(context).textTheme.labelLarge,
              ),
              child: const Text('No'),
              onPressed: () async {
                Navigator.of(context).pop();
                rejectCtrl.clear();
              },
            ),
            // Yes Button
            TextButton(
              style: TextButton.styleFrom(
                textStyle: Theme.of(context).textTheme.labelLarge,
              ),
              child: const Text('Yes'),
              onPressed: () async {
                if (_formKey.currentState!.validate()) {
                  var result = await checkConnectivity();
                  if (result) {
                    await getVerifyReject(i, context, false);
                  } else {
                    Navigator.of(context).pop();
                    connectionToast(context);
                  }
                }
                rejectCtrl.clear();
              },
            ),
          ],
        );
      },
    );
  }

  getVerifyReject(int i, BuildContext dialogContext, bool isVerify) async {
    var result = await checkConnectivity();
    if (result) {
      if (mounted)
        setState(() {
          _loading = true;
        });
      SharedPreferences prefs = await SharedPreferences.getInstance();
      String? userId = prefs.getString("userid");

      String url = '${AppColors.baseURL}useraddress/v1/verifyreq';

      Map req;
      if (isVerify) {
        req = {"userAddressID": dataList[i].userAddressID, "verifyStatus": "1", "verifyBy": userId.toString()};
      } else {
        req = {
          "userAddressID": dataList[i].userAddressID,
          "verifyStatus": "2",
          "verifyBy": userId.toString(),
          "rejectionRemarks": rejectCtrl.text
        };
      }

      await Network().postBaseApiCall(url, jsonEncode(req)).then((resp) async {
        if (resp.status == 200) {
          if (mounted)
            setState(() {
              _loading = true;
            });
          _loadData();
          Navigator.of(dialogContext).pop();
        } else if (resp.status == sessionTimeout) {
          if (mounted)
            setState(() {
              _loading = false;
            });
          SessionExpireAlert().show(context);
        } else {
          if (mounted)
            setState(() {
              _loading = false;
            });
        }
      }).catchError((e) {
        if (mounted)
          setState(() {
            _loading = false;
          });
        if (mounted) customToast(e.toString());
      });
    } else {
      connectionToast(context);
    }
  }

  Widget getWidget(String image, String? title, String value) {
    double width = MediaQuery.of(context).size.width;
    return Row(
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
            "$title",
            style: setTitleStyle(context),
          ),
        ),
        Expanded(
          child: Text(
            value,
            style: setTitleStyle(context),
            overflow: TextOverflow.fade,
          ),
        ),
      ],
    );
  }
}
