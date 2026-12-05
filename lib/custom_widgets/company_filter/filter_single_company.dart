import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:hrms/base/app_colors.dart';
import 'package:hrms/base/common_methods.dart';
import 'package:hrms/base/common_ui_methods.dart';
import 'package:hrms/base/session_expire_alert.dart';
import 'package:hrms/custom_widgets/misc/empty_widget.dart';
import 'package:hrms/main.dart';
import 'package:hrms/network/network.dart';
import 'package:hrms/responsive_ui/responsive_ui.dart';
import '../../../../models/gatepass_company_model.dart';

class FilterSingleCompanyData {
  final int selectedIds;
  final String selectedUsers;

  FilterSingleCompanyData(this.selectedIds, this.selectedUsers);
}

class FilterSingleCompany extends StatefulWidget {
  const FilterSingleCompany({super.key});

  @override
  State<FilterSingleCompany> createState() => _FilterSingleCompanyState();
}

class _FilterSingleCompanyState extends State<FilterSingleCompany> {
  bool _loading = false;
  List<CompanyData> duplicateList = [];
  @override
  void initState() {
    super.initState();
    _loadCompanyData();
  }

  final List<CompanyData> companyList = [];

  _loadCompanyData() async {
    setState(() {
      _loading = true;
    });
    var result = await checkConnectivity();
    if (result) {
      setState(() {
        _loading = true;
      });

      SharedPreferences prefs = await SharedPreferences.getInstance();
      int? companyId = prefs.getInt("companyId");
      String url = "${AppColors.baseURL}$companyDropdownUrl";

      Map req = {
        "companyMasterID": companyId,
      };

      await Network().getCompanyList(url, jsonEncode(req)).then((resp) {
        if (resp.status == 200) {
          companyList.clear();
          duplicateList.clear();
          resp.data?.forEach((element) {
            companyList.add(element);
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
          customToast(resp.message.toString());
        }
      }).catchError((e) {
        debugPrint(e.toString());
        setState(() {
          _loading = false;
        });
        customToast(e.toString());
      });
    } else {
      connectionToast(context);
    }
  }

  @override
  Widget build(BuildContext context) {
    double height = MediaQuery.of(context).size.height;
    return Scaffold(
      appBar: AppBar(
        title: Text(
          "Select Company",
          style: setAppBarStyle(context),
        ),
        centerTitle: true,
        leadingWidth: MediaQuery.of(context).size.width * 0.10,
        toolbarHeight: responsiveUi().adjustHeight(height) * 0.05,
        iconTheme: setIconThemeStyle(context),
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
                Expanded(
                  child: _loading
                      ? const Center(child: CircularProgressIndicator())
                      : companyList.isEmpty
                          ? const EmptyWidget(msg: "Data not found!!")
                          : SingleChildScrollView(
                              child: Column(
                                children: [
                                  ListView.separated(
                                    physics: const NeverScrollableScrollPhysics(),
                                    shrinkWrap: true,
                                    itemCount: companyList.length,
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
                                            Navigator.pop(
                                              context,
                                              FilterSingleCompanyData(
                                                  companyList[index].companyMasterID!,
                                                  companyList[index].companyName ?? ''),
                                            );
                                          },
                                          child: ListTile(
                                            title: Text(
                                              "${companyList[index].companyName} ",
                                              style: setTitleStyle(context),
                                            ),
                                          ),
                                        ),
                                      );
                                    },
                                  ),
                                ],
                              ),
                            ),
                ),
              ],
            ),
    );
  }

  //
  void filterSearchResults(String query) {
    List<CompanyData> dummySearchList = [];
    dummySearchList.addAll(duplicateList);

    if (query.length > 0) {
      List<CompanyData> dummyListData = <CompanyData>[];
      dummySearchList.forEach((item) {
        String name = "${item.companyName}".toLowerCase();
        if (name.contains(query.toLowerCase())) {
          dummyListData.add(item);
        }
      });
      setState(() {
        companyList.clear();
        companyList.addAll(dummyListData);
      });
      return;
    } else {
      companyList.clear();
      companyList.addAll(duplicateList);
      setState(() {});
    }
  }
}
