import 'package:flutter/material.dart';
import 'package:flutter/scheduler.dart';
import 'package:hrms/base/app_colors.dart';
import 'package:hrms/base/session_expire_alert.dart';
import 'package:hrms/custom_widgets/misc/empty_widget.dart';
import 'package:hrms/models/menu/payroll/contractor/contractor_list_model.dart';
import 'package:hrms/network/network.dart';
import 'package:hrms/responsive_ui/responsive_ui.dart';
import 'package:shared_preferences/shared_preferences.dart';

class FilterContractorData {
  final List<int> selectedIds;
  final List<String> selectedContractors;

  FilterContractorData(this.selectedIds, this.selectedContractors);
}

class CommonContractorFilter extends StatefulWidget {
  final String? companyId;

  const CommonContractorFilter({
    super.key,
    this.companyId,
  });

  @override
  State<CommonContractorFilter> createState() => _CommonContractorFilterState();
}

class _CommonContractorFilterState extends State<CommonContractorFilter> {
  bool _loading = false;
  final List<Data> contractorList = [];
  List<Data> duplicateList = [];
  List<int> selectedIds = [];
  List<String> selectedContractors = [];

  @override
  void initState() {
    super.initState();
    SchedulerBinding.instance.addPostFrameCallback((_) async {
      await _loadContractor();
    });
  }

  Future<void> _loadContractor() async {
    setState(() {
      _loading = true;
    });

    String cmpId;
    if (widget.companyId != null && widget.companyId!.isNotEmpty) {
      cmpId = widget.companyId!;
    } else {
      SharedPreferences prefs = await SharedPreferences.getInstance();
      cmpId = prefs.getInt("companyId").toString();
    }

    String url = "${AppColors.baseURL}$contractorDropdownUrl?&companyMasterID=$cmpId";

    await Network.getRequest<ContractorModel>(
      url: url,
      fromJson: (json) => ContractorModel.fromJson(json),
    ).then((resp) {
      if (resp.status == 200) {
        contractorList.clear();
        duplicateList.clear();

        resp.data?.forEach((element) {
          contractorList.add(element);
          duplicateList.add(element);
        });

        if (mounted) {
          setState(() {
            _loading = false;
          });
        }
      } else if (resp.status == sessionTimeout) {
        if (mounted) {
          setState(() {
            _loading = false;
          });
          SessionExpireAlert().show(context);
        }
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
    });
  }

  @override
  Widget build(BuildContext context) {
    double height = MediaQuery.of(context).size.height;
    return Scaffold(
      appBar: AppBar(
        title: Text(
          "Select Contractor",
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
                  FilterContractorData(selectedIds, selectedContractors),
                );
              },
            ),
          ),
        ],
      ),
      body: Stack(
        children: [
          Column(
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
                      borderRadius: BorderRadius.all(Radius.circular(15.0)),
                    ),
                  ),
                ),
              ),
              Expanded(
                child: _loading
                    ? SizedBox(
                        height: MediaQuery.of(context).size.height * 0.9,
                        child: const Center(child: CircularProgressIndicator()),
                      )
                    : contractorList.isNotEmpty
                        ? Column(
                            children: [
                              Container(
                                padding: const EdgeInsets.symmetric(vertical: 5.0, horizontal: 15.0),
                                child: Row(
                                  children: [
                                    Checkbox(
                                      value: selectedIds.length == contractorList.length,
                                      onChanged: (value) {
                                        selectedIds.clear();
                                        selectedContractors.clear();
                                        if (value == true) {
                                          for (var element in contractorList) {
                                            element.isSelected = true;
                                            if (element.contractorId != null) {
                                              selectedIds.add(element.contractorId!);
                                              selectedContractors.add(element.contractorName ?? '');
                                            }
                                          }
                                        } else {
                                          for (var element in contractorList) {
                                            element.isSelected = false;
                                          }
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
                              Expanded(
                                child: ListView.separated(
                                  shrinkWrap: true,
                                  itemCount: contractorList.length,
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
                                          contractorList[index].isSelected = !contractorList[index].isSelected;
                                          if (contractorList[index].isSelected) {
                                            if (contractorList[index].contractorId != null) {
                                              selectedIds.add(contractorList[index].contractorId!);
                                              selectedContractors.add(contractorList[index].contractorName ?? '');
                                            }
                                          } else {
                                            selectedIds.remove(contractorList[index].contractorId);
                                            selectedContractors.remove(contractorList[index].contractorName);
                                          }
                                          setState(() {});
                                        },
                                        child: Row(
                                          children: [
                                            Checkbox(
                                              value: contractorList[index].isSelected,
                                              onChanged: (value) {
                                                contractorList[index].isSelected = value ?? false;
                                                if (contractorList[index].isSelected) {
                                                  if (contractorList[index].contractorId != null) {
                                                    selectedIds.add(contractorList[index].contractorId!);
                                                    selectedContractors.add(contractorList[index].contractorName ?? '');
                                                  }
                                                } else {
                                                  selectedIds.remove(contractorList[index].contractorId);
                                                  selectedContractors.remove(contractorList[index].contractorName);
                                                }
                                                setState(() {});
                                              },
                                            ),
                                            Expanded(
                                              child: ListTile(
                                                title: Text(
                                                  "${contractorList[index].contractorName} ",
                                                  style: setTitleStyle(context),
                                                ),
                                                subtitle: contractorList[index].contractorCode != null
                                                    ? Text(
                                                        "Code: ${contractorList[index].contractorCode}",
                                                        style: setSubTitleStyle(context),
                                                      )
                                                    : null,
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
                          )
                        : Visibility(
                            visible: !_loading,
                            child: const EmptyWidget(msg: "No contractor available"),
                          ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  void filterSearchResults(String query) {
    List<Data> dummySearchList = [];
    dummySearchList.addAll(duplicateList);

    if (query.isNotEmpty) {
      List<Data> dummyListData = <Data>[];
      for (var item in dummySearchList) {
        String name = "${item.contractorName}".toLowerCase();
        String code = "${item.contractorCode}".toLowerCase();
        if (name.contains(query.toLowerCase()) || code.contains(query.toLowerCase())) {
          dummyListData.add(item);
        }
      }
      setState(() {
        contractorList.clear();
        contractorList.addAll(dummyListData);
      });
      return;
    } else {
      contractorList.clear();
      contractorList.addAll(duplicateList);
      setState(() {});
    }
  }
}
