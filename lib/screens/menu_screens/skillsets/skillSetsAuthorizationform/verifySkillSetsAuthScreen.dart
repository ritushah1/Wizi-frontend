import 'dart:convert';
import 'dart:io';
import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../../../../base/app_colors.dart';
import '../../../../base/common_methods.dart';
import '../../../../base/constants.dart';
import '../../../../base/session_expire_alert.dart';
import '../../../../custom_widgets/custom_elevated_btn.dart';
import '../../../../main.dart';
import '../../../../models/SkillSetsModels/skillSetsAuthModel.dart';
import '../../../../network/network.dart';
import '../../../../responsive_ui/responsive_ui.dart';

class ViewSkillSetsAuthScreen extends StatefulWidget {
  final Data skillSetsData;

  ViewSkillSetsAuthScreen({required this.skillSetsData});

  @override
  State<ViewSkillSetsAuthScreen> createState() => _ViewSkillSetsAuthScreenState();
}

class _ViewSkillSetsAuthScreenState extends State<ViewSkillSetsAuthScreen> {
  bool loading = false;
  List<int> formAnswers = [];

  @override
  void initState() {
    List<String> answer = widget.skillSetsData.answerSkillsets!;
    for (int i = 0; i < answer.length; i++) {
      formAnswers.add(int.parse(answer[i]));
    }
    super.initState();
  }

  static const List options = [0, 25, 50, 75, 100];

  Future updateSkillSetForm() async {
    var result = await checkConnectivity();
    if (result) {
      try {
        String messageUrl = AppColors.baseURL + updateSkillSetAnswers;
        SharedPreferences prefs = await SharedPreferences.getInstance();
        String usId = await prefs.getString('userid')!;
        Map req = {
          "answerArray": formAnswers,
          "monthlySkillsetsFormID": widget.skillSetsData.monthlySkillsetsFormID,
          "updateBy": usId,
          "updateByIp": "",
          "verifiedby": usId,
        };

        new Network()
            .postBaseApiCall(
          messageUrl,
          jsonEncode(req),
        )
            .then((resp) async {
          if (resp.status == 200) {
            await verifySkillForm();
          } else if (resp.status == sessionTimeout) {
            setState(() {
              loading = false;
            });
            SessionExpireAlert().show(context);
          } else {
            ScaffoldMessenger.of(context).showSnackBar(SnackBar(
              content: Text(
                "${resp.status}",
                textAlign: TextAlign.center,
              ),
              duration: const Duration(seconds: 2),
            ));
            if (mounted)
              setState(() {
                loading = false;
              });
          }
        }).whenComplete(() {
          if (mounted)
            setState(() {
              loading = false;
            });
        });
      } on SocketException {
        if (mounted)
          setState(() {
            loading = false;
          });
        ScaffoldMessenger.of(context).showSnackBar(const SnackBar(
          content: Text(
            'Check Your Internet Connection',
            textAlign: TextAlign.center,
          ),
          duration: Duration(seconds: 2),
        ));
      } catch (e) {
        if (mounted)
          setState(() {
            loading = false;
          });
        ScaffoldMessenger.of(context).showSnackBar(const SnackBar(
          content: Text(
            'Error occur while loading data!',
            textAlign: TextAlign.center,
          ),
          duration: Duration(seconds: 2),
        ));
      }
    } else {
      connectionToast(context);
    }
  }

  Future<void> verifySkillForm() async {
    var result = await checkConnectivity();
    if (result) {
      try {
        String messageUrl = AppColors.baseURL + verifySkillSetsForm;
        Map req = {"verified": 1, "monthlySkillsetsFormID": widget.skillSetsData.monthlySkillsetsFormID};

        Network()
            .postBaseApiCall(
          messageUrl,
          jsonEncode(req),
        )
            .then((resp) async {
          if (resp.status == 200) {
            customToast('Form verified successfully');
            setState(() {
              loading = false;
            });
            Navigator.pop(context, true);
          } else if (resp.status == sessionTimeout) {
            setState(() {
              loading = false;
            });
            SessionExpireAlert().show(context);
          } else {
            ScaffoldMessenger.of(context).showSnackBar(SnackBar(
              content: Text(
                "${resp.status}",
                textAlign: TextAlign.center,
              ),
              duration: const Duration(seconds: 2),
            ));
            if (mounted)
              setState(() {
                loading = false;
              });
          }
        }).whenComplete(() {
          if (mounted)
            setState(() {
              loading = false;
            });
        });
      } on SocketException {
        if (mounted)
          setState(() {
            loading = false;
          });
        ScaffoldMessenger.of(context).showSnackBar(const SnackBar(
          content: Text(
            'Check Your Internet Connection',
            textAlign: TextAlign.center,
          ),
          duration: Duration(seconds: 2),
        ));
      } catch (e) {
        if (mounted)
          setState(() {
            loading = false;
          });
        ScaffoldMessenger.of(context).showSnackBar(const SnackBar(
          content: Text(
            'Error occur while loading data!',
            textAlign: TextAlign.center,
          ),
          duration: Duration(seconds: 2),
        ));
      }
    } else {
      connectionToast(context);
    }
  }

