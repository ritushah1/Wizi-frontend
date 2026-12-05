import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:hrms/base/app_colors.dart';
import 'package:hrms/base/common_methods.dart';
import 'package:hrms/base/common_ui_methods.dart';
import 'package:hrms/base/constants.dart';
import 'package:hrms/base/req_constants.dart';
import 'package:hrms/base/session_expire_alert.dart';
import 'package:hrms/custom_widgets/misc/empty_widget.dart';
import 'package:hrms/main.dart';
import 'package:hrms/models/menu/Me%20menu/working_location/add_working_location.dart';
import 'package:hrms/network/network.dart';
import 'package:hrms/responsive_ui/responsive_ui.dart';

class WorkingLocationFilter {
  final List<int?> selectedIds;
  final List<String> selectedData;

  WorkingLocationFilter(this.selectedIds, this.selectedData);
}

class WorkingMultipleSelect extends StatefulWidget {
  final dynamic comId;
  final bool isMultiple;

  const WorkingMultipleSelect({super.key, this.comId, this.isMultiple = true});

  @override
  State<WorkingMultipleSelect> createState() => _WorkingMultipleSelectState();
}

class _WorkingMultipleSelectState extends State<WorkingMultipleSelect> {
  bool _loading = false;
  List<WorkingData> duplicateList = [];
  List<int?> selectedIds = [];
  List<String> selectedData = [];
  final List<WorkingData> dataList = [];

  @override
  void initState() {
    super.initState();
    _loadCompay();
  }

  _loadCompay() async {
    setState(() {
      _loading = true;
    });
    var result = await checkConnectivity();

    if (result) {
      SharedPreferences prefs = await SharedPreferences.getInstance();
      dynamic companyId;
      if (widget.comId != null) {
        companyId = widget.comId;
      } else {
        companyId = prefs.getInt("companyId");
      }
      String url = "${AppColors.baseURL}$workingLocationUrl";

      Map req = {paramCompanyMasterId: companyId, "status": 1};

      await Network().addWorkingLocation(url, jsonEncode(req)).then((resp) {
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
          "Select Working Location",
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
                  WorkingLocationFilter(selectedIds, selectedData),
                );
              },
            ),
          ),
        ],
      ),
      body: _loading
          ? loadingProgressbar()
          : Column(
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
                        border: const OutlineInputBorder(
                            borderRadius: BorderRadius.all(Radius.circular(15.0)))),
                  ),
                ),
                if (widget.isMultiple)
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
                                      dataList.forEach((data) {
                                        data.isSelected = true;
                                        selectedIds.add(data.workingLocationID);
                                        selectedData.add(data.workingLocationName.toString());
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
                if (widget.isMultiple)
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
                                  padding:
                                      const EdgeInsets.symmetric(vertical: 5.0, horizontal: 15.0),
                                  child: GestureDetector(
                                    onTap: () {
                                      setState(() {
                                        final isSelected = dataList[index].isSelected;
                                        if (widget.isMultiple) {
                                          dataList[index].isSelected = !isSelected;
                                          if (!isSelected) {
                                            selectedIds.add(dataList[index].workingLocationID);
                                            selectedData
                                                .add('${dataList[index].workingLocationName}');
                                          } else {
                                            selectedIds.remove(dataList[index].workingLocationID);
                                            selectedData
                                                .remove(dataList[index].workingLocationName);
                                          }
                                        } else {
                                          dataList.forEach((element) => element.isSelected = false);
                                          selectedIds.clear();
                                          selectedData.clear();

                                          dataList[index].isSelected = true;
                                          selectedIds.add(dataList[index].workingLocationID);
                                          selectedData
                                              .add('${dataList[index].workingLocationName}');

                                          Navigator.pop(
                                            context,
                                            WorkingLocationFilter(selectedIds, selectedData),
                                          );
                                        }
                                      });
                                    },
                                    child: Row(
                                      children: [
                                        if (widget.isMultiple)
                                          Checkbox(
                                            value: dataList[index].isSelected,
                                            onChanged: (value) {
                                              if (value == true) {
                                                dataList[index].isSelected = true;
                                                selectedIds.add(dataList[index].workingLocationID);
                                                selectedData
                                                    .add('${dataList[index].workingLocationName}');
                                              } else {
                                                dataList[index].isSelected = false;
                                                selectedIds
                                                    .remove(dataList[index].workingLocationID);
                                                selectedData
                                                    .remove(dataList[index].workingLocationName);
                                              }
                                              setState(() {});
                                            },
                                          ),
                                        Expanded(
                                          child: ListTile(
                                            title: Text(
                                              "${dataList[index].workingLocationName} ",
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

  void filterSearchResults(String query) {
    List<WorkingData> dummySearchList = [];
    dummySearchList.addAll(duplicateList);

    if (query.length > 0) {
      List<WorkingData> dummyListData = <WorkingData>[];
      dummySearchList.forEach((item) {
        String name = "${item.workingLocationName}".toLowerCase();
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
