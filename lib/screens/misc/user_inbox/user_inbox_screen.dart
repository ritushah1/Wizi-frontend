import 'dart:io';
import 'package:flutter/material.dart';
import 'package:hrms/mixins/connectivity_mixin.dart';
import 'package:intl/intl.dart';
import 'package:provider/provider.dart';
import 'package:hrms/base/req_constants.dart';
import 'package:hrms/custom_widgets/misc/empty_widget.dart';
import 'package:hrms/models/userInbox/user_inbox_model.dart';
import 'package:hrms/screens/misc/user_inbox/user_inbox_filter.dart';
import '../../../../custom_widgets/misc/no_internet_view.dart';
import '../../../../base/app_colors.dart';
import '../../../../base/common_methods.dart';
import '../../../../base/common_ui_methods.dart';
import '../../../../base/constants.dart';
import '../../../../base/session_expire_alert.dart';
import '../../../../main.dart';
import '../../../../network/network.dart';
import '../../../../responsive_ui/responsive_ui.dart';
import '../../../provider/permission/permission_provider.dart';

class UserInboxScreen extends StatefulWidget {
  const UserInboxScreen({super.key});

  @override
  State<UserInboxScreen> createState() => _UserInboxScreenState();
}

class _UserInboxScreenState extends State<UserInboxScreen> with ConnectivityMixin {
  bool _loading = false;
  var startDate;
  var endDate;
  int _page = 1;
  int totalCount = 0;
  bool hasNextPage = true;
  bool loadMore = false;
  ScrollController? scrollController;
  List<Data> userInboxData = [];
  var type;
  var FilterUrl;
  bool _isInternetConnected = true;

  Future<UserInboxModel>? Obj;
  Future getUserList() async {
    if (totalCount == 0) {
      if (mounted) {
        setState(() {
          _loading = true;
        });
      }
    }
    var result = await checkConnectivity();
    if (result) {
      if (mounted) {
        setState(() {
          _isInternetConnected = true;
        });
      }
      try {
        String url = '';
        if (FilterUrl == null || FilterUrl == "" || FilterUrl.isEmpty) {
          url = "${AppColors.baseURL}userInbox/v1/getUserInboxData?page=${_page}&limit=25";
        } else {
          url = AppColors.baseURL + 'userInbox/v1/getUserInboxData?' + "page=${_page}" + FilterUrl.toString();
        }

        // SharedPreferences prefs = await SharedPreferences.getInstance();
        // String usId = await prefs.getString('userid')!;
        Obj = new Network().getUserInboxApi(
          url,
        );

        await Obj?.then((resp) async {
          if (resp.status == 200) {
            if (resp.data!.isEmpty) {
              userInboxData.clear();
              setState(() {
                _loading = false;
              });
              return;
            }
            if (totalCount == 0) {
              userInboxData.clear();
              totalCount = resp.totalcount!;
            }
            resp.data?.forEach((Data data) async {
              userInboxData.add(data);
            });

            setState(() {});
            if (mounted) {
              setState(() {
                _loading = false;
              });
            }
          } else if (resp.status == sessionTimeout) {
            setState(() {
              _loading = false;
            });
            SessionExpireAlert().show(context);
          } else {
            if (mounted) {
              setState(() {
                _loading = false;
              });
            }
          }
        }).whenComplete(() {
          if (mounted) {
            setState(() {
              _loading = false;
            });
          }
        });
      } on SocketException {
        if (mounted) {
          setState(() {
            _loading = false;
            _isInternetConnected = false;
          });
          ScaffoldMessenger.of(context).showSnackBar(const SnackBar(
            content: Text(
              'Check Your Internet Connection',
              textAlign: TextAlign.center,
            ),
            duration: Duration(seconds: 2),
          ));
        }
      } catch (e) {
        if (mounted) {
          setState(() {
            _loading = false;
          });
        }
        if (mounted) {
          ScaffoldMessenger.of(context).showSnackBar(const SnackBar(
            content: Text(
              'Error occur while loading data!',
              textAlign: TextAlign.center,
            ),
            duration: Duration(seconds: 2),
          ));
        }
      }
    } else {
      if (mounted) {
        setState(() {
          _loading = false;
          _isInternetConnected = false;
        });
      }
      customToast(AppColors.connectError);
    }
  }

