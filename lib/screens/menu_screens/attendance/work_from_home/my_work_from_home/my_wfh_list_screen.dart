import 'package:flutter/material.dart';
import 'package:flutter/scheduler.dart';
import 'package:intl/intl.dart';
import 'package:provider/provider.dart';
import 'package:hrms/base/image_constants.dart';
import 'package:hrms/provider/permission/permission_provider.dart';
import 'package:hrms/screens/home_screen.dart';
import '../../../../../base/app_colors.dart';
import '../../../../../base/common_methods.dart';
import '../../../../../base/common_ui_methods.dart';
import '../../../../../base/constants.dart';
import '../../../../../base/req_constants.dart';
import '../../../../../base/session_expire_alert.dart';
import '../../../../../custom_widgets/misc/empty_widget.dart';
import '../../../../../main.dart';
import '../../../../../network/network.dart';
import '../../../../../responsive_ui/responsive_ui.dart';
import 'dart:core';
import 'add_edit_wfh_screen.dart';
import 'component/wfh_filter.dart';
import 'models/my_wfh_list_model.dart';
import 'view_my_wfh_screen.dart';

class MyWfhListScreen extends StatefulWidget {
  final bool fromNotification;
  const MyWfhListScreen({Key? key, this.fromNotification = false}) : super(key: key);
  @override
  State<MyWfhListScreen> createState() => _MyWfhListScreenState();
}

class _MyWfhListScreenState extends State<MyWfhListScreen> {
  var startDate;
  var endDate;
  var leaveStatus;
  final itemKey = GlobalKey();
  bool _loading = false;
  List<Data> dataList = [];
  int _page = 1;
  int totalCount = 0;
  var scrollController = ScrollController();
  bool isAdd = false;
  bool isEdit = false;
  bool isDelete = false;
  bool isView = false;
  bool loadMore = false;
  TextEditingController startDateCtrl = TextEditingController();
  TextEditingController endDateCtrl = TextEditingController();

  @override
  void dispose() {
    scrollController.removeListener(pagination);
    scrollController.dispose();
    startDateCtrl.dispose();
    endDateCtrl.dispose();
    super.dispose();
  }

