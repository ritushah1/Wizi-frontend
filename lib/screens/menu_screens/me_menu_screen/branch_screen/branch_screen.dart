import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:flutter/scheduler.dart';
import 'package:intl/intl.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:hrms/base/common_ui_methods.dart';
import 'package:hrms/custom_widgets/misc/empty_widget.dart';
import 'package:hrms/screens/menu_screens/me_menu_screen/branch_screen/add_branch_screen.dart';
import '../../../../base/app_colors.dart';
import '../../../../base/common_methods.dart';
import '../../../../base/constants.dart';
import '../../../../base/image_constants.dart';
import '../../../../base/session_expire_alert.dart';
import '../../../../main.dart';
import '../../../../models/menu/Me menu/branch_model.dart' as te;
import '../../../../network/network.dart';
import '../../../../responsive_ui/responsive_ui.dart';
import 'branch_details_popup.dart';

class branch extends StatefulWidget {
  final int? empId;
  final bool isEdit;
  final int? comId;
  const branch({Key? key, this.empId, this.isEdit = false, this.comId}) : super(key: key);

  @override
  State<branch> createState() => _branchState();
}

class _branchState extends State<branch> {
  bool _loading = false;
  List<te.Data> dataList = [];

  @override
  void initState() {
    super.initState();
    SchedulerBinding.instance.addPostFrameCallback((_) async {
      setState(() {
        _loading = true;
      });
      await _loadData();
    });
  }

