import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:skeletonizer/skeletonizer.dart';
import 'package:hrms/base/app_colors.dart';
import 'package:hrms/models/dashboardteam_model.dart' as dashboardmyteam;
 import 'package:hrms/screens/misc/privacyPolicyScreen.dart';
import '../models/company_branch_list_model.dart';
import '../responsive_ui/responsive_ui.dart';
import '../models/NewBirthdayModel.dart' as te;
import '../models/WorkAnniversaryModel.dart' as we;

class DummyMapScreen extends StatefulWidget {
  const DummyMapScreen({Key? key}) : super(key: key);

  @override
  State<DummyMapScreen> createState() => _DummyMapScreenState();
}

class _DummyMapScreenState extends State<DummyMapScreen> {
  bool isMapLoader = false;
  List<dashboardmyteam.Data> teamDataList = [];
  List<CompanyBranchListModel> branchs = [];
  List<te.Data> dataList = [];
  List<we.Data> WorkAnniversaryList = [];
  bool isInternetEnable = false;

  @override
  Widget build(BuildContext context) {
    double height = MediaQuery.of(context).size.height;
    // double width = MediaQuery.of(context).size.width;

    return Scaffold(
      appBar: AppBar(
        title: Text(
          "Home",
          style: setAppBarStyle(context),
        ),
        centerTitle: false,
        automaticallyImplyLeading: false,
        leadingWidth: MediaQuery.of(context).size.width * 0.10,
        toolbarHeight: responsiveUi().adjustHeight(height) * 0.05,
        actions: [
          PopupMenuButton(
            position: PopupMenuPosition.under,
            itemBuilder: (context) => [
              const PopupMenuItem(
                value: 0,
                child: Text(
                  "Privacy Policy",
                  textAlign: TextAlign.start,
                ),
              ),
            ],
            onSelected: (result) {
              if (result == 0) {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => const PrivacyPolicy(),
                  ),
                );
              }
            },
            child: const Icon(Icons.more_vert),
          ),
          const Padding(
            padding: EdgeInsets.symmetric(horizontal: 4.0),
            child: Padding(
              padding: EdgeInsets.all(8.0),
              child: Icon(
                Icons.inbox,
              ),
            ),
          ),
          const Padding(
            padding: EdgeInsets.symmetric(horizontal: 4.0),
            child: Padding(
              padding: EdgeInsets.all(8.0),
              child: Icon(
                Icons.notifications,
              ),
            ),
          )
        ],
      ),
      resizeToAvoidBottomInset: false,
      body: const SafeArea(
        child: true
            ? Center(
                child: CircularProgressIndicator(),
              )
            : Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisAlignment: MainAxisAlignment.start,
          children: [
            // Row(
            //   crossAxisAlignment: CrossAxisAlignment.end,
            //   mainAxisAlignment: MainAxisAlignment.spaceBetween,
            //   children: [
            //     const HomeTitle(
            //       icon: "assets/images/Group 373.png",
            //       title: 'My Team',
            //     ),
            //     TextButton(
            //       onPressed: () async {},
            //       child: Text(
            //         "View All",
            //         style: setTitleStyle(context),
            //       ),
            //     )
            //   ],
            // ),
            // CustomTeamCard(),
            // Column(
            //   crossAxisAlignment: CrossAxisAlignment.start,
            //   children: [
            //     Row(
            //       mainAxisAlignment: MainAxisAlignment.spaceBetween,
            //       children: [
            //         const HomeTitle(
            //           icon: "assets/images/Group 375.png",
            //           title: 'Birthdays',
            //         ),
            //         TextButton(
            //           onPressed: () {},
            //           child: Text(
            //             "View All",
            //             style: setTitleStyle(context),
            //           ),
            //         )
            //       ],
            //     ),
            //     BirthdayCard(),
            //   ],
            // ),
            // Column(
            //   crossAxisAlignment: CrossAxisAlignment.start,
            //   children: [
            //     Row(
            //       mainAxisAlignment: MainAxisAlignment.spaceBetween,
            //       children: [
            //         const HomeTitle(
            //           icon: "assets/images/work.png",
            //           title: 'Work Anniversary',
            //         ),
            //         TextButton(
            //           onPressed: () {},
            //           child: Text(
            //             "View All",
            //             style: setTitleStyle(context),
            //           ),
            //         )
            //       ],
            //     ),
            //     anniversaryCard(),
            //   ],
            // ),
          ],
        ),
      ),
    );
  }

  Widget CustomTeamCard() {
    double height = MediaQuery.of(context).size.height;
    double width = MediaQuery.of(context).size.width;
    return SizedBox(
        height: MediaQuery.of(context).size.height >= 1000
            ? MediaQuery.of(context).size.height * 0.200
            : MediaQuery.of(context).size.height * 0.140,
        child: Skeletonizer(
            child: Stack(
          children: [
            Container(
              width: responsiveUi().IncreaseWidth(width) * 0.28,
              margin: EdgeInsets.fromLTRB(
                  responsiveUi().IncreaseWidth(width) * 0.025, //15.0,
                  responsiveUi().IncreaseWidth(width) * 0.055, //25.0,
                  responsiveUi().IncreaseWidth(width) * 0.01, //5.0,
                  responsiveUi().IncreaseWidth(width) * 0.01 //5.0,
                  ),
              decoration: BoxDecoration(
                gradient: const LinearGradient(
                  stops: [
                    0.05,
                    0.02,
                  ],
                  colors: [
                    AppColors.primaryColor,
                    Colors.white,
                  ],
                ),
                color: Colors.white,
                boxShadow: const [
                  BoxShadow(
                    color: Colors.black12,
                    blurRadius: 2.0,
                    offset: Offset(
                      4.0,
                      0.0,
                    ),
                  ),
                ],
                borderRadius: BorderRadius.circular(
                  10,
                ),
              ),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  const SizedBox(
                    height: 10,
                  ),
                  Align(
                    child: Padding(
                      padding: EdgeInsets.all(
                        responsiveUi().IncreaseWidth(width) * 0.02,
                      ),
                      child: RichText(
                        textAlign: TextAlign.center,
                        text: TextSpan(
                          text: "..............\n......................",
                          style: TextStyle(
                            color: Colors.black,
                            fontSize: responsiveUi().IncreaseWidth(width) * 0.030,
                            fontFamily: 'NunitoSans',
                          ),
                        ),
                      ),
                    ),
                  ),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.end,
                    children: [
                      Container(
                        decoration: const BoxDecoration(shape: BoxShape.circle),
                        margin: const EdgeInsets.fromLTRB(0, 0, 5, 5),
                        child: Center(
                            child: Icon(
                                                  Icons.circle,
                                                  size: 0.025 * responsiveUi().IncreaseWidth(width),
                                                )),
                      )
                    ],
                  ),
                ],
              ),
              // ),
            ),
            Container(
              margin: EdgeInsets.only(
                left: MediaQuery.of(context).size.width * 0.08,
                top: MediaQuery.of(context).size.width * 0.01,
              ),
              width: 0.13 * responsiveUi().IncreaseWidth(width),
              height: 0.04 * responsiveUi().IncreaseHeight(height),
              decoration: const BoxDecoration(
                shape: BoxShape.circle,
                color: Colors.white,
              ),
              child: const Center(child: Icon(Icons.person)),
            ),
          ],
        )));
  }

