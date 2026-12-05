import 'package:flutter/material.dart';
import 'package:flutter/scheduler.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../../../base/app_colors.dart';
import '../../../network/network.dart';
import 'package:hrms/models/product_list_model.dart' as te;
import '../../base/constants.dart';
import '../../base/session_expire_alert.dart';
import '../../main.dart';
import '../../responsive_ui/responsive_ui.dart';

class ProductListData {
  final List<int?> selectedIds;
  final List<String> selectedUsers;

  ProductListData(this.selectedIds, this.selectedUsers);
}

class ProductListScreen extends StatefulWidget {
  const ProductListScreen({super.key});

  @override
  State<ProductListScreen> createState() => _ProductListScreenState();
}

class _ProductListScreenState extends State<ProductListScreen> {
  bool _loading = false;
  List<int?> selectedIds = [];
  List<String> selectedUsers = [];
  List<te.Data> productList = [];
  List<te.Data> duplicateList = [];
  bool isMultiSelect = false;
  bool isFromExpense = false;

  @override
  void initState() {
    super.initState();
    SchedulerBinding.instance.addPostFrameCallback((_) async {
      var result = await checkConnectivity();
      if (result) {
      await _ProductList();
      } else {
        setState(() {
          _loading = false;
        });
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(
              AppColors.connectError,
              textAlign: TextAlign.center,
              style: const TextStyle(
                color: Colors.white,
              ),
            ),
            duration: const Duration(seconds: 1),
          ),
        );      }
    });
  }

  _ProductList() async {
      setState(() {
        _loading = true;
      });

      final args = ModalRoute.of(context)!.settings.arguments;
      if (args != null) {
        if (args.toString() == "FromExpense") {
          isFromExpense = true;
        } else {
          isMultiSelect = true;
          ProductListData data = args as ProductListData;
          selectedIds = data.selectedIds;
          selectedUsers = data.selectedUsers;
        }
      }

      SharedPreferences prefs = await SharedPreferences.getInstance();
      int? companyId = prefs.getInt("companyId");

      String url = AppColors.baseURL + "product/v1/getallbyparent/$companyId";

      await Network.getRequest<te.ProductListModel>(
        url: url,
        fromJson: (json) => te.ProductListModel.fromJson(json),
      ).then((resp) {
        if (resp.status == 200) {
          productList.clear();
          duplicateList.clear();
          resp.data?.forEach((element) {
            productList.add(element);
            duplicateList.add(element);
          });
          for (int i = 0; i < productList.length; i++) {
            selectedIds.forEach((element) {
              if (productList[i].productID == element) {
                productList[i].isSelected = true;
                duplicateList[i].isSelected = true;
              }
            });
          }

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
        setState(() {
          _loading = false;
        });
      customToast(e.toString());
      });
  }

  @override
  Widget build(BuildContext context) {
    double height = MediaQuery.of(context).size.height;
    return Scaffold(
      appBar: AppBar(
        title: Text(
          "Select Product",
          style: setAppBarStyle(context),
        ),
        centerTitle: true,
        leadingWidth: MediaQuery.of(context).size.width * 0.10,
        toolbarHeight: responsiveUi().adjustHeight(height) * 0.05,
        iconTheme: setIconThemeStyle(context),
        actions: [
          setActionIconStyle(
            context,
            icon: Icons.check,
            onTap: () {
              Navigator.pop(
                context,
                ProductListData(selectedIds, selectedUsers),
              );
            },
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
                          borderRadius: BorderRadius.all(Radius.circular(15.0)))),
                ),
              ),
              Expanded(
                child: _loading
                    ? SizedBox(
                        height: MediaQuery.of(context).size.height * 0.9,
                        child: const Center(child: const CircularProgressIndicator()),
                      )
                    : ListView.separated(
                        shrinkWrap: true,
                        itemCount: productList.length,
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
                                productList[index].isSelected;
                              },
                              child: Row(
                                children: [
                                  Checkbox(
                                    value: productList[index].isSelected,
                                    onChanged: (value) {
                                      if (value == true) {
                                        productList[index].isSelected = true;
                                        selectedIds.add(productList[index].productID);
                                        selectedUsers.add('${productList[index].productName}');
                                      } else {
                                        productList[index].isSelected = false;
                                        selectedIds.remove(productList[index].productID);
                                        selectedUsers.remove(productList[index].productName);
                                      }
                                      setState(() {});
                                    },
                                  ),
                                  Expanded(
                                    child: ListTile(
                                      title: Text(
                                        "${productList[index].productName} ( ${productList[index].companyMaster?.companyName == null ? '' : productList[index].companyMaster!.companyName} )",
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
        ],
      ),
    );
  }

  //
  void filterSearchResults(String query) {
    List<te.Data> dummySearchList = [];
    dummySearchList.addAll(duplicateList);

    if (query.length > 0) {
      List<te.Data> dummyListData = <te.Data>[];
      dummySearchList.forEach((item) {
        String name = "${item.productName}".toLowerCase();
        if (name.contains(query.toLowerCase())) {
          dummyListData.add(item);
        }
      });
      setState(() {
        productList.clear();
        productList.addAll(dummyListData);
      });
      return;
    } else {
      productList.clear();
      productList.addAll(duplicateList);
      setState(() {});
    }
  }
}
