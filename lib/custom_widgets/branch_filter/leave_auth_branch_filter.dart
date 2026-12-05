import 'package:flutter/material.dart';
import 'package:hrms/base/common_methods.dart';
import 'package:hrms/base/app_colors.dart';
import 'package:hrms/models/misc/auth_branch_list_model.dart';
import 'package:hrms/network/network.dart';
import 'package:hrms/responsive_ui/responsive_ui.dart';
import 'package:hrms/custom_widgets/misc/empty_widget.dart';
import 'package:hrms/main.dart';

class BranchData {
  final List<int?> selectedIds;
  final List<String> selectedBranch;

  BranchData(this.selectedIds, this.selectedBranch);
}

class LeaveAuthBranches extends StatefulWidget {
  final String companyId;
  final bool isMultiple;

  const LeaveAuthBranches({
    super.key,
    required this.companyId,
    this.isMultiple = true,
  });

  @override
  State<LeaveAuthBranches> createState() => _LeaveAuthBranchesState();
}

class _LeaveAuthBranchesState extends State<LeaveAuthBranches> {
  bool _loading = false;
  List<Data> duplicateList = [];
  List<int?> selectedIds = [];
  List<String> selectedBranches = [];
  List<Data> branches = [];

  @override
  void initState() {
    super.initState();
    _branchLoad();
  }

  Future<void> _branchLoad() async {
    setState(() {
      _loading = true;
    });
    var result = await checkConnectivity();

    if (result) {
      String url = "${AppColors.baseURL}branchmaster/v1/getactivebranchbycompanyWise/${widget.companyId}";

      await Network.getRequest<AuthBranchListModel>(
        url: url,
        fromJson: (json) => AuthBranchListModel.fromJson(json),
      ).then((resp) {
        if (resp.status == 200) {
          branches.clear();
          duplicateList.clear();
          resp.data?.forEach((element) {
            branches.add(element);
            duplicateList.add(element);
          });

          setState(() {
            _loading = false;
          });
        } else {
          setState(() {
            _loading = false;
          });
          if (mounted) customToast(AppColors.baseError);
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
            visible: selectedIds.isNotEmpty && widget.isMultiple,
            child: setActionIconStyle(
              context,
              icon: Icons.check,
              onTap: () {
                Navigator.pop(
                  context,
                  BranchData(selectedIds, selectedBranches),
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
          Visibility(
            visible: branches.isNotEmpty && widget.isMultiple,
            child: Column(
              children: [
                Padding(
                  padding: const EdgeInsets.symmetric(vertical: 5.0, horizontal: 15.0),
                  child: Row(
                    children: [
                      Checkbox(
                        value: selectedIds.length == branches.length,
                        onChanged: (value) {
                          selectedIds.clear();
                          selectedBranches.clear();
                          if (value == true) {
                            branches.forEach((branch) {
                              branch.isSelected = true;
                              selectedIds.add(branch.branchMasterID);
                              selectedBranches.add(branch.branchName.toString());
                            });
                          } else {
                            branches.forEach((branch) {
                              branch.isSelected = false;
                            });
                          }
                          setState(() {});
                        },
                      ),
                      Expanded(
                        child: ListTile(
                          title: Text(
                            "Select All",
                            style: setTitleStyle(context),
                          ),
                        ),
                      )
                    ],
                  ),
                ),
                const Padding(
                  padding: EdgeInsets.symmetric(horizontal: 20.0),
                  child: Divider(
                    thickness: 2,
                  ),
                ),
              ],
            ),
          ),
          Expanded(
            child: _loading
                ? const Center(child: CircularProgressIndicator())
                : branches.isEmpty
                    ? const EmptyWidget(msg: "Data not found!!")
                    : ListView.separated(
                        shrinkWrap: true,
                        itemCount: branches.length,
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
                                if (widget.isMultiple == true) {
                                  branches[index].isSelected = !branches[index].isSelected;
                                  if (branches[index].isSelected) {
                                    selectedIds.add(branches[index].branchMasterID);
                                    selectedBranches.add('${branches[index].branchName}');
                                  } else {
                                    selectedIds.remove(branches[index].branchMasterID);
                                    selectedBranches.remove(branches[index].branchName);
                                  }
                                } else {
                                  // Single selection logic
                                  // Clear previous selections
                                  for (var branch in branches) {
                                    branch.isSelected = false;
                                  }
                                  // Select the current one
                                  branches[index].isSelected = true;
                                  selectedIds = [branches[index].branchMasterID];
                                  selectedBranches = [branches[index].branchName!];
                                  Navigator.pop(
                                    context,
                                    BranchData(selectedIds, selectedBranches),
                                  );
                                }
                                setState(() {});
                              },
                              child: Row(
                                children: [
                                  if (widget.isMultiple == true) ...[
                                    Checkbox(
                                      value: branches[index].isSelected,
                                      onChanged: (value) {
                                        branches[index].isSelected = value ?? false;
                                        if (branches[index].isSelected) {
                                          selectedIds.add(branches[index].branchMasterID);
                                          selectedBranches.add('${branches[index].branchName}');
                                        } else {
                                          selectedIds.remove(branches[index].branchMasterID);
                                          selectedBranches.remove(branches[index].branchName);
                                        }
                                        setState(() {});
                                      },
                                    ),
                                  ],
                                  Expanded(
                                    child: ListTile(
                                      title: Text(
                                        "${branches[index].branchName} ",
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

    if (query.isNotEmpty) {
      List<Data> dummyListData = <Data>[];
      for (var item in dummySearchList) {
        String name = "${item.branchName}".toLowerCase();
        if (name.contains(query.toLowerCase())) {
          dummyListData.add(item);
        }
      }
      setState(() {
        branches.clear();
        branches.addAll(dummyListData);
      });
      return;
    } else {
      branches.clear();
      branches.addAll(duplicateList);
      setState(() {});
    }
  }
}
