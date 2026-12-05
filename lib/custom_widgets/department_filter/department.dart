import 'package:flutter/material.dart';
import 'package:hrms/base/app_colors.dart';
import 'package:hrms/base/common_methods.dart';
import 'package:hrms/network/network.dart';
import 'package:hrms/responsive_ui/responsive_ui.dart';
import 'package:hrms/custom_widgets/misc/empty_widget.dart';
import 'package:hrms/models/menu/PreBoarding/department_model.dart';
import 'package:hrms/main.dart';

class departments {
  final List<int?> selectedIds;
  final List<String> selectedDepartment;

  departments(this.selectedIds, this.selectedDepartment);
}

class DepartmentSelectScreen extends StatefulWidget {
  final String? cmpid;
  final bool isMultiple;

  const DepartmentSelectScreen({super.key, this.cmpid, this.isMultiple = true});

  @override
  State<DepartmentSelectScreen> createState() => _DepartmentSelectScreenState();
}

class _DepartmentSelectScreenState extends State<DepartmentSelectScreen> {
  //department
  List<DepartmentList> departmentList = [];
  int? departmentId;
  bool _loading = false;
  List<DepartmentList> duplicateList = [];
  List<int?> selectedIds = [];
  List<String> selectedDepartment = [];
  bool isMultiSelect = true;
  bool isFromExpense = false;

  @override
  void initState() {
    super.initState();
    isMultiSelect = widget.isMultiple;
    _departmentLoad();
  }

  _departmentLoad() async {
    setState(() {
      _loading = true;
    });
    var result = await checkConnectivity();

    if (result) {
      final args = ModalRoute.of(context)!.settings.arguments;
      if (args != null) {
        if (args.toString() == "FromExpense") {
          isFromExpense = true;
        } else {
          isMultiSelect = true;
          departments data = args as departments;
          selectedIds = data.selectedIds;
          selectedDepartment = data.selectedDepartment;
        }
      }
      String url = "${AppColors.baseURL}$departmentDropdownUrl${widget.cmpid}";

      await Network().departmentList(url).then((resp) {
        if (resp.status == 200) {
          print(args.runtimeType);
          departmentList.clear();
          duplicateList.clear();
          resp.data?.forEach((element) {
            departmentList.add(element);
            duplicateList.add(element);
          });

          for (int i = 0; i < departmentList.length; i++) {
            selectedIds.forEach((element) {
              if (departmentList[i].departmentId == element) {
                departmentList[i].isSelected = true;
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
      connectionToast();
    }
  }

  @override
  Widget build(BuildContext context) {
    double height = MediaQuery.of(context).size.height;
    return Scaffold(
      appBar: AppBar(
        title: Text(
          "Select Department",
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
                  departments(selectedIds, selectedDepartment),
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
          departmentList.isNotEmpty && isMultiSelect
              ? Padding(
                  padding: const EdgeInsets.only(left: 15, top: 5),
                  child: Row(
                    children: [
                      Checkbox(
                        value: selectedIds.length == departmentList.length,
                        onChanged: (value) {
                          setState(() {
                            if (value!) {
                              selectedIds.clear();
                              selectedDepartment.clear();
                              departmentList.forEach((branch) {
                                branch.isSelected = true;
                                selectedIds.add(branch.departmentId);
                                selectedDepartment.add(branch.departmentName.toString());
                              });
                            } else {
                              departmentList.forEach((user) {
                                user.isSelected = false;
                              });
                              selectedIds.clear();
                              selectedDepartment.clear();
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
          departmentList.isNotEmpty
              ? const Divider(
                  thickness: 1.5,
                )
              : Container(),
          Expanded(
            child: _loading
                ? const Center(child: CircularProgressIndicator())
                : departmentList.isEmpty
                    ? const EmptyWidget(msg: "Data not found!!")
                    : ListView.separated(
                        shrinkWrap: true,
                        itemCount: departmentList.length,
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
                                if (!isMultiSelect) {
                                  Navigator.pop(
                                    context,
                                    departments([departmentList[index].departmentId],
                                        [departmentList[index].departmentName.toString()]),
                                  );
                                }
                              },
                              child: Row(
                                children: [
                                  if (isMultiSelect)
                                    Checkbox(
                                      value: departmentList[index].isSelected,
                                      onChanged: (value) {
                                        if (value == true) {
                                          departmentList[index].isSelected = true;
                                          selectedIds.add(departmentList[index].departmentId);
                                          selectedDepartment.add('${departmentList[index].departmentName}');
                                        } else {
                                          departmentList[index].isSelected = false;
                                          selectedIds.remove(departmentList[index].departmentId);
                                          selectedDepartment.remove(departmentList[index].departmentName);
                                        }
                                        setState(() {});
                                      },
                                    ),
                                  if (!isMultiSelect) const SizedBox(width: 15),
                                  Expanded(
                                    child: ListTile(
                                      title: Text(
                                        "${departmentList[index].departmentName} ",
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
    List<DepartmentList> dummySearchList = [];
    dummySearchList.addAll(duplicateList);

    if (query.length > 0) {
      List<DepartmentList> dummyListData = <DepartmentList>[];
      dummySearchList.forEach((item) {
        String name = "${item.departmentName}".toLowerCase();
        if (name.contains(query.toLowerCase())) {
          dummyListData.add(item);
        }
      });
      setState(() {
        departmentList.clear();
        departmentList.addAll(dummyListData);
      });
      return;
    } else {
      departmentList.clear();
      departmentList.addAll(duplicateList);
      setState(() {});
    }
  }
}
