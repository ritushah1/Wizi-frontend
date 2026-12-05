import 'package:flutter/material.dart';
import 'package:flutter/scheduler.dart';
import 'package:hrms/base/common_methods.dart';
import 'package:hrms/base/session_expire_alert.dart';
import 'package:hrms/custom_widgets/misc/empty_widget.dart';
import 'package:hrms/main.dart';
import 'package:hrms/models/TicketModels/filter_ticket_model.dart';
import 'package:hrms/responsive_ui/responsive_ui.dart';
import '../../base/app_colors.dart';
import '../../base/constants.dart';
import '../../network/network.dart';

class FilterData {
  final int selectedIds;
  final String ticketName;

  FilterData(this.selectedIds, this.ticketName);
}

class FilterTicketCategoryScreen extends StatefulWidget {
  final String? cmpid;
  const FilterTicketCategoryScreen({super.key, this.cmpid});

  @override
  State<FilterTicketCategoryScreen> createState() => _FilterTicketCategoryScreenState();
}

class _FilterTicketCategoryScreenState extends State<FilterTicketCategoryScreen> {
  bool _loading = false;
  final List<Data> ticketList = [];
  List<Data> duplicateList = [];
  List<String> selectedUsers = [];

  @override
  void initState() {
    super.initState();
    SchedulerBinding.instance.addPostFrameCallback((_) async {
      await loadTicketCategory();
    });
  }

  loadTicketCategory() async {
    var result = await checkConnectivity();
    if (result) {
      setState(() {
        _loading = true;
      });

      String url = AppColors.baseURL + getTicketCategoryUrl + widget.cmpid!.toString();

      await Network()
          .filterTicket(
        url,
      )
          .then((resp) {
        ticketList.clear();

        resp.data?.forEach((element) {
          ticketList.add(element);
        });

        setState(() {
          _loading = false;
        });
        if (resp.status == sessionTimeout) {
          setState(() {
            _loading = false;
          });
          SessionExpireAlert().show(context);
        }
        //  else {
        //   setState(() {
        //     _loading = false;
        //   });
        //   customToast(resp.message.toString());
        // }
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
          "Select Ticket Category",
          style: setAppBarStyle(context),
        ),
        centerTitle: true,
        leadingWidth: MediaQuery.of(context).size.width * 0.10,
        toolbarHeight: responsiveUi().adjustHeight(height) * 0.05,
        iconTheme: setIconThemeStyle(context),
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
                    : ticketList.isEmpty && !_loading
                        ? const EmptyWidget(msg: 'No data available!')
                        : ListView.separated(
                            shrinkWrap: true,
                            itemCount: ticketList.length,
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
                                child: ListTile(
                                  onTap: () {
                                    Navigator.pop(
                                      context,
                                      FilterData(int.parse(ticketList[index].id!),
                                          ticketList[index].name!),
                                    );
                                  },
                                  title: Text(
                                    "${ticketList[index].name} ",
                                    style: setTitleStyle(context),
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
    List<Data> dummySearchList = [];
    dummySearchList.addAll(duplicateList);

    if (query.length > 0) {
      List<Data> dummyListData = <Data>[];
      dummySearchList.forEach((item) {
        String name = "${item.name}".toLowerCase();
        if (name.contains(query.toLowerCase())) {
          dummyListData.add(item);
        }
      });
      setState(() {
        ticketList.clear();
        ticketList.addAll(dummyListData);
      });
      return;
    } else {
      ticketList.clear();
      ticketList.addAll(duplicateList);
      setState(() {});
    }
  }
}
