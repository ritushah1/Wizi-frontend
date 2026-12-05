import 'dart:convert';
import 'dart:io';
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:hrms/base/req_constants.dart';
import 'package:hrms/screens/home_screen.dart';
import 'package:hrms/screens/menu_screens/skillsets/skillSetsForm/viewSkillSetScreen.dart';
import '../../../../base/app_colors.dart';
import '../../../../base/common_methods.dart';
import '../../../../base/common_ui_methods.dart';
import '../../../../base/constants.dart';
import '../../../../base/session_expire_alert.dart';
import '../../../../custom_widgets/misc/empty_widget.dart';
import '../../../../main.dart';
import '../../../../models/SkillSetsModels/SkillSetModel.dart';
import '../../../../network/network.dart';
import '../../../../responsive_ui/responsive_ui.dart';
import '../../../../../models/menu/Me menu/reportsto_model.dart' as te;

class SkillSetsScreen extends StatefulWidget {
  final bool fromNotification;

  const SkillSetsScreen({super.key, this.fromNotification = false});

  @override
  State<SkillSetsScreen> createState() => _SkillSetsScreenState();
}

class _SkillSetsScreenState extends State<SkillSetsScreen> {
  bool _loading = false;
  var startDate;
  var endDate;
  TextEditingController startDateCtrl = TextEditingController();
  TextEditingController formStatus = TextEditingController();
  late final String formattedDate;
  int _page = 1;
  int totalCount = 0;
  bool hasNextPage = true;
  bool loadMore = false;
  ScrollController? scrollController;
  List<Data> skillSetsData = [];
  List<te.Data> reportsToList = [];

  @override
  void dispose() {
    scrollController?.removeListener(pagination);
    scrollController?.dispose();
    super.dispose();
  }

  @override
  void initState() {
    super.initState();
    setState(() {
      _loading = true;
    });
    WidgetsBinding.instance.addPostFrameCallback((_) async {
      await getUserList();
      await loadReportsToData();
      scrollController = ScrollController()..addListener(pagination);
    });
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
    skillSetsData.clear();
    getUserList();
  }

  String formatInputDate(int inputDate) {
    DateTime dateTime = DateTime(inputDate ~/ 100, inputDate % 100);
    String formattedDate = DateFormat('MMMM-yyyy').format(dateTime);
    return formattedDate;
  }

  void pagination() async {
    if ((scrollController!.offset == scrollController!.position.maxScrollExtent) &&
        skillSetsData.length < totalCount &&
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
      if (skillSetsData.length == totalCount) {
        setState(() {
          hasNextPage = false;
        });
      }
    }
  }