  _loadData() async {
    var result = await checkConnectivity();
    if (result) {
      String url;
      if (widget.empId != null) {
        url = AppColors.baseURL + "empBranch/v1/getbyuserid/${widget.empId}";
      } else {
        url = AppColors.baseURL + "myDetails/v1/getMyBranch";
      }
      await Network().branch(url).then((resp) {
        if (resp.status == 200) {
          dataList.clear();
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
        if (mounted) customToast("Not able to fetch Branch Data list");
      });
    } else {
      connectionToast(context);
    }
  }

  _delete(String id) async {
    setState(() {
      _loading = true;
    });
    var result = await checkConnectivity();
    if (result) {
      String url = '${AppColors.baseURL}empbranch/v1/deletebyid';

      Map req = {"employeeBranchID": id, 'userMasterID': widget.empId};

      await Network().postBaseApiCall(url, jsonEncode(req)).then((resp) async {
        if (resp.status == 200) {
          customToast(resp.message.toString());
          Navigator.pop(context);
          await _loadData();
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
        setState(() {
          _loading = false;
        });
        customToast(e.toString());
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
          widget.empId != null ? 'Assigned Branch' : 'Branch',
          style: setAppBarStyle(context),
        ),
        leadingWidth: MediaQuery.of(context).size.width * 0.10,
        centerTitle: true,
        toolbarHeight: responsiveUi().adjustHeight(height) * 0.05,
        iconTheme: setIconThemeStyle(context),
        actions: [
          widget.isEdit == true
              ? setActionIconStyle(
                  context,
                  onTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => EmpAddBranch(
                          empId: widget.empId,
                          comid: widget.comId,
                        ),
                      ),
                    ).then((data) async {
                      if (data == true) {
                        setState(() {
                          _loading = true;
                        });
                        dataList.clear();
                        await _loadData();
                      } else {
                        return null;
                      }
                    });
                  },
                  icon: Icons.add,
                )
              : Container(),
        ],
      ),
      body: Scrollbar(
        thickness: 7,
        radius: const Radius.circular(10),
        child: Stack(
          children: [
            dataList.isNotEmpty
                ? ListView.builder(
                    shrinkWrap: true,
                    itemCount: dataList.length,
                    itemBuilder: (context, index) {
                      return branch(context, index);
                    },
                  )
                : Visibility(visible: !_loading, child: const EmptyWidget(msg: 'No data available!')),
            Visibility(visible: _loading, child: loadingProgressbar())
          ],
        ),
      ),
    );
  }

  Widget branch(context, index) {
    double width = MediaQuery.of(context).size.width;

    return Padding(
      padding: EdgeInsets.all(
        MediaQuery.of(context).size.width * 0.02,
      ),
      child: Container(
        decoration: primaryDecoration(),
        padding: EdgeInsets.all(MediaQuery.of(context).size.width * 0.02),
        child: Padding(
          padding: EdgeInsets.symmetric(
            horizontal: MediaQuery.of(context).size.width * 0.02,
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  Image.asset(
                    icCompanyName,
                    width: responsiveUi().IncreaseWidth(width) * 0.05,
                    fit: BoxFit.cover,
                    errorBuilder: (context, obj, stacktrace) {
                      return const Icon(Icons.error);
                    },
                  ),
                  const SizedBox(
                    width: 10,
                  ),
                  Expanded(
                      child: Text(
                    dataList[index].branchMaster?.branchName ?? "",
                    style: setBigTitleStyle(context).copyWith(fontWeight: FontWeight.w700),
                    overflow: TextOverflow.fade,
                  )),
                  const SizedBox(
                    width: 5,
                  ),
                  Material(
                    borderRadius: BorderRadius.circular(10),
                    color: dataList[index].branchpolicystatus == "active" ? Colors.green : Colors.red,
                    child: Container(
                      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 5),
                      child: Text(
                        dataList[index].branchpolicystatus == "active" ? "Active" : "Deactivate",
                        style: setTitleStyle(context).copyWith(color: Colors.white),
                      ),
                    ),
                  ),
                ],
              ),
              const Divider(
                thickness: 2,
              ),
              if (widget.empId != null)
                Padding(
                  padding: EdgeInsets.only(bottom: 10),
                  child: Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        "Assigned ",
                        style: setTitleStyle(context).copyWith(fontWeight: FontWeight.w800),
                      ),
                      Flexible(
                        child: Text(
                            "by ${dataList[index].createdByUserDetails?.displayName}, at ${DateFormat("dd-MM-yyyy").format(DateTime.parse(dataList[index].createdAt ?? ""))}"),
                      )
                    ],
                  ),
                ),
              getWidget(
                icCalender,
                'Assign Date :',
                dataList[index].applicableDate != null
                    ? DateFormat('dd-MM-yyyy')
                        .format(DateTime.parse(dataList[index].applicableDate.toString()).toLocal())
                    : "",
              ),
              SizedBox(height: MediaQuery.of(context).size.height * 0.01),
              Visibility(
                visible: dataList[index].endDate != null,
                child: getWidget(
                  icCalender,
                  'End Date :',
                  dataList[index].endDate != null
                      ? DateFormat('dd-MM-yyyy').format(DateTime.parse(dataList[index].endDate.toString()).toLocal())
                      : "",
                ),
              ),
              if (widget.empId != null)
                Column(
                  children: [
                    Divider(),
                    Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          "Created ",
                          style: setTitleStyle(context).copyWith(fontWeight: FontWeight.w800),
                        ),
                        Expanded(
                          child: Text(
                              "by ${dataList[index].branchMaster?.createdByUserDetails?.displayName}, at ${DateFormat("dd-MM-yyyy").format(DateTime.parse(dataList[index].branchMaster?.createdAt ?? ""))}"),
                        )
                      ],
                    ),
                    if (dataList[index].branchMaster?.updatedByUserDetails?.displayName != null &&
                        dataList[index].branchMaster?.updatedByUserDetails?.displayName != "")
                      Row(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            "Updated ",
                            style: setTitleStyle(context).copyWith(fontWeight: FontWeight.w800),
                          ),
                          Expanded(
                            child: Text(
                                "by ${dataList[index].branchMaster?.updatedByUserDetails?.displayName}, at ${DateFormat("dd-MM-yyyy").format(DateTime.parse(dataList[index].branchMaster?.updatedAt ?? ""))}"),
                          )
                        ],
                      ),
                    Divider(),
                  ],
                ),
              Row(
                mainAxisAlignment: MainAxisAlignment.end,
                children: [
                  ElevatedButton(
                    onPressed: () async {
                      showDialog(
                        context: context,
                        barrierDismissible: false,
                        builder: (BuildContext context) {
                          return AlertDialog(
                            elevation: 0,
                            backgroundColor: Colors.transparent,
                            content: BranchWidget(
                              branchId: dataList[index].branchID.toString(),
                            ),
                          );
                        },
                      );
                    },
                    style: ButtonStyle(
                        shape: MaterialStateProperty.all(
                      RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(10),
                      ),
                    )),
                    child: Padding(
                      padding: const EdgeInsets.fromLTRB(10, 8, 10, 8),
                      child: Text(
                        "View",
                        style: setTitleStyle(context).copyWith(color: Colors.white),
                      ),
                    ),
                  ),
                  widget.isEdit
                      ? Visibility(
                          visible: dataList[index].showDelete ?? false,
                          child: Row(
                            children: [
                              const SizedBox(
                                width: 10,
                              ),
                              InkWell(
                                onTap: () async {
                                  showDialog(
                                    context: context,
                                    builder: (ctx) => AlertDialog(
                                      title: const Text(AppColors.appName),
                                      content: const Text("Are you want to delete?"),
                                      actions: <Widget>[
                                        TextButton(
                                          child: const Text("Cancel"),
                                          onPressed: () {
                                            Navigator.of(context).pop();
                                          },
                                        ),
                                        TextButton(
                                          child: const Text("OK"),
                                          onPressed: _loading
                                              ? () {}
                                              : () async {
                                                  await _delete(dataList[index].employeeBranchID.toString());
                                                },
                                        ),
                                      ],
                                    ),
                                  );
                                },
                                child: Material(
                                  elevation: 2,
                                  borderRadius: BorderRadius.circular(10),
                                  child: Container(
                                    decoration: BoxDecoration(
                                        borderRadius: BorderRadius.circular(10),
                                        color: Colors.white,
                                        border: Border.all(color: Colors.red)),
                                    child: Padding(
                                      padding: const EdgeInsets.symmetric(horizontal: 18.0, vertical: 8.0),
                                      child: Text(
                                        'Delete',
                                        style: setTitleStyle(context).copyWith(color: Colors.red),
                                      ),
                                    ),
                                  ),
                                ),
                              ),
                            ],
                          ),
                        )
                      : const SizedBox()
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget getWidget(String image, String title, String value) {
    double width = MediaQuery.of(context).size.width;
    return Row(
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
          padding: EdgeInsets.symmetric(horizontal: MediaQuery.of(context).size.width * 0.015),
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
        )),
      ],
    );
  }
}
