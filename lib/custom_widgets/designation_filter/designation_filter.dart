import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:hrms/base/app_colors.dart';
import 'package:hrms/base/common_methods.dart';
import 'package:hrms/network/network.dart';
import 'package:hrms/responsive_ui/responsive_ui.dart';
import 'package:hrms/custom_widgets/misc/empty_widget.dart';
import 'package:hrms/main.dart';
import '../../../../models/menu/check list/checklist/GetDesignationModel.dart'
    as de;

class multipleDesignations {
  final List<int?> selectedIds;
  final List<String> selectedDesignation;

  multipleDesignations(this.selectedIds, this.selectedDesignation);
}

class MultipleDesignationFilter extends StatefulWidget {
  final String? cmpid;
  final bool isMultiple;

  const MultipleDesignationFilter({super.key, this.cmpid, this.isMultiple = true});

  @override
  State<MultipleDesignationFilter> createState() =>
      _MultipleDesignationFilterState();
}

class _MultipleDesignationFilterState extends State<MultipleDesignationFilter> {
  List<de.Designation> designationList = [];
  bool _loading = false;
  List<de.Designation> duplicateList = [];
  List<int?> selectedIds = [];
  List<String> selectedDesignation = [];
  bool isMultiSelect = true;

  @override
  void initState() {
    super.initState();
    isMultiSelect = widget.isMultiple;
    _designationLoad();
  }

  _designationLoad() async {
    setState(() {
      _loading = true;
    });
    var result = await checkConnectivity();

    if (result) {
      String url =
          "${AppColors.baseURL}$designationDropdownUrl${widget.cmpid}";

      await Network().getdesignation(url).then((resp) {
        if (resp.status == 200) {
          designationList.clear();
          duplicateList.clear();
          resp.data?.forEach((element) {
            designationList.add(element);
            duplicateList.add(element);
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
      connectionToast();
    }
  }

  @override
  Widget build(BuildContext context) {
    double height = MediaQuery.of(context).size.height;
    return Scaffold(
      appBar: AppBar(
        title: Text(
          "Select Designation",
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
                  multipleDesignations(selectedIds, selectedDesignation),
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
          designationList.isNotEmpty && isMultiSelect
              ? Padding(
                  padding: const EdgeInsets.only(left: 15, top: 5),
                  child: Row(
                    children: [
                      Checkbox(
                        value: selectedIds.length == designationList.length,
                        onChanged: (value) {
                          setState(() {
                            if (value!) {
                              selectedIds.clear();
                              selectedDesignation.clear();
                              designationList.forEach((data) {
                                data.isSelected = true;
                                selectedIds.add(data.designationId);
                                selectedDesignation
                                    .add(data.designationName.toString());
                              });
                            } else {
                              designationList.forEach((user) {
                                user.isSelected = false;
                              });
                              selectedIds.clear();
                              selectedDesignation.clear();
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
          designationList.isNotEmpty
              ? const Divider(
                  thickness: 1.5,
                )
              : Container(),
          Expanded(
            child: _loading
                ? const Center(child: CircularProgressIndicator())
                : designationList.isEmpty
                    ? const EmptyWidget(msg: "Data not found!!")
                    : ListView.separated(
                        shrinkWrap: true,
                        itemCount: designationList.length,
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
                                    multipleDesignations([designationList[index].designationId], [designationList[index].designationName.toString()]),
                                  );
                                }
                              },
                              child: Row(
                                children: [
                                  if (isMultiSelect)
                                    Checkbox(
                                      value: designationList[index].isSelected,
                                      onChanged: (value) {
                                        if (value == true) {
                                          designationList[index].isSelected =
                                              true;
                                          selectedIds.add(designationList[index]
                                              .designationId);
                                          selectedDesignation.add(
                                              '${designationList[index].designationName}');
                                        } else {
                                          designationList[index].isSelected =
                                              false;
                                          selectedIds.remove(
                                              designationList[index]
                                                  .designationId);
                                          selectedDesignation.remove(
                                              designationList[index]
                                                  .designationName);
                                        }
                                        setState(() {});
                                      },
                                    ),
                                  if (!isMultiSelect)
                                    const SizedBox(width: 15),
                                  Expanded(
                                    child: ListTile(
                                      title: Text(
                                        "${designationList[index].designationName} ",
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
    List<de.Designation> dummySearchList = [];
    dummySearchList.addAll(duplicateList);

    if (query.length > 0) {
      List<de.Designation> dummyListData = [];
      dummySearchList.forEach((item) {
        String name = "${item.designationName}".toLowerCase();
        if (name.contains(query.toLowerCase())) {
          dummyListData.add(item);
        }
      });
      setState(() {
        designationList.clear();
        designationList.addAll(dummyListData);
      });
      return;
    } else {
      designationList.clear();
      designationList.addAll(duplicateList);
      setState(() {});
    }
  }
}
