import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:hrms/base/app_colors.dart';
import 'package:hrms/base/common_methods.dart';
import 'package:hrms/base/common_ui_methods.dart';
import 'package:hrms/base/req_constants.dart';
import 'package:hrms/models/menu/master/salary_grade/payhead_model.dart';
import 'package:hrms/network/network.dart';
import 'package:hrms/responsive_ui/responsive_ui.dart';
import 'package:hrms/custom_widgets/misc/empty_widget.dart';
import 'package:hrms/main.dart';

class multiplePayHead {
  final List<int?> selectedIds;
  final List<String> selectedDivision;

  multiplePayHead(this.selectedIds, this.selectedDivision);
}

class MultiplePayHeadFilter extends StatefulWidget {
  final String? cmpId;
  final bool isMultiple;

  const MultiplePayHeadFilter({super.key, this.cmpId, this.isMultiple = true});

  @override
  State<MultiplePayHeadFilter> createState() => _MultiplePayHeadFilterState();
}

class _MultiplePayHeadFilterState extends State<MultiplePayHeadFilter> {
  List<Data> dataList = [];
  bool _loading = false;
  List<Data> duplicateList = [];
  List<int?> selectedIds = [];
  List<String> selectedData = [];

  @override
  void initState() {
    super.initState();
    _loadData();
  }

  _loadData() async {
    setState(() {
      _loading = true;
    });
    var result = await checkConnectivity();

    if (result) {
      String url = AppColors.baseURL + 'hrsalaryfields/v1/getcompanypayhead';
      Map req = {"page": "", "limit": "", paramCompanyMasterId: widget.cmpId};

      await Network.postRequest<PayHeadModel>(
        url: url,
        body: jsonEncode(req),
        fromJson: (json) => PayHeadModel.fromJson(json),
      ).then((resp) {
        if (resp.status == 200) {
          dataList.clear();
          duplicateList.clear();
          List<int> excludedPayheadIds = [1, 9, 16, 17, 24, 34, 43, 78, 83];

          resp.data?.forEach((element) {
            var payheadMasterId = element.payheadmaster?.payheadMasterId;
            if (element.salaryFieldSrNo == 'A' && !excludedPayheadIds.contains(payheadMasterId)) {
              dataList.add(element);
              duplicateList.add(element);
            }
          });

          setState(() {
            _loading = false;
          });
        } else {
          setState(() {
            _loading = false;
          });
        }
      }).catchError((e) {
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
          "Select PayHead",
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
                  multiplePayHead(selectedIds, selectedData),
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
                                        selectedIds.add(data.payheadmaster?.payheadMasterId);
                                        selectedData
                                            .add(data.payheadmaster!.payheadName.toString());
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
                                            selectedIds.add(
                                                dataList[index].payheadmaster!.payheadMasterId);
                                            selectedData.add(
                                                '${dataList[index].payheadmaster!.payheadName}');
                                          } else {
                                            selectedIds.remove(
                                                dataList[index].payheadmaster!.payheadMasterId);
                                            selectedData
                                                .remove(dataList[index].payheadmaster!.payheadName);
                                          }
                                        } else {
                                          dataList.forEach((element) => element.isSelected = false);
                                          selectedIds.clear();
                                          selectedData.clear();

                                          dataList[index].isSelected = true;
                                          selectedIds
                                              .add(dataList[index].payheadmaster!.payheadMasterId);
                                          selectedData
                                              .add('${dataList[index].payheadmaster!.payheadName}');

                                          Navigator.pop(
                                            context,
                                            multiplePayHead(selectedIds, selectedData),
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
                                                selectedIds.add(
                                                    dataList[index].payheadmaster!.payheadMasterId);
                                                selectedData.add(
                                                    '${dataList[index].payheadmaster!.payheadName}');
                                              } else {
                                                dataList[index].isSelected = false;
                                                selectedIds.remove(
                                                    dataList[index].payheadmaster!.payheadMasterId);
                                                selectedData.remove(
                                                    dataList[index].payheadmaster!.payheadName);
                                              }
                                              setState(() {});
                                            },
                                          ),
                                        Expanded(
                                          child: ListTile(
                                            title: Text(
                                              "${dataList[index].payheadmaster!.payheadName} ",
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
    List<Data> dummySearchList = [];
    dummySearchList.addAll(duplicateList);

    if (query.length > 0) {
      List<Data> dummyListData = [];
      dummySearchList.forEach((item) {
        String name = "${item.payheadmaster!.payheadName}".toLowerCase();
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
