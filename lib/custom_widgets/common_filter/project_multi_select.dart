import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:hrms/base/app_colors.dart';
import 'package:hrms/base/common_methods.dart';
import 'package:hrms/network/network.dart';
import 'package:hrms/responsive_ui/responsive_ui.dart';
import 'package:hrms/custom_widgets/misc/empty_widget.dart';
import 'package:hrms/main.dart';
import 'package:hrms/models/menu/master/employee_master/emp_project/emp_project_list_model.dart';

class SelectedProjects {
  final List<String?> selectedIds;
  final List<String> selectedData;

  SelectedProjects(this.selectedIds, this.selectedData);
}

class ProjectSelectScreen extends StatefulWidget {
  final String? cmpid;

  const ProjectSelectScreen({super.key, this.cmpid});

  @override
  State<ProjectSelectScreen> createState() => _ProjectSelectScreenState();
}

class _ProjectSelectScreenState extends State<ProjectSelectScreen> {
  //department
  List<Data> DataList = [];
  int? departmentId;
  bool _loading = false;
  List<Data> duplicateList = [];
  List<String?> selectedIds = [];
  List<String> selectedData = [];
  bool isMultiSelect = false;
  bool isFromExpense = false;

  @override
  void initState() {
    super.initState();
    _dataLoad();
  }

  Future<void> _dataLoad() async {
    setState(() {
      _loading = true;
    });
    var result = await checkConnectivity();

    if (result) {
      String url = "${AppColors.baseURL}project/v1/listProjects";
      Map req = {
        "status": 1,
        "companyMasterID": widget.cmpid,
      };
      await Network.postRequest<EmpProjectListModel>(
        url: url,
        fromJson: (json) => EmpProjectListModel.fromJson(json),
        body: jsonEncode(req),
      ).then((resp) {
        if (resp.status == 200) {
          DataList.clear();
          duplicateList.clear();
          resp.data?.forEach((element) {
            DataList.add(element);
            duplicateList.add(element);
          });

          for (int i = 0; i < DataList.length; i++) {
            selectedIds.forEach((element) {
              if (DataList[i].projectID == element) {
                DataList[i].isSelected = true;
                duplicateList[i].isSelected = true;
              }
            });
          }

          setState(() {
            _loading = false;
          });
        } else {
          setState(() {
            _loading = false;
          });
        }
      }).catchError((e) {
        debugPrint(e.toString());
        setState(() {
          _loading = false;
        });
        if (mounted) customToast(e.toString());
      });
    } else {
      setState(() {
        _loading = false;
      });
      connectionToast(context);
    }
  }


  @override
  Widget build(BuildContext context) {
    double height = MediaQuery.of(context).size.height;
    return Scaffold(
      appBar: AppBar(
        title: Text(
          "Select Project",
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
                  SelectedProjects(selectedIds, selectedData),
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
          DataList.isNotEmpty
              ? Padding(
                  padding: const EdgeInsets.only(left: 15, top: 5),
                  child: Row(
                    children: [
                      Checkbox(
                        value: selectedIds.length == DataList.length,
                        onChanged: (value) {
                          setState(() {
                            if (value!) {
                              selectedIds.clear();
                              selectedData.clear();
                              DataList.forEach((branch) {
                                branch.isSelected = true;
                                selectedIds.add(branch.projectID);
                                selectedData.add(branch.projectName.toString());
                              });
                            } else {
                              DataList.forEach((user) {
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
          DataList.isNotEmpty
              ? const Divider(
                  thickness: 1.5,
                )
              : Container(),
          Expanded(
            child: _loading
                ? const Center(child: CircularProgressIndicator())
                : DataList.isEmpty
                    ? const EmptyWidget(msg: "Data not found!!")
                    : ListView.separated(
                        shrinkWrap: true,
                        itemCount: DataList.length,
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
                                DataList[index].isSelected;
                              },
                              child: Row(
                                children: [
                                  Checkbox(
                                    value: DataList[index].isSelected,
                                    onChanged: (value) {
                                      if (value == true) {
                                        DataList[index].isSelected = true;
                                        selectedIds.add(DataList[index].projectID);
                                        selectedData.add('${DataList[index].projectName}');
                                      } else {
                                        DataList[index].isSelected = false;
                                        selectedIds.remove(DataList[index].projectID);
                                        selectedData.remove(DataList[index].projectName);
                                      }
                                      setState(() {});
                                    },
                                  ),
                                  Expanded(
                                    child: ListTile(
                                      title: Text(
                                        "${DataList[index].projectName} ",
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
    List<Data> dummySearchList = [];
    dummySearchList.addAll(duplicateList);

    if (query.length > 0) {
      List<Data> dummyListData = <Data>[];
      dummySearchList.forEach((item) {
        String name = "${item.projectName}".toLowerCase();
        if (name.contains(query.toLowerCase())) {
          dummyListData.add(item);
        }
      });
      setState(() {
        DataList.clear();
        DataList.addAll(dummyListData);
      });
      return;
    } else {
      DataList.clear();
      DataList.addAll(duplicateList);
      setState(() {});
    }
  }
}
