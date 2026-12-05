import 'package:flutter/material.dart';
import 'package:flutter/scheduler.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:hrms/models/leave_balance_model.dart' as te;

import '../../../base/app_colors.dart';
import '../../../base/common_ui_methods.dart';
import '../../../base/constants.dart';
import '../../../base/session_expire_alert.dart';
import '../../../custom_widgets/misc/empty_widget.dart';
import '../../../network/network.dart';
import '../../../responsive_ui/responsive_ui.dart';

class LeaveBalanceScreen extends StatefulWidget {
  const LeaveBalanceScreen({super.key});

  @override
  State<LeaveBalanceScreen> createState() => _LeaveBalanceScreenState();
}

class _LeaveBalanceScreenState extends State<LeaveBalanceScreen> {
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
    SharedPreferences prefs = await SharedPreferences.getInstance();
    String? userId = prefs.getString('userid');
    var companyId = prefs.getInt("companyId");

    String url = AppColors.baseURL +
        "userleave/v1/getUserLeaveBalance?companyMasterID=$companyId&userMasterID=$userId";

    await Network().leaveBalanceList(url).then((resp) {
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
      customToast(e.toString());
    });
  }

  @override
  Widget build(BuildContext context) {
    double height = MediaQuery.of(context).size.height;
    return Scaffold(
      appBar: AppBar(
        title: Text(
          "My Leave Balance",
          style: setAppBarStyle(context),
        ),
        centerTitle: true,
        leadingWidth: MediaQuery.of(context).size.width * 0.10,
        toolbarHeight: responsiveUi().adjustHeight(height) * 0.05,
        iconTheme: setIconThemeStyle(context),
      ),
      body: Stack(
        children: [
          Visibility(
            visible: !_loading || dataList.isNotEmpty,
            child: dataList.isNotEmpty
                ? ListView.builder(
                    shrinkWrap: true,
                    itemCount: dataList.length,
                    padding: EdgeInsets.symmetric(
                      horizontal: MediaQuery.of(context).size.width * 0.02,
                    ),
                    itemBuilder: (BuildContext context, int index) {
                      return LeaveBalancecard(index);
                    },
                  )
                : const EmptyWidget(msg: 'No data available!'),
          ),
          Visibility(visible: _loading, child: loadingProgressbar())
        ],
      ),
    );
  }

  Widget LeaveBalancecard(int i) {
    return Padding(
      padding: EdgeInsets.symmetric(
        vertical: MediaQuery.of(context).size.height * 0.01,
      ),
      child: Container(
        decoration: primaryDecoration(),
        padding: EdgeInsets.symmetric(
          vertical: MediaQuery.of(context).size.height * 0.01,
          horizontal: MediaQuery.of(context).size.width * 0.04,
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              "Leave Type : ${dataList[i].leaveDesc}  (${dataList[i].leaveName})",
              style: setTitleStyle(context),
            ),
            SizedBox(height: MediaQuery.of(context).size.height * 0.01),
            Text(
              "Leave Balance : ${dataList[i].balance == null || dataList[i].balance == "" ? "" : dataList[i].balance}",
              style: setTitleStyle(context),
            ),
          ],
        ),
      ),
    );
  }
}
