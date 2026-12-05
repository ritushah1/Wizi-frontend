import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:hrms/base/app_colors.dart';
import 'package:hrms/main.dart';
import 'package:hrms/responsive_ui/responsive_ui.dart';
import 'package:hrms/screens/misc/my_team/my_team_screen.dart';
import 'package:hrms/screens/misc/my_team/team_attendace_screen.dart';

class MyTeamTabScreen extends StatefulWidget {
  const MyTeamTabScreen({super.key});

  @override
  State<MyTeamTabScreen> createState() => _MyTeamTabScreenState();
}

class _MyTeamTabScreenState extends State<MyTeamTabScreen> with SingleTickerProviderStateMixin {
  late TabController tabController;
  bool loading = false;
  String? teamAttendancedate = DateFormat('yyyy-MM-dd').format(DateTime.now());
  var selected_date = "Today";
  String? attedanceInForm = "";
  ValueNotifier<String?> dateNotifier =
      ValueNotifier<String?>(DateFormat('yyyy-MM-dd').format(DateTime.now()));

  @override
  void initState() {
    tabController = TabController(length: 2, vsync: this);
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    double width = MediaQuery.of(context).size.width;
    double height = MediaQuery.of(context).size.height;
    return Scaffold(
      appBar: AppBar(
        title: Text(
          "Team",
          style: setAppBarStyle(context),
        ),
        centerTitle: true,
        leadingWidth: MediaQuery.of(context).size.width * 0.10,
        toolbarHeight: responsiveUi().adjustHeight(height) * 0.05,
        actions: [
          InkWell(
            onTap: () async {
              var result = await checkConnectivity();
              if (result) {
                FocusScope.of(context).requestFocus(new FocusNode());
                showDatePicker(
                  context: context,
                  initialDate: DateTime.now(),
                  firstDate: DateTime(2000),
                  lastDate: DateTime.now(),
                ).then((value) async {
                  if (value != null) {
                    try {
                      if (DateFormat('dd-MM-yyyy').format(value) ==
                          DateFormat('dd-MM-yyyy').format(DateTime.now())) {
                        setState(() {
                          selected_date = "Today";
                          teamAttendancedate = DateFormat('yyyy-MM-dd').format(value);
                        });
                        dateNotifier.value = DateFormat('yyyy-MM-dd').format(value);
                      } else {
                        if (mounted) {
                          setState(() {
                            selected_date = DateFormat('dd-MM-yyyy').format(value);
                            teamAttendancedate = DateFormat('yyyy-MM-dd').format(value);
                          });
                          dateNotifier.value = DateFormat('yyyy-MM-dd').format(value);
                        }
                      }
                    } catch (e) {
                      if (mounted) {
                        setState(() {
                          loading = false;
                        });
                        customToast(AppColors.connectError);
                      }
                    }
                  }
                });
              } else {
                customToast(AppColors.connectError);
              }
            },
            child: Padding(
              padding: const EdgeInsets.only(
                right: 16,
              ),
              child: Container(
                decoration: BoxDecoration(
                    border: Border.all(color: Colors.white),
                    borderRadius: BorderRadius.circular(6)),
                child: Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 8.0),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    crossAxisAlignment: CrossAxisAlignment.center,
                    children: <Widget>[
                      Text(
                        '$selected_date',
                        style: TextStyle(
                          fontSize: responsiveUi().adjustWidth(width) * 0.030,
                        ),
                      ),
                      const SizedBox(
                        width: 5,
                      ),
                      Icon(
                        Icons.date_range,
                        size: responsiveUi().adjustWidth(width) * 0.04,
                        color: Colors.white,
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ),
        ],
        bottom: TabBar(
          controller: tabController,
          tabAlignment: TabAlignment.fill,
          unselectedLabelColor: Colors.white,
          labelColor: Colors.white,
          labelStyle: setButtonTextStyle(context)
              .copyWith(color: Colors.white, fontWeight: FontWeight.bold),
          unselectedLabelStyle:
              setTitleStylee(context).copyWith(color: Colors.white, fontWeight: FontWeight.bold),
          indicatorColor: Colors.white,
          tabs: const [
            Tab(text: 'Immediate'),
            Tab(text: 'My Team'),
          ],
        ),
      ),
      body: TabBarView(
        controller: tabController,
        children: [
          MyTeamScreen(
            dateNotifier: dateNotifier,
          ),
          TeamAttendanceScreen(
            dateNotifier: dateNotifier,
          ),
        ],
      ),
    );
  }
}