  @override
  void initState() {
    super.initState();
    setState(() {
      _loading = true;
    });

    SchedulerBinding.instance.addPostFrameCallback((_) async {
      scrollController.addListener(pagination);
      var result = await checkConnectivity();
      if (result) {
        await _loadPermissionData();
        await getList();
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
          if (value.formName == "MyWorkFromHome") {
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
      setState(() {
        _loading = false;
      });
      customToast(e.toString());
    });
  }

  Future<void> pagination() async {
    if ((scrollController.position.pixels == scrollController.position.maxScrollExtent) &&
        (dataList.length < totalCount)) {
      setState(() {
        loadMore = true;
      });
      var result = await checkConnectivity();
      if (result) {
        setState(() {
          loadMore = true;
          _page += 1;
        });
        await getList();
        setState(() {
          loadMore = false;
        });
      } else {
        setState(() {
          loadMore = false;
        });
        connectionToast(context);
      }
    }
  }

  getList() async {
    if (totalCount == 0 && _page == 1) {
      if (mounted) {
        setState(() {
          _loading = true;
        });
      }
    }
    var result = await checkConnectivity();
    if (result) {
      String url = AppColors.baseURL + 'workFromHome/v1?page=$_page&pageSize=10';
      if (leaveStatus != null) {
        url += "&dayType=$leaveStatus";
      }
      if (startDate != null && startDate != "") {
        url += "&fromDate=$startDate";
      }
      if (endDate != null && endDate != "") {
        url += "&toDate=$endDate";
      }

      await Network.getRequest<MyWfhListScreenModel>(
        url: url,
        fromJson: (json) => MyWfhListScreenModel.fromJson(json),
      ).then((resp) {
        if (resp.data != null) {
          if (totalCount == 0 && _page == 1) {
            dataList.clear();
          }

          totalCount = resp.totalRecords ?? 0;

          resp.data?.forEach((element) {
            dataList.add(element);
          });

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
        if (mounted) customToast(e.toString());
      });
    } else {
      if (mounted) {
        setState(() {
          _loading = false;
        });
      }
      connectionToast(context);
    }
  }

  @override
  Widget build(BuildContext context) {
    double height = MediaQuery.of(context).size.height;
    return WillPopScope(
      onWillPop: widget.fromNotification
          ? () async {
              Navigator.pushAndRemoveUntil(
                  context,
                  MaterialPageRoute(
                    builder: (context) => const HomeScreen(navIndex: 0),
                  ),
                  (route) => false);
              return true;
            }
          : null,
      child: Scaffold(
        appBar: AppBar(
          leading: widget.fromNotification
              ? IconButton(
                  icon: const Icon(Icons.arrow_back_ios_new),
                  onPressed: () {
                    Navigator.pushAndRemoveUntil(
                        context,
                        MaterialPageRoute(
                          builder: (context) => const HomeScreen(navIndex: 0),
                        ),
                        (route) => false);
                  },
                )
              : null,
          title: Text(
            "My Work From Home",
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
                    await Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => const AddWFHScreen(),
                      ),
                    );
                    setState(() {
                      dataList.clear();
                      _page = 1;
                      totalCount = 0;
                      getList();
                    });
                  } else {
                    customToast(AppColors.connectError);
                  }
                },
              ),
            ),
            setActionIconStyle(
              context,
              icon: Icons.filter_alt_sharp,
              onTap: () async {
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
                                  "Date Filter",
                                  style: setFilterTextStyle(context),
                                  textAlign: TextAlign.start,
                                ),
                                setCloseIconStyle(context),
                              ],
                            ),
                            insetPadding: setPaddingStyle(context),
                            shape: const RoundedRectangleBorder(borderRadius: BorderRadius.all(Radius.circular(15.0))),
                            content: const WfhListScreenFilter(),
                          ));
                  if (data != null) {
                    setState(() {
                      startDate = data[paramStartDate];
                      endDate = data[paramEndDate];
                      leaveStatus = data['leaveStatus'];
                      startDateCtrl.text =
                          DateFormat("dd-MM-yyyy").format(DateTime.parse(startDate.toString()).toLocal());
                      endDateCtrl.text = DateFormat("dd-MM-yyyy").format(DateTime.parse(endDate.toString()).toLocal());
                      _page = 1;
                      totalCount = 0;
                      _loading = true;
                    });
                    await getList();
                  }
                } else {
                  customToast(AppColors.connectError);
                }
              },
            ),
          ],
        ),
        body: Stack(
          children: <Widget>[
            Visibility(
              visible: !_loading && isView,
              child: dataList.isNotEmpty
                  ? Column(
                      children: [
                        startDateCtrl.text == "" || endDateCtrl.text == "" ? Container() : filterCard(),
                        Expanded(
                          child: ListView.builder(
                            controller: scrollController,
                            itemCount: dataList.length,
                            physics: const ClampingScrollPhysics(),
                            shrinkWrap: true,
                            itemBuilder: (BuildContext context, int index) {
                              return Column(
                                children: [
                                  countWidget(index, totalCount, context),
                                  leaveWidget(index),
                                  paddingWidget(index, totalCount)
                                ],
                              );
                            },
                          ),
                        ),
                      ],
                    )
                  : Column(
                      children: [
                        filterCard(),
                        SizedBox(
                          height: MediaQuery.of(context).size.height * 0.35,
                        ),
                        const EmptyWidget(msg: 'No data available!'),
                      ],
                    ),
            ),
            Visibility(
                visible: !isView && !_loading,
                child: const EmptyWidget(msg: 'You have no permission to access this data!')),
            Visibility(visible: loadMore || _loading, child: loadingProgressbar())
          ],
        ),
      ),
    );
  }

  leaveWidget(int index) {
    Data data = dataList[index];
    double width = MediaQuery.of(context).size.width;
    return Dismissible(
      direction: getStatus(data.authorizationStatus) == "Pending" ? DismissDirection.horizontal : DismissDirection.none,
      key: Key(index.toString()),
      confirmDismiss: (direction) async {
        if (direction == DismissDirection.startToEnd) {
          if (isDelete) {
            deleteOutDutyRequest(index);
          } else {
            customToast("You have no permission to delete");
          }
        } else if (direction == DismissDirection.endToStart) {
          var result = await checkConnectivity();
          if (result) {
            if (isEdit) {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => AddWFHScreen(
                    id: data.id,
                    isEdit: true,
                  ),
                ),
              );
              setState(() {
                dataList.clear();
                _page = 1;
                totalCount = 0;
                getList();
              });
            } else {
              customToast("You have no permission to edit");
            }
          } else {
            setState(() {
              _loading = false;
            });
            connectionToast(context);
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
      child: Padding(
        padding: EdgeInsets.symmetric(
          horizontal: MediaQuery.of(context).size.width * 0.02,
        ),
        child: Container(
          padding: EdgeInsets.symmetric(
            horizontal: MediaQuery.of(context).size.width * 0.04,
          ),
          decoration: primaryDecoration(),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: <Widget>[
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        "Day Type",
                        style: setGreySub2TitleStyle(context),
                      ),
                      Text(
                        data.dayType.toString(),
                        style: setTitleStyle(context),
                      ),
                    ],
                  ),
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.end,
                    children: [
                      Container(
                        padding: EdgeInsets.symmetric(vertical: 4, horizontal: 8),
                        decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(5.0),
                            color: getStatus(data.authorizationStatus) == "Rejected"
                                ? const Color(0xFFFFC3BF)
                                : getStatus(data.authorizationStatus) == "Accepted"
                                    ? const Color(0xFFDBF9E8)
                                    : const Color(0xFFFFE5B7),
                            border: Border.all(
                              color: getStatus(data.authorizationStatus) == "Rejected"
                                  ? const Color(0xFFF64D43)
                                  : getStatus(data.authorizationStatus) == "Accepted"
                                      ? const Color(0xFF4FA365)
                                      : const Color(0xFFFCB63B),
                            )),
                        child: Text(
                          getStatus(data.authorizationStatus) == "Rejected"
                              ? "Rejected"
                              : getStatus(data.authorizationStatus) == "Accepted"
                                  ? "Approved"
                                  : "Pending",
                          style: setLeaveApplicationTextStyle(
                            context,
                            getStatus(data.authorizationStatus) == "Rejected"
                                ? const Color(0xFFF64D43)
                                : getStatus(data.authorizationStatus) == "Accepted"
                                    ? const Color(0xFF4FA365)
                                    : const Color(0xFFFCB63B),
                          ),
                        ),
                      ),
                    ],
                  ),
                ],
              ),
              const Divider(
                thickness: 1.5,
              ),
              IntrinsicHeight(
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    Expanded(
                      child: getWidget("From Date", convertYYYYToDD(data.fromDate)),
                    ),
                    const VerticalDivider(
                      thickness: 1.5,
                    ),
                    Expanded(
                      child: getWidget("To Date", convertYYYYToDD(data.toDate)),
                    )
                  ],
                ),
              ),
              const Divider(
                thickness: 1.5,
              ),
              const SizedBox(height: 5),
              _getField(icDate, "Days", data.workFromHomeDays ?? ''),
              Visibility(
                  visible: data.remark != null && data.remark != '',
                  child: _getField(icRemark, "Reason", data.remark ?? '')),
              Row(
                mainAxisAlignment: MainAxisAlignment.end,
                children: [
                  ViewButton(index),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _getField(String image, String title, String value) {
    return Padding(
      padding: EdgeInsets.symmetric(
        horizontal: MediaQuery.of(context).size.width * 0.015,
        vertical: MediaQuery.of(context).size.height * 0.01,
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Image.asset(
            image,
            width: MediaQuery.of(context).size.width * 0.05,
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
          Flexible(
            child: Text(
              "$value",
              style: setTitleStyle(context),
              overflow: TextOverflow.fade,
            ),
          ),
        ],
      ),
    );
  }

  getWidget(String title, String value) {
    return Column(
      children: [
        Text(
          title,
          style: setSubTitleStyle(context),
        ),
        Text(
          value,
          style: setTitleStyle(context),
        ),
      ],
    );
  }

  Widget filterCard() {
    return Padding(
      padding: EdgeInsets.symmetric(
        vertical: MediaQuery.of(context).size.height * 0.01,
        horizontal: MediaQuery.of(context).size.width * 0.02,
      ),
      child: Container(
        width: double.infinity,
        decoration: primaryDecoration(),
        padding: const EdgeInsets.all(5),
        child: Padding(
          padding: EdgeInsets.symmetric(
            horizontal: MediaQuery.of(context).size.width * 0.03,
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  TextFormField(
                    readOnly: true,
                    controller: startDateCtrl,
                    style: setTitleStyle(context),
                    decoration: InputDecoration(
                      isDense: true,
                      labelText: 'From Date',
                      labelStyle: setTitleStyle(context),
                      constraints: BoxConstraints.tight(Size(
                        MediaQuery.of(context).size.width >= 600 ? 270 : 150,
                        MediaQuery.of(context).size.height >= 1000 ? 90 : 45,
                      )),
                    ),
                  ),
                  const SizedBox(width: 10),
                  TextFormField(
                    readOnly: true,
                    controller: endDateCtrl,
                    style: setTitleStyle(context),
                    decoration: InputDecoration(
                      isDense: true,
                      labelText: 'To Date',
                      labelStyle: setTitleStyle(context),
                      constraints: BoxConstraints.tight(Size(
                        MediaQuery.of(context).size.width >= 600 ? 270 : 150,
                        MediaQuery.of(context).size.height >= 1000 ? 90 : 45,
                      )),
                    ),
                  ),
                ],
              ),
              SizedBox(
                height: MediaQuery.of(context).size.height * 0.01,
              ),
            ],
          ),
        ),
      ),
    );
  }

  deleteLeave(int index) async {
    var result = await checkConnectivity();
    if (result) {
      setState(() {
        _loading = true;
      });
      String url = AppColors.baseURL + 'workFromHome/v1/delete/' + dataList[index].id.toString();

      await Network().deleteBaseApiCall(url).then((resp) async {
        if (resp.status == 200) {
          customToast(resp.message ?? '');
          dataList.clear();
          _page = 1;
          totalCount = 0;
          await getList();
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
        setState(() {
          _loading = false;
        });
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

  String getStatus(int? status) {
    if (status == 0) {
      return "Pending";
    } else if (status == 1) {
      return "Pending";
    } else if (status == 2) {
      return "Pending";
    } else if (status == 3) {
      return "Accepted";
    } else {
      return "Rejected";
    }
  }

  deleteOutDutyRequest(int index) async {
    var result = await checkConnectivity();
    if (result) {
      showDialog(
          barrierDismissible: false,
          context: context,
          builder: (context) => WillPopScope(
                onWillPop: () async => false,
                child: AlertDialog(
                  title: const Text("Are you Sure you want to Delete?"),
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
                  actions: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        MaterialButton(
                            color: AppColors.primaryColor,
                            elevation: 5.0,
                            onPressed: () async {
                              var result = await checkConnectivity();
                              if (result) {
                                Navigator.pop(context);
                                await deleteLeave(index);
                              } else {
                                Navigator.pop(context);
                                customToast(AppColors.connectError);
                              }
                            },
                            child: const Text(
                              "Yes",
                              style: TextStyle(
                                fontSize: 18.0,
                                color: Colors.white,
                              ),
                            )),
                        const SizedBox(
                          width: 20,
                        ),
                        MaterialButton(
                            color: AppColors.primaryColor,
                            elevation: 5.0,
                            onPressed: () async {
                              Navigator.pop(context);
                            },
                            child: const Text(
                              "No",
                              style: TextStyle(
                                fontSize: 18.0,
                                color: Colors.white,
                              ),
                            )),
                      ],
                    ),
                  ],
                ),
              ));
    } else {
      customToast(AppColors.connectError);
    }
  }

  Widget ViewButton(int i) {
    return ElevatedButton(
      onPressed: () async {
        var result = await checkConnectivity();
        if (result) {
          await Navigator.push(
            context,
            MaterialPageRoute(
              builder: (context) => _buildViewOutDutyScreen(dataList[i]),
            ),
          );
        } else {
          customToast(AppColors.connectError);
        }
      },
      child: Padding(
        padding: const EdgeInsets.symmetric(
          vertical: 2.0,
          horizontal: 8.0,
        ),
        child: Text(
          "View",
          style: setButtonTextStyle(context),
        ),
      ),
    );
  }

  Widget _buildViewOutDutyScreen(Data data) {
    return ViewWFHScreen(
      leaveApplicationId: data.id.toString(),
    );
  }
}
