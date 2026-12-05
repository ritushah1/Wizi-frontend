import 'package:flutter/material.dart';
import 'package:hrms/base/app_colors.dart';
import 'package:hrms/base/common_methods.dart';
import 'package:hrms/network/network.dart';
import 'package:hrms/provider/permission/permission_provider.dart';
import 'package:hrms/responsive_ui/responsive_ui.dart';
import 'package:hrms/screens/misc/user_inbox/user_inbox_screen.dart';
import 'package:hrms/models/userInbox/user_inbox_model.dart' as ue;
import 'package:provider/provider.dart';

class UserInboxWidget extends StatefulWidget {
  const UserInboxWidget({super.key});

  @override
  State<UserInboxWidget> createState() => _UserInboxWidgetState();
}

class _UserInboxWidgetState extends State<UserInboxWidget> {
  bool inboxLoader = true;

  List<ue.Data> userInboxData = [];
  List<String> permissionList = [];

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) async {
      final permissionProvider = Provider.of<PermissionProvider>(context, listen: false);
      final resp = await permissionProvider.objPermissions;
      permissionList = resp?.master ?? [];
      getUserInboxList();
    });
  }

  Future getUserInboxList() async {
    try {
      String url = "${AppColors.baseURL}userInbox/v1/getUserInboxData?page=1&limit=20";
      Network().getUserInboxApi(url).then((resp) async {
        if (resp.status == 200) {
          if (resp.data!.isEmpty) {
            setState(() {
              inboxLoader = false;
            });
            return;
          }
          userInboxData.clear();
          resp.data?.forEach((ue.Data data) async {
            userInboxData.add(data);
          });

          if (mounted) {
            setState(() {
              inboxLoader = false;
            });
          }
        }
      });
    } catch (e) {
      if (mounted) {
        setState(() {
          inboxLoader = false;
        });
        ScaffoldMessenger.of(context).showSnackBar(const SnackBar(
          content: Text(
            'Error occur while loading inbox data!',
            textAlign: TextAlign.center,
          ),
          duration: Duration(seconds: 2),
        ));
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    Size screenSize = MediaQuery.of(context).size;
    return Container(
      clipBehavior: Clip.antiAlias,
      width: screenSize.width / 1.5,
      height: userInboxData.isEmpty || userInboxData.length == 1 ? 170 : screenSize.height / 2,
      decoration: BoxDecoration(
        boxShadow: [
          BoxShadow(
            color: Colors.grey.withOpacity(0.5),
            spreadRadius: 1,
            blurRadius: 5,
            offset: const Offset(0, 3),
          ),
        ],
        color: Colors.white,
        borderRadius: BorderRadius.circular(30),
      ),
      child: Stack(
        alignment: Alignment.bottomRight,
        children: [
          Visibility(
            visible: !inboxLoader,
            child: Padding(
              padding: const EdgeInsets.all(4.0),
              child: ClipRRect(
                borderRadius: BorderRadius.circular(30),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  crossAxisAlignment: CrossAxisAlignment.end,
                  children: [
                    Expanded(
                      child: ListView.builder(
                        shrinkWrap: true,
                        physics: userInboxData.isEmpty ? const NeverScrollableScrollPhysics() : null,
                        itemCount: userInboxData.length,
                        itemBuilder: (context, index) {
                          final data = userInboxData[index];
                          return Column(
                            children: [
                              Padding(
                                padding: const EdgeInsets.all(2.0),
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Row(
                                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                      children: [
                                        Container(
                                          decoration: BoxDecoration(
                                              border: Border.all(
                                                color: Colors.grey.shade500,
                                              ),
                                              borderRadius: BorderRadius.circular(30)),
                                          child: Padding(
                                            padding: const EdgeInsets.symmetric(horizontal: 4.0, vertical: 2),
                                            child: Row(
                                              mainAxisAlignment: MainAxisAlignment.center,
                                              crossAxisAlignment: CrossAxisAlignment.center,
                                              mainAxisSize: MainAxisSize.min,
                                              children: inboxHeader(data.activityTable!, context, homeScreenFont: true),
                                            ),
                                          ),
                                        ),
                                        const SizedBox(
                                          width: 5,
                                        ),
                                        Expanded(
                                          child: Row(
                                            mainAxisSize: MainAxisSize.max,
                                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                            children: [
                                              Flexible(
                                                child: Text(formatIndianDate(data.createdAt!),
                                                    style: setGreySub2TitleStyle(context)),
                                              ),
                                              Flexible(
                                                child: Text(formatIndianTime(data.createdAt!),
                                                    style: setGreySub2TitleStyle(context)),
                                              ),
                                            ],
                                          ),
                                        ),
                                      ],
                                    ),
                                    const SizedBox(
                                      height: 5,
                                    ),
                                    Padding(
                                      padding: const EdgeInsets.symmetric(horizontal: 2.0),
                                      child: Text(data.message!, style: setTitleStyle(context)),
                                    ),
                                    getActivityRow(
                                        data.activityTable!, data.activityTablePK!, data.assignedBy, true, context, () {
                                      Network.currentPermission = "";
                                      setState(() {
                                        inboxLoader = true;
                                      });
                                      getUserInboxList();
                                    }, permissionList),
                                  ],
                                ),
                              ),
                              const Divider(
                                thickness: 1,
                                color: AppColors.primaryColor,
                              )
                            ],
                          );
                        },
                      ),
                    ),
                    Column(
                      mainAxisSize: MainAxisSize.min,
                      mainAxisAlignment: MainAxisAlignment.end,
                      crossAxisAlignment: CrossAxisAlignment.end,
                      children: [
                        Row(
                          children: [
                            Expanded(
                              child: GestureDetector(
                                onTap: () async {
                                  Navigator.push(
                                      context,
                                      MaterialPageRoute(
                                        builder: (context) => const UserInboxScreen(),
                                      )).then(
                                    (value) {
                                      setState(() {
                                        inboxLoader = true;
                                      });
                                      getUserInboxList();
                                    },
                                  );
                                },
                                child: Container(
                                  height: MediaQuery.of(context).size.width * 0.11,
                                  decoration: const BoxDecoration(color: AppColors.primaryBtnColor),
                                  child: Center(
                                    child: Text(
                                      "View More",
                                      style: setTitleStyle(context).copyWith(color: Colors.white),
                                    ),
                                  ),
                                ),
                              ),
                            ),
                          ],
                        )
                      ],
                    )
                  ],
                ),
              ),
            ),
          ),
          userInboxData.isEmpty && !inboxLoader
              ? Positioned.fill(
                  child: Align(
                    alignment: Alignment.center,
                    child: Padding(
                      padding: const EdgeInsets.all(8.0),
                      child: Text("Inbox Empty", style: setGreySubTitleStyle(context)),
                    ),
                  ),
                )
              : Container(),
          Visibility(
              visible: inboxLoader,
              child: const Positioned.fill(
                child: Align(
                  alignment: Alignment.center,
                  child: Center(
                    child: CircularProgressIndicator(),
                  ),
                ),
              ))
        ],
      ),
    );
  }
}
