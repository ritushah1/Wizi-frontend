import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:hrms/base/app_colors.dart';
import 'package:hrms/models/menu/master/employee_master/emp_joining_model/skill_category_by_company_model.dart' as sk;
import 'package:hrms/network/network.dart';
import 'package:hrms/responsive_ui/responsive_ui.dart';
import 'package:hrms/custom_widgets/misc/empty_widget.dart';

class SelectedSkillCategory {
  final List<String?> selectedIds;
  final List<String> selectedData;

  SelectedSkillCategory(this.selectedIds, this.selectedData);
}

class SkillCategoryFilterScreen extends StatefulWidget {
  final String? cmpid;

  const SkillCategoryFilterScreen({super.key, this.cmpid});

  @override
  State<SkillCategoryFilterScreen> createState() => _SkillCategoryFilterScreenState();
}

class _SkillCategoryFilterScreenState extends State<SkillCategoryFilterScreen> {
  List<sk.Data> dataList = [];
  int? departmentId;
  bool _loading = false;
  List<sk.Data> duplicateList = [];
  List<String?> selectedIds = [];
  List<String> selectedData = [];
  bool isMultiSelect = false;
  bool isFromExpense = false;

  @override
  void initState() {
    super.initState();
    _loadSkillCategory();
  }

  Future<void> _loadSkillCategory() async {
    setState(() {
      _loading = true;
    });

    String url = "${AppColors.baseURL}$companyWiseSkillCategoryDropdownUrl";
    Map req = {
      "companyMasterID": widget.cmpid.toString(),
    };
    await Network.postRequest<sk.SkillCategoryByCompanyIdModel>(
      url: url,
      fromJson: (json) => sk.SkillCategoryByCompanyIdModel.fromJson(json),
      body: jsonEncode(req),
    ).then((resp) {
      if (resp.status == 200) {
        dataList.clear();
        duplicateList.clear();
        resp.data?.forEach((element) {
          dataList.add(element);
          duplicateList.add(element);
        });
        setState(() {
          _loading = false;
        });
      } else {
        if (mounted) {
          setState(() {
            _loading = false;
          });
        }
      }
    }).catchError((e) {
      debugPrint(e.toString());
      if (mounted) {
        setState(() {
          _loading = false;
        });
      }
      if (mounted) customToast(e.toString());
    });
  }

  @override
  Widget build(BuildContext context) {
    double height = MediaQuery.of(context).size.height;
    return Scaffold(
      appBar: AppBar(
        title: Text(
          "Select Skill Category",
          style: setAppBarStyle(context),
        ),
        centerTitle: true,
        leadingWidth: MediaQuery.of(context).size.width * 0.10,
        toolbarHeight: responsiveUi().adjustHeight(height) * 0.05,
        iconTheme: setIconThemeStyle(context),
        actions: [
          Visibility(
            visible: selectedIds.isNotEmpty,
            child: setActionIconStyle(
              context,
              icon: Icons.check,
              onTap: () {
                Navigator.pop(
                  context,
                  SelectedSkillCategory(selectedIds, selectedData),
                );
              },
            ),
          ),
        ],
      ),
      body: Column(
        children: [
          Container(
            color: Colors.grey,
            padding: const EdgeInsets.symmetric(horizontal: 15.0, vertical: 10.0),
            child: TextField(
              onTapOutside: (event) {
                FocusManager.instance.primaryFocus?.unfocus();
              },
              onChanged: (value) {
                filterSearchResults(value);
              },
              style: setTitleStyle(context),
              decoration: InputDecoration(
                  fillColor: Colors.white,
                  filled: true,
                  hintText: "Search Here",
                  hintStyle: setTitleStyle(context),
                  contentPadding: const EdgeInsets.only(left: 10.0),
                  prefixIcon: const Icon(Icons.search),
                  border: const OutlineInputBorder(borderRadius: BorderRadius.all(Radius.circular(15.0)))),
            ),
          ),
          dataList.isNotEmpty
              ? Padding(
                  padding: const EdgeInsets.only(left: 15, top: 5),
                  child: Row(
                    children: [
                      Checkbox(
                        value: selectedIds.length == dataList.length,
                        onChanged: (value) {
                          setState(() {
                            if (value!) {
                              selectedIds.clear();
                              selectedData.clear();
                              dataList.forEach((branch) {
                                branch.isSelected = true;
                                selectedIds.add(branch.skillCategory);
                                selectedData.add(branch.displayName.toString());
                              });
                            } else {
                              dataList.forEach((user) {
                                user.isSelected = false;
                              });
                              selectedIds.clear();
                              selectedData.clear();
                            }
                          });
                        },
                      ),
                      Text(
                        "Select All",
                        style: setTitleStyle(context),
                      ),
                    ],
                  ),
                )
              : Container(),
          dataList.isNotEmpty
              ? const Divider(
                  thickness: 1.5,
                )
              : Container(),
          Expanded(
            child: _loading
                ? const Center(child: CircularProgressIndicator())
                : dataList.isEmpty
                    ? const EmptyWidget(msg: "Data not found!!")
                    : ListView.separated(
                        shrinkWrap: true,
                        itemCount: dataList.length,
                        padding: const EdgeInsets.only(bottom: 15.0),
                        separatorBuilder: (context, index) {
                          return const Divider(
                            color: Colors.grey,
                            height: 1.0,
                          );
                        },
                        itemBuilder: (BuildContext context, int index) {
                          return Padding(
                            padding: const EdgeInsets.symmetric(vertical: 5.0, horizontal: 15.0),
                            child: GestureDetector(
                              onTap: () {
                                dataList[index].isSelected;
                              },
                              child: Row(
                                children: [
                                  Checkbox(
                                    value: dataList[index].isSelected,
                                    onChanged: (value) {
                                      if (value == true) {
                                        dataList[index].isSelected = true;
                                        selectedIds.add(dataList[index].skillCategory);
                                        selectedData.add('${dataList[index].displayName}');
                                      } else {
                                        dataList[index].isSelected = false;
                                        selectedIds.remove(dataList[index].skillCategory);
                                        selectedData.remove(dataList[index].displayName);
                                      }
                                      setState(() {});
                                    },
                                  ),
                                  Expanded(
                                    child: ListTile(
                                      title: Text(
                                        "${dataList[index].displayName} ",
                                        style: setTitleStyle(context),
                                      ),
                                    ),
                                  )
                                ],
                              ),
                            ),
                          );
                        },
                      ),
          ),
        ],
      ),
    );
  }

  //
  void filterSearchResults(String query) {
    List<sk.Data> dummySearchList = [];
    dummySearchList.addAll(duplicateList);

    if (query.length > 0) {
      List<sk.Data> dummyListData = <sk.Data>[];
      dummySearchList.forEach((item) {
        String name = "${item.displayName}".toLowerCase();
        if (name.contains(query.toLowerCase())) {
          dummyListData.add(item);
        }
      });
      setState(() {
        dataList.clear();
        dataList.addAll(dummyListData);
      });
      return;
    } else {
      dataList.clear();
      dataList.addAll(duplicateList);
      setState(() {});
    }
  }
}
