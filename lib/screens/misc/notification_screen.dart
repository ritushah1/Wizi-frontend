import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:flutter/scheduler.dart';
import 'package:flutter_widget_from_html_core/flutter_widget_from_html_core.dart';
import 'package:hrms/screens/misc/view_doc_screen.dart';
import 'package:intl/intl.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:hrms/base/constants.dart';
import 'package:hrms/base/req_constants.dart';
import 'package:hrms/custom_widgets/misc/empty_widget.dart';
import 'package:hrms/responsive_ui/responsive_ui.dart';
import '../../base/app_colors.dart';
import '../../base/common_methods.dart';
import '../../base/common_ui_methods.dart';
import '../../base/session_expire_alert.dart';
import '../../main.dart';
import '../../models/announcement_model.dart';
import '../../network/network.dart';
import '../home_screen.dart';

class NotificationScreen extends StatefulWidget {
  final bool fromNotification;
  const NotificationScreen({Key? key, required this.fromNotification}) : super(key: key);

  @override
  _NotificationScreenState createState() => _NotificationScreenState();
}

class _NotificationScreenState extends State<NotificationScreen> {
  bool _loading = true;
  List<Announcement> dataList = [];
  int _page = 1;
  int totalCount = 0;
  var scrollController = ScrollController();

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
      await _loadData();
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
        _loadData();
      } else {
        connectionToast(context);
      }
    }
  }

  _loadData() async {
    var result = await checkConnectivity();
    if (result) {
      setState(() {
        _loading = true;
      });

      SharedPreferences prefs = await SharedPreferences.getInstance();

      String? userId = prefs.getString('userid') ?? '';

      String url = AppColors.baseURL + getAnnouncementsUrl;

      Map req = {"limit": "10", "page": _page, paramUserMasterId: userId};

      await Network.postRequest<AnnouncementModel>(
        url: url,
        body: jsonEncode(req),
        fromJson: (json) => AnnouncementModel.fromJson(json),
        passedCurrentPermission: ""
      ).then((resp) {
        if (resp.status == 200) {
          if (totalCount == 0) {
            dataList.clear();
          }
          totalCount = resp.totalcount ?? 0;
          totalNotifications = 0;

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
          customToast(resp.message.toString());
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
            "Notifications",
            style: setAppBarStyle(context),
          ),
          leadingWidth: MediaQuery.of(context).size.width * 0.10,
          toolbarHeight: responsiveUi().adjustHeight(height) * 0.05,
          iconTheme: IconThemeData(
            size: responsiveUi().adjustWidth(width) * 0.060,
            color: Colors.white,
          ),
        ),
        body: Stack(
          children: [
            dataList.isNotEmpty
                ? Padding(
                    padding: EdgeInsets.only(
                      right: MediaQuery.of(context).size.width * 0.030,
                    ),
                    child: ListView.builder(
                      shrinkWrap: true,
                      controller: scrollController,
                      itemCount: dataList.length,
                      itemBuilder: (BuildContext context, int index) {
                        var color = Colors.white;
                        return Padding(
                          padding: EdgeInsets.all(MediaQuery.of(context).size.width * 0.01),
                          child: Container(
                            decoration: BoxDecoration(
                              gradient: const LinearGradient(
                                stops: [
                                  0.02,
                                  0.02,
                                ],
                                colors: [
                                  AppColors.primaryColor,
                                  Colors.white,
                                ],
                              ),
                              color: color,
                              boxShadow: const [
                                BoxShadow(
                                  color: Colors.black26,
                                  blurRadius: 8.0,
                                  offset: Offset(0.0, 5.0),
                                ),
                              ],
                              borderRadius: BorderRadius.circular(
                                10,
                              ),
                            ),
                            child: Padding(
                              padding: const EdgeInsets.all(15.0),
                              child: Row(
                                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                children: [
                                  Flexible(
                                    child: Row(
                                      crossAxisAlignment: CrossAxisAlignment.center,
                                      children: [
                                        Container(
                                          margin: EdgeInsets.only(
                                            left: MediaQuery.of(context).size.width * 0.015,
                                          ),
                                          decoration: const BoxDecoration(
                                            shape: BoxShape.circle,
                                            color: AppColors.primaryColor,
                                          ),
                                          child: Padding(
                                            padding: const EdgeInsets.all(
                                              4.0,
                                            ),
                                            child: Icon(
                                              Icons.notifications,
                                              size: MediaQuery.of(context).size.width / 20,
                                              color: Colors.white,
                                            ),
                                          ),
                                        ),
                                        const SizedBox(width: 14),
                                        Expanded(
                                          child: Column(
                                            crossAxisAlignment: CrossAxisAlignment.start,
                                            children: [
                                              Text(
                                                "${DateFormat("dd-MM-yyyy").format(DateTime.parse(dataList[index].announcementDate.toString()))}",
                                                style: setGreySub2TitleStyle(context),
                                              ),
                                              HtmlWidget(
                                                dataList[index].announcement.toString(),
                                                textStyle: setTitleStyle(context),
                                              ),
                                            ],
                                          ),
                                        ),
                                      ],
                                    ),
                                  ),
                                  buildAttachmentWidget(context, dataList[index].attachment),
                                ],
                              ),
                            ),
                          ),
                        );
                      },
                    ),
                  )
                : Visibility(visible: !_loading, child: const EmptyWidget(msg: "No announcement available")),
            Visibility(visible: _loading, child: loadingProgressbar())
          ],
        ),
      ),
    );
  }

  Widget buildAttachmentWidget(BuildContext context, String? attachment) {
    double width = MediaQuery.of(context).size.width;

    if (attachment == null || attachment.isEmpty) {
      return const SizedBox.shrink();
    }

    final fileType = getFileType(attachment);
    final fileUrl = "${AppColors.baseURL}uploads/announcement/$attachment";
    final fileTitle = "${attachment}";

    Widget child;

    if (fileType == 'image') {
      child = Container(
        constraints: BoxConstraints(maxHeight: width * 0.2),
        child: AspectRatio(
          aspectRatio: 1,
          child: ClipRRect(
            borderRadius: BorderRadius.circular(8),
            child: Image.network(
              fileUrl,
              fit: BoxFit.cover,
              loadingBuilder: (context, child, loadingProgress) {
                if (loadingProgress == null) return child;
                return const Center(child: CircularProgressIndicator());
              },
              errorBuilder: (context, error, stackTrace) => const Icon(Icons.error),
            ),
          ),
        ),
      );
    } else {
      IconData icon;
      Color color;

      if (fileType == 'pdf') {
        icon = Icons.picture_as_pdf;
        color = Colors.redAccent;
      } else if (fileType == 'excel') {
        icon = Icons.attach_file;
        color = Colors.green;
      } else {
        icon = Icons.help_outline;
        color = Colors.grey;
      }

      child = Container(
        height: width * 0.2,
        width: width * 0.2,
        decoration: BoxDecoration(
          color: Colors.grey.shade100,
          borderRadius: BorderRadius.circular(8),
        ),
        child: Icon(icon, color: color, size: 32),
      );
    }

    return GestureDetector(
      onTap: () async {
        Navigator.of(context).push(
          MaterialPageRoute(
            builder: (context) => ViewDocScreen(
              filePath: fileUrl,
              title: fileTitle,
            ),
          ),
        );
      },
      child: child,
    );
  }
}