// birthday card
  Widget BirthdayCard() {
    double height = MediaQuery.of(context).size.height;
    // print("height : ${height}");
    double width = MediaQuery.of(context).size.width;
    return SizedBox(
      height: dataList.isEmpty
          ? 0
          : MediaQuery.of(context).size.height >= 1000
              ? MediaQuery.of(context).size.height * 0.200
              : MediaQuery.of(context).size.height * 0.140,
      child: ListView.builder(
        scrollDirection: Axis.horizontal,
        itemCount: dataList.length,
        itemBuilder: (BuildContext context, int index) {
          return Stack(
            children: [
              Container(
                width: responsiveUi().IncreaseWidth(width) * 0.35,
                margin: EdgeInsets.fromLTRB(
                    responsiveUi().IncreaseWidth(width) * 0.025, //15.0,
                    responsiveUi().IncreaseWidth(width) * 0.055, //25.0,
                    responsiveUi().IncreaseWidth(width) * 0.01, //5.0,
                    responsiveUi().IncreaseWidth(width) * 0.01 //5.0,
                    ),
                decoration: BoxDecoration(
                  gradient: const LinearGradient(
                    stops: [
                      0.05,
                      0.02,
                    ],
                    colors: [
                      AppColors.primaryColor,
                      Colors.white,
                    ],
                  ),
                  color: Colors.white,
                  boxShadow: const [
                    BoxShadow(
                      color: Colors.black12,
                      blurRadius: 2.0,
                      offset: Offset(
                        4.0,
                        0.0,
                      ),
                    ),
                  ],
                  borderRadius: BorderRadius.circular(
                    10,
                  ),
                ),
                child: Padding(
                  padding: EdgeInsets.only(
                    left: MediaQuery.of(context).size.width * 0.04,
                  ),
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Align(
                        alignment: Alignment.topRight,
                        child: Padding(
                          padding: EdgeInsets.only(
                            top: MediaQuery.of(context).size.height * 0.01,
                            right: MediaQuery.of(context).size.width * 0.02,
                            bottom: MediaQuery.of(context).size.width * 0.02,
                          ),
                          child: SizedBox(
                            // width: MediaQuery.of(context).size.width >= 600
                            //     ? MediaQuery.of(context).size.width * 0.07
                            //     : MediaQuery.of(context).size.width * 0.07,
                            width: MediaQuery.of(context).size.width * 0.07,
                            child: Image.asset(
                              'assets/images/Group 375.png',
                            ),
                          ),
                        ),
                      ),
                      Expanded(
                        child: SingleChildScrollView(
                          scrollDirection: Axis.vertical,
                          child: RichText(
                            text: TextSpan(
                              text: dataList[index].displayName.toString() + "\n",
                              style: setBirthdaynameStyle(context),
                              children: [
                                TextSpan(
                                  text: DateFormat("dd-MMM").format(DateTime.parse(
                                      "${dataList[index].employeeJoiningDetailsDob}")),
                                  style: TextStyle(
                                    color: Colors.black45,
                                    fontSize: responsiveUi().IncreaseWidth(width) * 0.025,
                                    fontFamily: 'NunitoSans',
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
              Container(
                margin: EdgeInsets.only(
                  left: MediaQuery.of(context).size.width * 0.08,
                  top: MediaQuery.of(context).size.width * 0.01,
                ),
                width: 0.13 * responsiveUi().IncreaseWidth(width),
                height: 0.04 * responsiveUi().IncreaseHeight(height),
                decoration: const BoxDecoration(
                  shape: BoxShape.circle,
                  color: Colors.white,
                ),
                child: Center(
                  child: dataList[index].photo == null ||
                          dataList[index].photo == '' ||
                          dataList[index].photo == 'null'
                      ? const Icon(Icons.person)
                      : CircleAvatar(
                          radius: 0.020 * responsiveUi().IncreaseHeight(height),
                          backgroundImage: NetworkImage(
                            "${AppColors.baseURL}uploads/user/photo/" +
                                dataList[index].photo.toString(),
                          ),
                        ),
                ),
              )
            ],
          );
        },
      ),
    );
  } // birthday card

  Widget mContainer({required Color containerColor, required String Title, required int days}) {
    double width = MediaQuery.of(context).size.width;
    return Flexible(
      child: Padding(
        padding: const EdgeInsets.only(top: 10.0),
        child: Stack(
          children: [
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 10.0),
              child: Container(
                height: MediaQuery.of(context).size.width * 0.24,
                width: double.infinity,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(12),
                  border: Border.all(color: containerColor),
                  gradient: LinearGradient(
                    begin: Alignment.centerLeft,
                    end: Alignment.bottomRight,
                    colors: [
                      containerColor,
                      Colors.black,
                    ],
                  ),
                ),
                child: Padding(
                  padding: const EdgeInsets.only(left: 10.0, top: 10.0),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        Title,
                        style: TextStyle(
                          fontSize: width * 0.045,
                          color: Colors.white,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 10.0),
              child: Container(
                height: MediaQuery.of(context).size.width * 0.24,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(12),
                  border: Border.all(color: containerColor),
                ),
                child: Padding(
                  padding: const EdgeInsets.only(right: 8.0),
                  child: Align(
                    alignment: Alignment.bottomRight,
                    child: Text(
                      '$days',
                      style: TextStyle(
                        color: Colors.white,
                        fontWeight: FontWeight.w900,
                        fontSize: width * 0.11,
                        shadows: const [
                          Shadow(
                            color: Colors.black,
                            offset: Offset(0, 0), // Adjust the X and Y offset as needed
                            blurRadius: 5, // Adjust the blur radius as needed
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
              ),
            )
          ],
        ),
      ),
    );
  }

  Widget anniversaryCard() {
    double height = MediaQuery.of(context).size.height;
    double width = MediaQuery.of(context).size.width;
    return SizedBox(
      height: WorkAnniversaryList.isEmpty
          ? 0
          : MediaQuery.of(context).size.height >= 1000
              ? MediaQuery.of(context).size.height * 0.200
              : MediaQuery.of(context).size.height * 0.140,
      child: ListView.builder(
        scrollDirection: Axis.horizontal,
        itemCount: WorkAnniversaryList.length,
        itemBuilder: (BuildContext context, int index) {
          return Stack(
            children: [
              Container(
                width: responsiveUi().IncreaseWidth(width) * 0.35,
                margin: EdgeInsets.fromLTRB(
                    responsiveUi().IncreaseWidth(width) * 0.025, //15.0,
                    responsiveUi().IncreaseWidth(width) * 0.055, //25.0,
                    responsiveUi().IncreaseWidth(width) * 0.01, //5.0,
                    responsiveUi().IncreaseWidth(width) * 0.01 //5.0,
                    ),
                decoration: BoxDecoration(
                  gradient: const LinearGradient(
                    stops: [
                      0.05,
                      0.02,
                    ],
                    colors: [
                      AppColors.primaryColor,
                      Colors.white,
                    ],
                  ),
                  color: Colors.white,
                  boxShadow: const [
                    BoxShadow(
                      color: Colors.black12,
                      blurRadius: 2.0,
                      offset: Offset(
                        4.0,
                        0.0,
                      ),
                    ),
                  ],
                  borderRadius: BorderRadius.circular(
                    10,
                  ),
                ),
                child: Padding(
                  padding: EdgeInsets.only(
                    left: MediaQuery.of(context).size.width * 0.04,
                  ),
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Align(
                        alignment: Alignment.topRight,
                        child: Padding(
                          padding: EdgeInsets.only(
                            top: MediaQuery.of(context).size.height * 0.01,
                            right: MediaQuery.of(context).size.width * 0.02,
                            bottom: MediaQuery.of(context).size.width * 0.02,
                          ),
                          child: SizedBox(
                            // width: MediaQuery.of(context).size.width >= 600
                            //     ? MediaQuery.of(context).size.width * 0.07
                            //     : MediaQuery.of(context).size.width * 0.07,
                            width: MediaQuery.of(context).size.width * 0.07,
                            child: Image.asset(
                              'assets/images/work.png',
                            ),
                          ),
                        ),
                      ),
                      Expanded(
                        child: SingleChildScrollView(
                          scrollDirection: Axis.vertical,
                          child: RichText(
                            text: TextSpan(
                              text: WorkAnniversaryList[index].displayName.toString() + "\n",
                              style: setBirthdaynameStyle(context),
                              children: [
                                TextSpan(
                                  text: DateFormat("dd-MMM").format(DateTime.parse(
                                      "${WorkAnniversaryList[index].employeeJoiningDetailsJoiningDate}")),
                                  style: TextStyle(
                                    color: Colors.black45,
                                    fontSize: responsiveUi().IncreaseWidth(width) * 0.025,
                                    fontFamily: 'NunitoSans',
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
              Container(
                margin: EdgeInsets.only(
                  left: MediaQuery.of(context).size.width * 0.08,
                  top: MediaQuery.of(context).size.width * 0.01,
                ),
                width: 0.13 * responsiveUi().IncreaseWidth(width),
                height: 0.04 * responsiveUi().IncreaseHeight(height),
                decoration: const BoxDecoration(
                  shape: BoxShape.circle,
                  color: Colors.white,
                ),
                child: Center(
                  child: WorkAnniversaryList[index].photo == null ||
                          WorkAnniversaryList[index].photo == '' ||
                          WorkAnniversaryList[index].photo == 'null'
                      ? const Icon(Icons.person)
                      : CircleAvatar(
                          radius: 0.020 * responsiveUi().IncreaseHeight(height),
                          backgroundImage: NetworkImage("${AppColors.baseURL}uploads/user/photo/" +
                              WorkAnniversaryList[index].photo!.toString())),
                ),
              )
            ],
          );
        },
      ),
    );
  }
}