  List<String> permissionList = [];

  @override
  void dispose() {
    scrollController?.removeListener(pagination);
    scrollController?.dispose();
    super.dispose();
  }

  @override
  void initState() {
    scrollController = ScrollController()..addListener(pagination);
    super.initState();
    setState(() {
      _loading = true;
    });
    WidgetsBinding.instance.addPostFrameCallback((_) async {
      final provider = Provider.of<PermissionProvider>(context, listen: false);
      await provider.objPermissions!.then((resp) {
        permissionList = resp.master ?? [];
      });
      getUserList();
    });
  }

  @override
  Future<void> onConnectionRestored() async {
    getUserList();
  }

  Future refresh() async {
    if (mounted) {
      setState(() {
        loadMore = false;
        hasNextPage = true;
        _loading = true;
        _page = 1;
      });
    }
    userInboxData.clear();
    getUserList();
  }

  void pagination() async {
    if ((scrollController!.offset == scrollController!.position.maxScrollExtent) &&
        userInboxData.length < totalCount &&
        _loading == false &&
        loadMore == false &&
        hasNextPage == true) {
      var result = await checkConnectivity();
      if (result) {
        setState(() {
          loadMore = true;
          _page += 1;
        });
        await getUserList();
        setState(() {
          loadMore = false;
        });
      } else {
        connectionToast(context);
      }
    } else {
      if (userInboxData.length == totalCount) {
        setState(() {
          hasNextPage = false;
        });
      }
    }
  }

  String formatIndianDate(String inputString) {
    // Parse the input string into a DateTime object
    DateTime dateTime = DateTime.parse(inputString);

    // Convert to Indian time zone
    DateTime indianDateTime = dateTime.toLocal();

    // Format the DateTime object to the desired string format
    String formattedDateTime = DateFormat('dd-MM-yyyy').format(indianDateTime);

    return formattedDateTime;
  }

  String formatIndianTime(String inputString) {
    // Parse the input string into a DateTime object
    DateTime dateTime = DateTime.parse(inputString);

    // Convert to Indian time zone
    DateTime indianDateTime = dateTime.toLocal();

    // Format the DateTime object to the desired string format
    String formattedDateTime = DateFormat('hh:mm a').format(indianDateTime);

    return formattedDateTime;
  }

