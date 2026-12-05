import 'package:flutter/material.dart';
import 'package:hrms/base/common_methods.dart';

import 'package:hrms/models/company_branch_list_model.dart';
import 'package:hrms/base/app_colors.dart';
import 'package:hrms/network/network.dart';
import 'package:hrms/responsive_ui/responsive_ui.dart';
import 'package:hrms/custom_widgets/misc/empty_widget.dart';
import 'package:hrms/main.dart';

class Branchs {
  final List<int?> selectedIds;
  final List<String> selectedBranch;

  Branchs(this.selectedIds, this.selectedBranch);
}

class Branches extends StatefulWidget {
  final String? cmpid;
  final bool isMultiple;

  const Branches({super.key, this.cmpid, this.isMultiple = true});

  @override
  State<Branches> createState() => _BranchesState();
}

class _BranchesState extends State<Branches> {
  bool _loading = false;
  List<CompanyBranchListModel> duplicateList = [];
  List<int?> selectedIds = [];
  List<String> selectedBranchs = [];
  bool isMultiSelect = true;
  bool isFromExpense = false;
  List<CompanyBranchListModel> branchs = [];

  @override
  void initState() {
    super.initState();
    isMultiSelect = widget.isMultiple;
    _branchLoad();
  }

  _branchLoad() async {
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
          Branchs data = args as Branchs;
          selectedIds = data.selectedIds;
          selectedBranchs = data.selectedBranch;
        }
      }
      String url =
          "${AppColors.baseURL}$branchDropdownUrl${widget.cmpid}";

      await Network().BranchList(url).then((resp) {
        if (resp.isNotEmpty) {
          branchs.clear();
          duplicateList.clear();
          resp.forEach((element) {
            branchs.add(element);
            duplicateList.add(element);
          });

          for (int i = 0; i < branchs.length; i++) {
            selectedIds.forEach((element) {
              if (branchs[i].branchMasterID == element) {
                branchs[i].isSelected = true;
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
        if (mounted) customToast(AppColors.baseError);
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
          "Select Branch",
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
                  Branchs(selectedIds, selectedBranchs),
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
            padding:
                const EdgeInsets.symmetric(horizontal: 15.0, vertical: 10.0),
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
          branchs.isNotEmpty && isMultiSelect
              ? Padding(
                  padding: const EdgeInsets.only(left: 15, top: 5),
                  child: Row(
                    children: [
                      Checkbox(
                        value: selectedIds.length == branchs.length,
                        onChanged: (value) {
                          setState(() {
                            if (value!) {
                              selectedIds.clear();
                              selectedBranchs.clear();
                              branchs.forEach((branch) {
                                branch.isSelected = true;
                                selectedIds.add(branch.branchMasterID);
                                selectedBranchs
                                    .add(branch.branchName.toString());
                              });
                            } else {
                              branchs.forEach((user) {
                                user.isSelected = false;
                              });
                              selectedIds.clear();
                              selectedBranchs.clear();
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
          branchs.isNotEmpty
              ? const Divider(
                  thickness: 1.5,
                )
              : Container(),
          Expanded(
            child: _loading
                ? const Center(child: CircularProgressIndicator())
                : branchs.isEmpty
                    ? const EmptyWidget(msg: "Data not found!!")
                    : ListView.separated(
                        shrinkWrap: true,
                        itemCount: branchs.length,
                        padding: const EdgeInsets.only(bottom: 15.0),
                        separatorBuilder: (context, index) {
                          return const Divider(
                            color: Colors.grey,
                            height: 1.0,
                          );
                        },
                        itemBuilder: (BuildContext context, int index) {
                          return Padding(
                            padding: const EdgeInsets.symmetric(
                                vertical: 5.0, horizontal: 15.0),
                            child: GestureDetector(
                              onTap: () {
                                if (!isMultiSelect) {
                                  Navigator.pop(
                                    context,
                                    Branchs([branchs[index].branchMasterID], [branchs[index].branchName.toString()]),
                                  );
                                }
                              },
                              child: Row(
                                children: [
                                  if (isMultiSelect)
                                    Checkbox(
                                      value: branchs[index].isSelected,
                                      onChanged: (value) {
                                        if (value == true) {
                                          branchs[index].isSelected = true;
                                          selectedIds
                                              .add(branchs[index].branchMasterID);
                                          selectedBranchs.add(
                                              '${branchs[index].branchName}');
                                        } else {
                                          branchs[index].isSelected = false;
                                          selectedIds.remove(
                                              branchs[index].branchMasterID);
                                          selectedBranchs
                                              .remove(branchs[index].branchName);
                                        }
                                        setState(() {});
                                      },
                                    ),
                                  if (!isMultiSelect)
                                    const SizedBox(width: 15),
                                  Expanded(
                                    child: ListTile(
                                      title: Text(
                                        "${branchs[index].branchName} ",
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
    List<CompanyBranchListModel> dummySearchList = [];
    dummySearchList.addAll(duplicateList);

    if (query.length > 0) {
      List<CompanyBranchListModel> dummyListData = <CompanyBranchListModel>[];
      dummySearchList.forEach((item) {
        String name = "${item.branchName}".toLowerCase();
        if (name.contains(query.toLowerCase())) {
          dummyListData.add(item);
        }
      });
      setState(() {
        branchs.clear();
        branchs.addAll(dummyListData);
      });
      return;
    } else {
      branchs.clear();
      branchs.addAll(duplicateList);
      setState(() {});
    }
  }
}
