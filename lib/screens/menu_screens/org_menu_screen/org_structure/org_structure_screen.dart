import 'package:flutter/material.dart';
import 'package:flutter/scheduler.dart';
import 'package:flutter_simple_treeview/flutter_simple_treeview.dart';
import 'package:provider/provider.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:hrms/custom_widgets/misc/user_image_alt.dart';
import 'package:hrms/custom_widgets/user_filters/company_branch_user_single_filter.dart';
import 'package:hrms/custom_widgets/user_info/user_info_screen.dart';
import '../../../../base/app_colors.dart';
import '../../../../base/common_methods.dart';
import '../../../../base/constants.dart';
import '../../../../base/session_expire_alert.dart';
import '../../../../main.dart';
import '../../../../network/network.dart';
import '../../../../provider/permission/field_visibility_provider.dart';
import '../../../../responsive_ui/responsive_ui.dart';
import '../../../../models/menu/my_team/my_team_structure_model.dart' as te;

class OrgStructureScreen extends StatefulWidget {
  const OrgStructureScreen({
    super.key,
  });

  @override
  State<OrgStructureScreen> createState() => _OrgStructureScreenState();
}

class _OrgStructureScreenState extends State<OrgStructureScreen> {
  bool _loading = false;
  te.Data? structureData;
  List<TreeNode> treeRelation = [];
  var _selectedUserId;

  @override
  void initState() {
    super.initState();
    SchedulerBinding.instance.addPostFrameCallback((_) async {
      setState(() {
        _loading = true;
      });
      var result = await checkConnectivity();
      if (result) {
        await _getData();
      } else {
        setState(() {
          _loading = false;
        });
        connectionToast(context);
      }
    });
  }