  @override
  Widget build(BuildContext context) {
    double height = MediaQuery.of(context).size.height;
    double width = MediaQuery.of(context).size.width;

    return Scaffold(
      appBar: AppBar(
        title: Text(
          "Request Inbox",
          style: setAppBarStyle(context),
        ),
        centerTitle: true,
        leadingWidth: MediaQuery.of(context).size.width * 0.10,
        toolbarHeight: responsiveUi().adjustHeight(height) * 0.05,
        iconTheme: IconThemeData(
          size: responsiveUi().adjustWidth(width) * 0.060,
          color: Colors.white,
        ),
        actions: [
          setActionIconStyle(
            context,
            icon: Icons.filter_alt_sharp,
            onTap: () async {
              var result = await checkConnectivity();
              if (result) {
                var data = await showDialog(
                    barrierDismissible: false,
                    context: context,
                    builder: (BuildContext context) => AlertDialog(
                          title: Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Text(
                                "Inbox Filter",
                                style: setFilterTextStyle(context),
                                textAlign: TextAlign.start,
                              ),
                              setCloseIconStyle(context),
                            ],
                          ),
                          insetPadding: setPaddingStyle(context),
                          shape: const RoundedRectangleBorder(borderRadius: BorderRadius.all(Radius.circular(15.0))),
                          content: const UserInboxFilter(),
                        ));
                if (data != null) {
                  _page = 1;
                  totalCount = 0;
                  setState(() {
                    _loading = true;
                    hasNextPage = true;
                    loadMore = false;
                  });
                  FilterUrl = "&pageSize=25";

                  startDate = data[paramStartDate];
                  endDate = data[paramEndDate];
                  type = data[paramType];

                  if (type != null) {
                    FilterUrl += '&type=${type}';
                  }

                  if (startDate != null && endDate != null) {
                    FilterUrl += '&startdate=${startDate}&enddate=${endDate}';
                  }
                  await getUserList();
                }
              } else {
                setState(() {
                  _loading = false;
                });
                customToast(AppColors.connectError);
              }
            },
          )
        ],
      ),
      body: Stack(
        children: [
          Visibility(
            visible: !_loading,
            child: userInboxData.isNotEmpty && !_loading
                ? Column(
                    children: [
                      Expanded(
                          child: !_loading
                              ? RefreshIndicator(
                                  onRefresh: refresh,
                                  child: ListView.builder(
                                    controller: scrollController,
                                    itemCount: userInboxData.length + 1,
                                    shrinkWrap: true,
                                    itemBuilder: (context, index) {
                                      if (index == userInboxData.length) {
                                        return loadMore == true
                                            ? const Padding(
                                                padding: EdgeInsets.only(top: 10.0, bottom: 10),
                                                child: Center(
                                                  child: CircularProgressIndicator(),
                                                ),
                                              )
                                            : Column(
                                                crossAxisAlignment: CrossAxisAlignment.stretch,
                                                children: [
                                                  if (userInboxData.length == totalCount)
                                                    Container(
                                                      padding: const EdgeInsets.only(top: 10, bottom: 10),
                                                      child: const Center(
                                                        child: Text('You have fetched all of the updates',
                                                            style: TextStyle(color: Colors.grey)),
                                                      ),
                                                    ),
                                                ],
                                              );
                                      }
                                      final data = userInboxData[index];
                                      return Column(
                                        children: [
                                          countWidget(index, totalCount, context),
                                          Padding(
                                            padding: EdgeInsets.symmetric(
                                              horizontal: MediaQuery.of(context).size.width * 0.02,
                                            ),
                                            child: Container(
                                              padding: EdgeInsets.symmetric(
                                                horizontal: MediaQuery.of(context).size.width * 0.04,
                                              ),
                                              decoration: BoxDecoration(
                                                gradient: const LinearGradient(
                                                  stops: [0.03, 0.02],
                                                  colors: [
                                                    AppColors.primaryColor,
                                                    Colors.white,
                                                  ],
                                                ),
                                                color: Colors.white,
                                                boxShadow: const [
                                                  BoxShadow(
                                                    color: Colors.black26,
                                                    blurRadius: 8.0,
                                                    offset: Offset(0.0, 5.0),
                                                  ),
                                                ],
                                                borderRadius: BorderRadius.circular(10),
                                              ),
                                              child: Padding(
                                                padding: const EdgeInsets.all(8.0),
                                                child: Column(
                                                  crossAxisAlignment: CrossAxisAlignment.start,
                                                  mainAxisSize: MainAxisSize.min,
                                                  children: [
                                                    Row(children: inboxHeader(data.activityTable!, context)),
                                                    const Divider(
                                                      thickness: 1,
                                                      color: AppColors.primaryColor,
                                                    ),
                                                    Padding(
                                                      padding: const EdgeInsets.only(top: 8.0),
                                                      child: Text(data.message!, style: setTitleStyle(context)),
                                                    ),
                                                    Padding(
                                                      padding: const EdgeInsets.only(top: 8.0),
                                                      child: Row(
                                                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                                        children: [
                                                          Text("${formatIndianDate(data.createdAt!)}",
                                                              style: setGreySubTitleStyle(context)),
                                                          Text("${formatIndianTime(data.createdAt!)}",
                                                              style: setGreySubTitleStyle(context)),
                                                        ],
                                                      ),
                                                    ),
                                                    getActivityRow(data.activityTable!, data.activityTablePK!,
                                                        data.assignedBy, false, context, () {}, permissionList),
                                                  ],
                                                ),
                                              ),
                                            ),
                                          ),
                                          paddingWidget(index, totalCount)
                                        ],
                                      );
                                    },
                                  ),
                                )
                              : loadingProgressbar()),
                    ],
                  )
                : _isInternetConnected
                    ? const EmptyWidget(msg: 'No data available!')
                    : const NoInternetView(),
          ),
          Visibility(visible: _loading, child: loadingProgressbar())
        ],
      ),
    );
  }
}