  @override
  Widget build(BuildContext context) {
    double width = MediaQuery.of(context).size.width;
    double height = MediaQuery.of(context).size.height;
    return WillPopScope(
      onWillPop: () async {
        Navigator.pop(context, true);
        return true;
      },
      child: Scaffold(
          appBar: AppBar(
            title: Text(
              "Skill Sets Authorization Form",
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
          body: loading
              ? const Center(child: CircularProgressIndicator())
              : Column(
                  children: [
                    Expanded(
                      child: ListView.builder(
                        itemCount: widget.skillSetsData.skillSetsID!.length,
                        shrinkWrap: true,
                        itemBuilder: (context, index) {
                          return Container(
                            margin: const EdgeInsets.symmetric(vertical: 12, horizontal: 15),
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
                              padding: const EdgeInsets.fromLTRB(15, 15, 15, 15),
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Container(
                                    width: width,
                                    margin: const EdgeInsets.only(bottom: 5.0),
                                    child: Text(
                                      'Question ${index + 1} : ',
                                      style: setSubTitleStyle(context),
                                    ),
                                  ),
                                  Padding(
                                    padding: const EdgeInsets.symmetric(horizontal: 8.0),
                                    child: Column(
                                      crossAxisAlignment: CrossAxisAlignment.start,
                                      mainAxisAlignment: MainAxisAlignment.start,
                                      children: [
                                        Text(
                                          '${widget.skillSetsData.skillSetsID![index].skillSet}',
                                          softWrap: true,
                                          style: setBigTitleStyle(context).copyWith(fontWeight: FontWeight.bold),
                                        ),
                                        const SizedBox(height: 16),
                                        SizedBox(
                                          width: double.infinity,
                                          child: GridView.builder(
                                            physics: const NeverScrollableScrollPhysics(),
                                            itemBuilder: (context, gIndex) {
                                              return GestureDetector(
                                                onTap: widget.skillSetsData.verified == 1
                                                    ? null
                                                    : () {
                                                        setState(() {
                                                          formAnswers[index] = options[gIndex];
                                                        });
                                                      },
                                                child: Container(
                                                  decoration: BoxDecoration(
                                                    border: Border.all(
                                                        color: formAnswers[index] == options[gIndex]
                                                            ? Colors.grey.shade50
                                                            : Colors.grey),
                                                    shape: BoxShape.circle,
                                                    color: formAnswers[index] == options[gIndex]
                                                        ? AppColors.primaryColor
                                                        : Colors.white,
                                                  ),
                                                  child: Center(
                                                    child: Text(
                                                      "${options[gIndex]}%",
                                                      style: setTitleStyle(context).copyWith(
                                                          color: formAnswers[index] == options[gIndex]
                                                              ? Colors.white
                                                              : Colors.black),
                                                    ),
                                                  ),
                                                ),
                                              );
                                            },
                                            itemCount: options.length,
                                            shrinkWrap: true,
                                            gridDelegate: const SliverGridDelegateWithMaxCrossAxisExtent(
                                              maxCrossAxisExtent: 65,
                                              mainAxisSpacing: 10,
                                              crossAxisSpacing: 10,
                                            ),
                                          ),
                                        ),
                                      ],
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          );
                        },
                      ),
                    ),
                    widget.skillSetsData.verified == 1
                        ? Container()
                        : Padding(
                            padding: const EdgeInsets.only(left: 20.0, right: 20, bottom: 10),
                            child: ConstrainedBox(
                              constraints: const BoxConstraints(
                                minWidth: double.infinity,
                              ),
                              child: KElevatedBtn(
                                onPressed: () async {
                                  updateSkillSetForm();
                                },
                                btnText: "Verify",
                              ),
                            ),
                          ),
                  ],
                )),
    );
  }
}