  _getData() async {
    var result = await checkConnectivity();
    if (result) {
      SharedPreferences prefs = await SharedPreferences.getInstance();

      var userId;
      if (_selectedUserId == null) {
        userId = prefs.getString('userid') ?? '';
      } else {
        userId = _selectedUserId;
      }

      String url = AppColors.baseURL + "reportTo/v1/reportstostructure/$userId";

      await Network.getRequest<te.MyTeamStructureModel>(
        url: url,
        fromJson: (json) => te.MyTeamStructureModel.fromJson(json),
      ).then((resp) async {
        if (resp.status == 200) {
          structureData = resp.data!.isNotEmpty ? resp.data![0] : null;
          final profileFields = Provider.of<ProfileFieldsProvider>(context, listen: false);

          _buildTreeStructure(structureData, profileFields);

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
        print(e);
        if (mounted) {
          setState(() {
            _loading = false;
          });
          customToast(e.toString());
        }
      });
    } else {
      setState(() {
        _loading = false;
      });
      connectionToast(context);
    }
  }

  void _buildTreeStructure(te.Data? data, ProfileFieldsProvider profileFields) {
    if (data != null) {
      treeRelation.add(TreeNode(
        content: Padding(
          padding: EdgeInsets.only(
              left: MediaQuery.of(context).size.width * 0.02,
              right: MediaQuery.of(context).size.width * 0.02,
              bottom: MediaQuery.of(context).size.width * 0.02,
              top: MediaQuery.of(context).size.width * 0.1),
          child: InkWell(
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => UserInfoScreen(
                    userId: int.parse(data.userMasterID.toString()),
                  ),
                ),
              );
            },
            child: Card(
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(15),
              ),
              child: Stack(
                clipBehavior: Clip.none,
                alignment: Alignment.center,
                children: [
                  Positioned(
                    top: -25,
                    child: customCircleAvatar(data.name.toString(), data.photo, 25),
                  ),
                  Positioned(
                    child: Padding(
                      padding: EdgeInsets.symmetric(
                          horizontal: MediaQuery.of(context).size.width * 0.04),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          SizedBox(height: MediaQuery.of(context).size.width * 0.08),
                          Row(
                            children: [
                              Text("Name: ${data.name}"),
                              Padding(
                                padding: const EdgeInsets.symmetric(horizontal: 8.0),
                                child: Icon(
                                  Icons.info_outline,
                                  color: AppColors.infoIconColor,
                                  size: MediaQuery.of(context).size.width * 0.05,
                                ),
                              )
                            ],
                          ),
                          if (profileFields.shouldShow(ProfileFieldKeys.designation))
                            Text("Designation: ${data.title}"),
                          SizedBox(
                            height: MediaQuery.of(context).size.width * 0.03,
                          ),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
        children: _buildChildren(data.children, profileFields),
      ));
    }
  }

  List<TreeNode> _buildChildren(List<te.Children>? children, ProfileFieldsProvider profileFields) {
    if (children != null && children.isNotEmpty) {
      return children.map((child) {
        return TreeNode(
          content: Padding(
            padding: EdgeInsets.only(
                left: MediaQuery.of(context).size.width * 0.02,
                right: MediaQuery.of(context).size.width * 0.02,
                bottom: MediaQuery.of(context).size.width * 0.01,
                top: MediaQuery.of(context).size.width * 0.07),
            child: InkWell(
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => UserInfoScreen(
                      userId: child.userMasterID,
                    ),
                  ),
                );
              },
              child: Card(
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(15),
                  ),
                  child: Stack(
                    clipBehavior: Clip.none,
                    alignment: Alignment.center,
                    children: [
                      Positioned(
                        top: -25,
                        child: customCircleAvatar(child.name.toString(), child.photo, 25),
                      ),
                      Positioned(
                          child: Padding(
                        padding: EdgeInsets.symmetric(
                            horizontal: MediaQuery.of(context).size.width * 0.04),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            SizedBox(height: MediaQuery.of(context).size.width * 0.08),
                            Row(
                              children: [
                                Text("Name: ${child.name}"),
                                Padding(
                                  padding: const EdgeInsets.symmetric(horizontal: 8.0),
                                  child: Icon(
                                    Icons.info_outline,
                                    color: AppColors.infoIconColor,
                                    size: MediaQuery.of(context).size.width * 0.05,
                                  ),
                                )
                              ],
                            ),
                            if (profileFields.shouldShow(ProfileFieldKeys.designation))
                              Text("Designation: ${child.title}"),
                            SizedBox(
                              height: MediaQuery.of(context).size.width * 0.03,
                            ),
                          ],
                        ),
                      ))
                    ],
                  )),
            ),
          ),
          children: _buildChildren(child.children, profileFields),
        );
      }).toList();
    }
    return [];
  }

  final TreeController _controller = TreeController();
  @override
  Widget build(BuildContext context) {
    final profileFields = Provider.of<ProfileFieldsProvider>(context);

    return Scaffold(
      appBar: AppBar(
        title: const Text("Organization Structure"),
        centerTitle: true,
        leadingWidth: MediaQuery.of(context).size.width * 0.10,
        toolbarHeight: responsiveUi().adjustHeight(MediaQuery.of(context).size.height) * 0.05,
        iconTheme: setIconThemeStyle(context),
        actions: [
          setActionIconStyle(
            context,
            icon: Icons.filter_alt_sharp,
            onTap: () async {
              var data = await showDialog(
                  barrierDismissible: false,
                  context: context,
                  builder: (BuildContext context) => AlertDialog(
                        title: Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Flexible(
                              child: Text(
                                "User Filter",
                                style: setFilterTextStyle(context),
                                textAlign: TextAlign.start,
                              ),
                            ),
                            setCloseIconStyle(context),
                          ],
                        ),
                        insetPadding: setPaddingStyle(context),
                        shape: const RoundedRectangleBorder(
                            borderRadius: BorderRadius.all(Radius.circular(15.0))),
                        content: const CmpBranchUserFilter(),
                      ));
              if (data != null) {
                setState(() {
                  _loading = true;
                });
                structureData = null;
                treeRelation.clear();
                _selectedUserId = data['userid'];
                await _getData();
              }
            },
          )
        ],
      ),
      body: _loading
          ? const Center(
              child: CircularProgressIndicator(),
            )
          : Padding(
              padding: EdgeInsets.all(MediaQuery.of(context).size.width * 0.02),
              child: SingleChildScrollView(
                scrollDirection: Axis.vertical,
                child: SingleChildScrollView(
                  scrollDirection: Axis.horizontal,
                  child: treeRelation.isEmpty
                      ? Center(
                          child: SizedBox(
                            width: MediaQuery.of(context).size.width,
                            height: MediaQuery.of(context).size.height,
                            child: const Center(
                              child: Text("No data available"),
                            ),
                          ),
                        )
                      : TreeView(
                          treeController: _controller,
                          nodes: treeRelation,
                        ),
                ),
              ),
            ),
    );
  }

  Widget customCircleAvatar(String name, String? photo, double radius) {
    if (photo != null && photo.isNotEmpty) {
      return CircleAvatar(
        backgroundImage: NetworkImage("${AppColors.baseURL}uploads/user/photo/$photo"),
        radius: radius,
      );
    } else {
      return UserImageAlt(name.toString(), MediaQuery.of(context).size.width * 0.04,
          radius: radius);
    }
  }
}