  loadReportsToData() async {
    if (mounted) {
      setState(() {
        _loading = true;
      });
    }
    var result = await checkConnectivity();
    if (result) {
      SharedPreferences prefs = await SharedPreferences.getInstance();
      String? userId = prefs.getString("userid");

      String url = AppColors.baseURL + "$reportstourl${userId}";

      await Network().getreportsTo(url).then((resp) {
        if (resp.status == 200) {
          reportsToList.clear();

          resp.data?.forEach((element) {
            reportsToList.add(element);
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
        setState(() {
          _loading = false;
        });
        customToast("Not able to fetch Request");
      });
    } else {
      connectionToast(context);
    }
  }

  String convertTimestampToChatFormat(String timestamp) {
    DateTime dateTime = DateTime.parse(timestamp).add(const Duration(hours: 5, minutes: 30));
    String formattedDate = DateFormat('MMM-dd-yyyy').format(dateTime);
    String formattedTime = DateFormat('h a').format(dateTime);

    return '$formattedTime, $formattedDate';
  }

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
      try {
        String url = AppColors.baseURL + getSkillsets;
        SharedPreferences prefs = await SharedPreferences.getInstance();
        String usId = prefs.getString('userid')!;

        Map req = {paramUserMasterId: usId, "yearmonth": "", "page": _page, "limit": 10};

        await Network.postRequest<SkillSetModel>(
          url: url,
          body: jsonEncode(req),
          fromJson: (json) => SkillSetModel.fromJson(json),
        ).then((SkillSetModel resp) async {
          if (resp.status == 200) {
            if (resp.data!.isEmpty) {
              setState(() {
                _loading = false;
              });
              return;
            }
            if (totalCount == 0) {
              skillSetsData.clear();
              totalCount = resp.totalcount!;
            }
            resp.data?.forEach((Data data) async {
              skillSetsData.add(data);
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
          });
        }
        ScaffoldMessenger.of(context).showSnackBar(const SnackBar(
          content: Text(
            'Check Your Internet Connection',
            textAlign: TextAlign.center,
          ),
          duration: Duration(seconds: 2),
        ));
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
      customToast(AppColors.connectError);
    }
  }

  @override
  Widget build(BuildContext context) {
    double height = MediaQuery.of(context).size.height;
    double width = MediaQuery.of(context).size.width;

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
            "Skill Sets",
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
        body: Stack(
          children: [
            Visibility(
              visible: !_loading,
              child: skillSetsData.isNotEmpty && !_loading
                  ? Column(
                      children: [
                        Expanded(
                            child: !_loading
                                ? RefreshIndicator(
                                    onRefresh: refresh,
                                    child: ListView.builder(
                                      controller: scrollController,
                                      itemCount: skillSetsData.length + 1,
                                      shrinkWrap: true,
                                      itemBuilder: (context, index) {
                                        if (index == skillSetsData.length) {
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
                                                    if (skillSetsData.length == totalCount)
                                                      Container(
                                                        padding: const EdgeInsets.only(top: 10, bottom: 10),
                                                        child: const Center(
                                                          child: Text('You have fetched all of the Forms',
                                                              style: TextStyle(color: Colors.grey)),
                                                        ),
                                                      ),
                                                  ],
                                                );
                                        }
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
                                                child: Column(
                                                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                                  crossAxisAlignment: CrossAxisAlignment.start,
                                                  children: <Widget>[
                                                    const SizedBox(height: 5),
                                                    Row(
                                                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                                      children: [
                                                        Text(
                                                          "Month",
                                                          style: setTitleStyle(context),
                                                          textAlign: TextAlign.center,
                                                        ),
                                                        Text(
                                                          "Form Status",
                                                          style: setTitleStyle(context),
                                                          textAlign: TextAlign.center,
                                                        ),
                                                      ],
                                                    ),
                                                    const SizedBox(height: 5),
                                                    Row(
                                                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                                      children: [
                                                        Text(
                                                          "${skillSetsData[index].yYYYMM!}",
                                                          style: setSubTitleStyle(context),
                                                          textAlign: TextAlign.center,
                                                        ),
                                                        Container(
                                                          decoration: BoxDecoration(
                                                            color: skillSetsData[index].verified == 1
                                                                ? Colors.green.shade300
                                                                : Colors.grey.shade400,
                                                            borderRadius: BorderRadius.circular(5),
                                                          ),
                                                          child: Padding(
                                                            padding: const EdgeInsets.fromLTRB(3, 1, 3, 1),
                                                            child: Text(
                                                              skillSetsData[index].fillStatus == 0
                                                                  ? "UnFilled"
                                                                  : "${skillSetsData[index].verified == 0 ? 'Unverified' : 'Verified'}",
                                                              style: setGreySubTitleStyle(context).copyWith(
                                                                color: Colors.white,
                                                              ),
                                                              textAlign: TextAlign.center,
                                                            ),
                                                          ),
                                                        ),
                                                      ],
                                                    ),
                                                    const SizedBox(height: 5),
                                                    skillSetsData[index].fillStatus == 1
                                                        ? Column(
                                                            mainAxisSize: MainAxisSize.max,
                                                            crossAxisAlignment: CrossAxisAlignment.start,
                                                            children: [
                                                              Divider(
                                                                color: Colors.grey.shade900,
                                                              ),
                                                              Row(
                                                                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                                                children: [
                                                                  Text("Filled by :",
                                                                      style: setGreySubTitleStyle(
                                                                        context,
                                                                      )),
                                                                  Text("Filled on:",
                                                                      style: setGreySubTitleStyle(
                                                                        context,
                                                                      )),
                                                                ],
                                                              ),
                                                              Row(
                                                                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                                                crossAxisAlignment: CrossAxisAlignment.start,
                                                                children: [
                                                                  Flexible(
                                                                    child: Padding(
                                                                      padding: const EdgeInsets.only(right: 16.0),
                                                                      child: Text(
                                                                        "${skillSetsData[index].fillby}",
                                                                        softWrap: true,
                                                                        style: setTitleStyle(
                                                                          context,
                                                                        ),
                                                                      ),
                                                                    ),
                                                                  ),
                                                                  Text(
                                                                      "${convertTimestampToChatFormat(skillSetsData[index].fillDateTime!)}",
                                                                      softWrap: true,
                                                                      style: setTitleStyle(
                                                                        context,
                                                                      )),
                                                                ],
                                                              ),
                                                              Row(
                                                                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                                                children: [
                                                                  Text("Report To: ",
                                                                      softWrap: true,
                                                                      style: setGreySubTitleStyle(
                                                                        context,
                                                                      )),
                                                                  skillSetsData[index].verifiedDateTime == null ||
                                                                          skillSetsData[index].verifiedDateTime!.isEmpty
                                                                      ? Container()
                                                                      : Text("Verified on:",
                                                                          style: setGreySubTitleStyle(
                                                                            context,
                                                                          )),
                                                                ],
                                                              ),
                                                              Row(
                                                                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                                                crossAxisAlignment: CrossAxisAlignment.start,
                                                                children: [
                                                                  Flexible(
                                                                    child: Padding(
                                                                      padding: const EdgeInsets.only(right: 16.0),
                                                                      child: Text(
                                                                        "${skillSetsData[index].reportto}",
                                                                        softWrap: true,
                                                                        style: setTitleStyle(
                                                                          context,
                                                                        ),
                                                                      ),
                                                                    ),
                                                                  ),
                                                                  skillSetsData[index].verifiedDateTime == null ||
                                                                          skillSetsData[index].verifiedDateTime!.isEmpty
                                                                      ? Container()
                                                                      : Text(
                                                                          "${convertTimestampToChatFormat(skillSetsData[index].verifiedDateTime!)}",
                                                                          softWrap: true,
                                                                          style: setTitleStyle(
                                                                            context,
                                                                          )),
                                                                ],
                                                              ),
                                                            ],
                                                          )
                                                        : Container(),
                                                    const SizedBox(height: 5),
                                                    Row(
                                                      mainAxisAlignment: MainAxisAlignment.end,
                                                      children: [
                                                        ConstrainedBox(
                                                          constraints: const BoxConstraints(minWidth: 80),
                                                          child: ElevatedButton(
                                                            onPressed: () async {
                                                              var result = await checkConnectivity();
                                                              if (result) {
                                                                final data = await Navigator.push(
                                                                    context,
                                                                    MaterialPageRoute(
                                                                      builder: (context) => ViewSkillSetScreen(
                                                                          skillSetsData: skillSetsData[index],
                                                                          reportsToList: reportsToList),
                                                                    ));
                                                                if (data != null) {
                                                                  refresh();
                                                                }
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
                                                                skillSetsData[index].fillStatus == 0 ? "Fill" : "View",
                                                                style: setButtonTextStyle(context),
                                                              ),
                                                            ),
                                                          ),
                                                        )
                                                      ],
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
                                : loadingProgressbar()),
                      ],
                    )
                  : const EmptyWidget(msg: 'No data available!'),
            ),
            Visibility(visible: _loading, child: loadingProgressbar())
          ],
        ),
      ),
    );
  }
}
