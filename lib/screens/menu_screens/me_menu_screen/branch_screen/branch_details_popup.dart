import 'dart:io';
import 'package:flutter/material.dart';
import 'package:flutter/scheduler.dart';
import 'package:hrms/base/common_ui_methods.dart';
import '../../../../base/app_colors.dart';

import '../../../../base/common_methods.dart';
import '../../../../base/session_expire_alert.dart';
import '../../../../main.dart';
import '../../../../network/network.dart';

class BranchWidget extends StatefulWidget {
  final String branchId;
  const BranchWidget({super.key, required this.branchId});

  @override
  State<BranchWidget> createState() => _BranchWidgetState();
}

class _BranchWidgetState extends State<BranchWidget> {
  bool loading = true;

  String? branchName, branchCode, branchAddress, branchCity, branchState, branchCountry;

  @override
  void initState() {
    super.initState();
    SchedulerBinding.instance.addPostFrameCallback((_) async {
      await _loadBranchData();
    });
  }

  _loadBranchData() async {
    var result = await checkConnectivity();
    if (result) {
      setState(() {
        loading = true;
      });
      String url = AppColors.baseURL + "branchmaster/v1/getbyid/${widget.branchId}";
      try {
        Network().getBranchDetails(url: url).then((resp) {
          if (resp.status == 200) {
            setState(() {
              branchName = resp.data?.branchName == null || resp.data?.branchName == ""
                  ? ""
                  : resp.data!.branchName;

              branchCode = resp.data?.branchCode == null || resp.data?.branchCode == ""
                  ? ""
                  : resp.data!.branchCode;

              branchAddress = resp.data?.branchAddress == null || resp.data?.branchAddress == ""
                  ? ""
                  : resp.data!.branchAddress;

              branchCity =
                  resp.data?.cityMasterCityName == null || resp.data?.cityMasterCityName == ""
                      ? ""
                      : resp.data!.cityMasterCityName;

              branchState = resp.data?.cityMasterStateMasterStateName == null ||
                      resp.data?.cityMasterStateMasterStateName == ""
                  ? ""
                  : resp.data!.cityMasterStateMasterStateName;

              branchCountry = resp.data?.cityMasterStateMasterCountryMasterCountryName == null ||
                      resp.data?.cityMasterStateMasterCountryMasterCountryName == ""
                  ? ""
                  : resp.data!.cityMasterStateMasterCountryMasterCountryName;
            });
            setState(() {
              loading = false;
            });
          } else if (resp.status == sessionTimeout) {
            setState(() {
              loading = false;
            });
            SessionExpireAlert().show(context);
          } else {
            setState(() {
              loading = false;
            });
            customToast('error getting branch details!');
          }
        });
      } on SocketException {
        setState(() {
          loading = false;
        });
        customToast(AppColors.serverError);
      } catch (e) {
        _catchError(e);
      }
    } else {
      connectionToast(context);
    }
  }

  _catchError(Object e) {
    if (mounted)
      setState(() {
        loading = false;
      });
    if (mounted) customToast('Having issue while loading profile!');
  }

  @override
  Widget build(BuildContext context) {
    return loading == false
        ? Container(
            padding: const EdgeInsets.only(left: 5, right: 5),
            decoration: const BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.only(
                topLeft: Radius.circular(20),
                topRight: Radius.circular(0),
                bottomLeft: Radius.circular(0),
                bottomRight: Radius.circular(20),
              ),
            ),
            child: Padding(
              padding: const EdgeInsets.all(10.0),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        "Branch Details",
                        style: TextStyle(
                          fontWeight: FontWeight.bold,
                          fontSize: MediaQuery.of(context).size.width >= 600
                              ? MediaQuery.of(context).size.width * 0.032
                              : MediaQuery.of(context).size.width * 0.042,
                        ),
                        textAlign: TextAlign.start,
                      ),
                      IconButton(
                        onPressed: () {
                          Navigator.pop(context);
                        },
                        icon: const Icon(Icons.close),
                        iconSize: 28,
                        alignment: Alignment.topRight,
                      ),
                    ],
                  ),
                  const Divider(thickness: 1),
                  const SizedBox(height: 20),
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Userinfo(
                        image: 'assets/images/company_name.jpeg',
                        title: '${branchName}',
                      ),
                      Userinfo(
                        image: 'assets/images/flat.png',
                        title: '${branchCode}',
                      ),
                      Userinfo(
                        image: 'assets/images/visit purpose.png',
                        title: '${branchAddress}',
                      ),
                      Userinfo(
                        image: 'assets/images/branch.png',
                        title: '${branchCity}',
                      ),
                      Userinfo(
                        image: 'assets/images/branch.png',
                        title: "${branchState}",
                      ),
                      Userinfo(
                        image: 'assets/images/branch.png',
                        title: '${branchCountry}',
                      ),
                    ],
                  ),
                  const SizedBox(height: 10),
                ],
              ),
            ),
          )
        : Visibility(visible: loading, child: loadingProgressbar());
  }

  Widget Userinfo({required String image, required String title}) {
    return Padding(
      padding: const EdgeInsets.only(top: 5),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Image.asset(
            image,
            width: MediaQuery.of(context).size.height * 0.03,
          ),
          const SizedBox(width: 7),
          Expanded(
            child: Text(
              "${title}",
              style: TextStyle(
                fontSize: MediaQuery.of(context).size.width >= 600
                    ? MediaQuery.of(context).size.width * 0.032
                    : MediaQuery.of(context).size.width * 0.042,
              ),
              overflow: TextOverflow.clip,
              textAlign: TextAlign.start,
            ),
          ),
        ],
      ),
    );
  }
}
