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
import '../../../../network/network.dart';
import '../../../../responsive_ui/responsive_ui.dart';
import '../../../../models/SkillSetsModels/SkillSetModel.dart';
import '../../../../../models/menu/Me menu/reportsto_model.dart' as te;

class ViewSkillSetScreen extends StatefulWidget {
  final Data skillSetsData;
  final List<te.Data> reportsToList;
  ViewSkillSetScreen({required this.skillSetsData, required this.reportsToList});

  @override
  State<ViewSkillSetScreen> createState() => _ViewSkillSetScreenState();
}

class _ViewSkillSetScreenState extends State<ViewSkillSetScreen> {
  bool loading = false;
  List answers = [];
  final GlobalKey<FormState> _formKey = GlobalKey<FormState>();

  @override
  void initState() {
    widget.skillSetsData.skillSetsID!.forEach((element) {
      answers.add(-1);
    });
    if (widget.skillSetsData.answerSkillsets != null) {
      List<String> answer = widget.skillSetsData.answerSkillsets!;
      for (int i = 0; i < answer.length; i++) {
        answers[i] = int.parse(answer[i]);
      }
    }

    super.initState();
  }

  static const List options = [0, 25, 50, 75, 100];

  Future addSkillSets() async {
    final skillSetsAnswersList = [];
    answers.forEach((element) {
      if (element == -1) {
        skillSetsAnswersList.add(0);
      } else {
        skillSetsAnswersList.add(element);
      }
    });
    print(skillSetsAnswersList);
    var result = await checkConnectivity();
    if (result) {
      try {
        String messageUrl = AppColors.baseURL + addSillSets;
        SharedPreferences prefs = await SharedPreferences.getInstance();
        String usId = await prefs.getString('userid')!;
        Map req = {
          "reportsTo": _selectedItem!.userMasterID!,
          "filledby": usId,
          "answerArray": skillSetsAnswersList,
          "monthlySkillsetsFormID": widget.skillSetsData.monthlySkillsetsFormID,
          "updateBy": usId,
          "updateByIp": "",
        };

        Network()
            .postBaseApiCall(
          messageUrl,
          jsonEncode(req),
        )
            .then((resp) async {
          if (resp.status == 200) {
            customToast('Form Filled Successfully');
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

  te.Data? _selectedItem;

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
            actions: const [],
          ),
          body: loading
              ? const Center(child: CircularProgressIndicator())
              : Form(
                  key: _formKey,
                  child: Column(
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
                                                  onTap: () {
                                                    widget.skillSetsData.fillStatus == 1
                                                        ? null
                                                        : setState(() {
                                                            answers[index] = options[gIndex];
                                                          });
                                                  },
                                                  child: Container(
                                                    decoration: BoxDecoration(
                                                      border: Border.all(
                                                          color: answers[index] == options[gIndex]
                                                              ? Colors.grey.shade50
                                                              : Colors.grey),
                                                      shape: BoxShape.circle,
                                                      color: answers[index] == options[gIndex]
                                                          ? AppColors.primaryColor
                                                          : Colors.white,
                                                    ),
                                                    child: Center(
                                                      child: Text(
                                                        "${options[gIndex]}%",
                                                        style: setTitleStyle(context).copyWith(
                                                            color: answers[index] == options[gIndex]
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
                      widget.skillSetsData.fillStatus == 1
                          ? Container()
                          : GestureDetector(
                              onTap: () {
                                if (widget.reportsToList.isEmpty) {
                                  customToast("Please add a reporting authority");
                                }
                              },
                              child: Padding(
                                padding: const EdgeInsets.symmetric(horizontal: 20.0, vertical: 4),
                                child: DropdownButtonHideUnderline(
                                  child: DropdownButtonFormField<te.Data>(
                                    autovalidateMode: AutovalidateMode.onUserInteraction,
                                    validator: (value) {
                                      if (value == null) {
                                        return 'Please select someone to report To';
                                      }
                                      return null;
                                    },
                                    decoration: InputDecoration(
                                      labelText: "Reports To*",
                                      labelStyle: setTitleStyle(context),
                                      errorStyle: setErrorTextStyle(context),
                                      focusedBorder: OutlineInputBorder(
                                        borderSide: const BorderSide(
                                          color: AppColors.primaryColor,
                                          width: 1.5,
                                        ),
                                        borderRadius: BorderRadius.circular(12.0),
                                      ),
                                      filled: true,
                                      fillColor: Colors.white,
                                      border: OutlineInputBorder(
                                        borderSide: const BorderSide(
                                          color: Colors.grey,
                                          width: 1.5,
                                        ),
                                        borderRadius: BorderRadius.circular(12.0),
                                      ),
                                      isDense: true,
                                    ),
                                    menuMaxHeight: height * 0.4,
                                    enableFeedback: true,
                                    borderRadius: BorderRadius.circular(20),
                                    hint: const Text("Select Reports To"),
                                    value: _selectedItem,
                                    onChanged: (te.Data? newValue) {
                                      if (widget.reportsToList.isEmpty) {
                                        customToast("Please add a reporting authority");
                                      } else {
                                        setState(() {
                                          _selectedItem = newValue;
                                        });
                                      }
                                    },
                                    isExpanded: true,
                                    items: widget.reportsToList.map((te.Data item) {
                                      return DropdownMenuItem<te.Data>(
                                        value: item,
                                        child: Text(item.name!),
                                      );
                                    }).toList(),
                                  ),
                                ),
                              ),
                            ),
                      widget.skillSetsData.fillStatus == 1
                          ? Container()
                          : Padding(
                              padding: const EdgeInsets.only(left: 20.0, right: 20, bottom: 10),
                              child: ConstrainedBox(
                                constraints: const BoxConstraints(
                                  minWidth: double.infinity,
                                ),
                                child: KElevatedBtn(
                                  onPressed: () async {
                                    if (answers.contains(-1)) {
                                      customToast("Please select an option for all questions.");
                                    } else {
                                      if (_formKey.currentState!.validate()) {
                                        addSkillSets();
                                      }
                                    }
                                  },
                                  btnText: "Submit",
                                ),
                              ),
                            ),
                    ],
                  ),
                )),
    );
  }
}
