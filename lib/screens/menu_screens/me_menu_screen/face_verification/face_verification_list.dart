import 'dart:io';

import 'package:flutter/material.dart';
import 'package:hrms/base/app_colors.dart';
import 'package:hrms/base/common_methods.dart';
import 'package:hrms/base/image_constants.dart';
import 'package:hrms/custom_widgets/misc/empty_widget.dart';
import 'package:hrms/main.dart';
import 'package:hrms/models/menu/Me%20menu/face_verification/face_verification_list_model.dart' as te;
import 'package:hrms/network/network.dart';
import 'package:hrms/responsive_ui/responsive_ui.dart';
import 'package:hrms/screens/home_screen.dart';
import 'package:hrms/screens/menu_screens/me_menu_screen/face_verification/face_registration_instructions.dart';
import 'package:hrms/screens/menu_screens/me_menu_screen/face_verification/face_verification_screen.dart';
import 'package:shared_preferences/shared_preferences.dart';

class FaceVerificationList extends StatefulWidget {
  final bool fromCamera;
  final bool forceRegisterFace;
  final String? userId;
  const FaceVerificationList({this.fromCamera = false, this.forceRegisterFace = false, this.userId});
  @override
  State<FaceVerificationList> createState() => _FaceVerificationListState();
}

class _FaceVerificationListState extends State<FaceVerificationList> {
  bool _loading = false;
  te.Data? faceData;
  bool forceRegisterFace = false;

  @override
  void initState() {
    forceRegisterFace = widget.forceRegisterFace;
    checkConnection();
    super.initState();
  }

  checkConnection() async {
    setState(() {
      _loading = true;
    });
    var result = await checkConnectivity();
    if (result) {
      loadData();
    } else {
      setState(() {
        _loading = false;
      });
      customToast(AppColors.connectError);
    }
  }

  Future<te.FaceVerificationModel>? Obj;
  Future<void> loadData() async {
    try {
      if (mounted)
        setState(() {
          _loading = true;
        });
      String userId;
      if (widget.userId != null) {
        userId = widget.userId!;
      } else {
        SharedPreferences prefs = await SharedPreferences.getInstance();
        userId = await prefs.getString('userid')!;
      }

      String url = AppColors.baseURL + "companycontact/v1/getbyid/$userId";

      Obj = new Network().getFaceVerificationList(url);

      await Obj?.then((resp) async {
        if (resp.data == null) {
          setState(() {
            _loading = false;
          });
          return;
        }

        faceData = resp.data;
        if (forceRegisterFace) {
          faceData?.userFaces = null;
        }
        if (mounted)
          setState(() {
            _loading = false;
          });
      }).whenComplete(() {
        if (mounted)
          setState(() {
            _loading = false;
          });
      });
    } on SocketException {
      if (mounted)
        setState(() {
          _loading = false;
        });
      ScaffoldMessenger.of(context).showSnackBar(const SnackBar(
        content: Text(
          'Check Your Internet Connection',
          textAlign: TextAlign.center,
        ),
        duration: Duration(seconds: 2),
      ));
    } catch (e) {
      if (mounted)
        setState(() {
          _loading = false;
        });
      ScaffoldMessenger.of(context).showSnackBar(const SnackBar(
        content: Text(
          'Error occur while loading data!',
          textAlign: TextAlign.center,
        ),
        duration: Duration(seconds: 2),
      ));
    }
  }

  Widget _getField(String image, String title, String value) {
    double height = MediaQuery.of(context).size.height;
    double width = MediaQuery.of(context).size.width;
    return Padding(
      padding: EdgeInsets.symmetric(
        vertical: responsiveUi().adjustHeight(height) * 0.01,
      ),
      child: Row(
        children: [
          Image.asset(
            image,
            width: responsiveUi().IncreaseWidth(width) * 0.05,
            fit: BoxFit.cover,
            errorBuilder: (context, obj, stacktrace) {
              return const Icon(Icons.error);
            },
          ),
          Padding(
            padding: EdgeInsets.symmetric(
              horizontal: MediaQuery.of(context).size.width * 0.015,
            ),
            child: Text(
              "$title :",
              style: setTitleStyle(context),
            ),
          ),
          Expanded(
              child: Text(
            "$value",
            style: setTitleStyle(context),
            overflow: TextOverflow.fade,
          )),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    double height = MediaQuery.of(context).size.height;
    double width = MediaQuery.of(context).size.width;
    return WillPopScope(
      onWillPop: widget.fromCamera
          ? () async {
              Navigator.pushAndRemoveUntil(
                  context,
                  MaterialPageRoute(
                    builder: (context) => const HomeScreen(navIndex: 0),
                  ),
                  (route) => false);
              return true;
            }
          : null,
      child: Scaffold(
        appBar: AppBar(
          title: Text(
            "Add Face",
            style: setAppBarStyle(context),
          ),
          centerTitle: true,
          leadingWidth: MediaQuery.of(context).size.width * 0.10,
          toolbarHeight: responsiveUi().adjustHeight(height) * 0.05,
          iconTheme: IconThemeData(
            size: responsiveUi().adjustWidth(width) * 0.060,
            color: Colors.white,
          ),
          leading: widget.fromCamera
              ? IconButton(
                  icon: const Icon(Icons.arrow_back_ios_new),
                  onPressed: () {
                    Navigator.pushAndRemoveUntil(
                        context,
                        MaterialPageRoute(
                          builder: (context) => const HomeScreen(navIndex: 0),
                        ),
                        (route) => false);
                  },
                )
              : null,
          actions: [
            Visibility(
              visible: (faceData?.userFaces == null || faceData!.userFaces.toString().trim().isEmpty) && !_loading,
              child: setActionIconStyle(
                context,
                icon: Icons.add,
                onTap: () async {
                  var result = await checkConnectivity();
                  if (result) {
                    await Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) => FaceRegistrationInstructions(
                            userId: widget.userId,
                          ),
                        ));
                    // Always refresh on return — the instructions screen now
                    // routes through to the camera internally, so we can't
                    // rely on a specific return value.
                    forceRegisterFace = false;
                    setState(() {
                      _loading = true;
                    });
                    await loadData();
                  } else {
                    connectionToast(context);
                  }
                },
              ),
            ),
          ],
        ),
        body: _loading
            ? const Center(
                child: CircularProgressIndicator(),
              )
            : faceData == null && !_loading
                ? const EmptyWidget(msg: "Data not found")
                : Column(
                    children: [
                      Padding(
                        padding: EdgeInsets.symmetric(
                          vertical: MediaQuery.of(context).size.height * 0.01,
                          horizontal: MediaQuery.of(context).size.width * 0.02,
                        ),
                        child: Container(
                          padding: EdgeInsets.symmetric(
                            horizontal: MediaQuery.of(context).size.width * 0.04,
                          ),
                          decoration: BoxDecoration(
                            gradient: const LinearGradient(
                              stops: [0.03, 0.02],
                              colors: [
                                AppColors.primaryColor,
                                Colors.white,
                              ],
                            ),
                            color: Colors.white,
                            boxShadow: const [
                              BoxShadow(
                                color: Colors.black26,
                                blurRadius: 8.0,
                                offset: Offset(0.0, 5.0),
                              ),
                            ],
                            borderRadius: BorderRadius.circular(10),
                          ),
                          child: Padding(
                            padding: const EdgeInsets.symmetric(vertical: 8.0),
                            child: Padding(
                              padding: const EdgeInsets.all(8.0),
                              child: SizedBox(
                                height: height / 1.8,
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.center,
                                  children: [
                                    _getField(
                                      icCustomerName,
                                      "Name",
                                      faceData?.displayName ?? '',
                                    ),
                                    const SizedBox(
                                      height: 10,
                                    ),
                                    Flexible(
                                      child: ClipRRect(
                                        borderRadius: BorderRadius.circular(15),
                                        child: Container(
                                          color: Colors.grey.shade50,
                                          child: faceData?.userFaces == null ||
                                                  faceData!.userFaces.toString().trim().isEmpty
                                              ? InkWell(
                                                  onTap: () async {
                                                    var result = await checkConnectivity();
                                                    if (result) {
                                                      await Navigator.push(
                                                          context,
                                                          MaterialPageRoute(
                                                            builder: (context) => FaceRegistrationInstructions(
                                                              userId: widget.userId,
                                                            ),
                                                          ));
                                                      // Always refresh on return — the instructions screen now
                                                      // routes through to the camera internally, so we can't
                                                      // rely on a specific return value.
                                                      forceRegisterFace = false;
                                                      setState(() {
                                                        _loading = true;
                                                      });
                                                      await loadData();
                                                    } else {
                                                      connectionToast(context);
                                                    }
                                                  },
                                                  child: Column(
                                                    crossAxisAlignment: CrossAxisAlignment.stretch,
                                                    children: [
                                                      Expanded(
                                                        child: Stack(
                                                          children: [
                                                            Container(
                                                              decoration: BoxDecoration(
                                                                  border: Border.all(),
                                                                  image: const DecorationImage(
                                                                      image: AssetImage("assets/images/face_input.png"),
                                                                      fit: BoxFit.cover),
                                                                  borderRadius: BorderRadius.circular(15)),
                                                            ),
                                                            Positioned(
                                                                bottom: 15,
                                                                right: 15,
                                                                child: Container(
                                                                    decoration: const BoxDecoration(
                                                                        color: AppColors.primaryBtnColor,
                                                                        shape: BoxShape.circle),
                                                                    child: Padding(
                                                                      padding: const EdgeInsets.all(8.0),
                                                                      child: Icon(
                                                                        Icons.add,
                                                                        size: width * 0.1,
                                                                        color: Colors.white,
                                                                      ),
                                                                    )))
                                                          ],
                                                        ),
                                                      ),
                                                    ],
                                                  ),
                                                )
                                              : Image.network(
                                                  AppColors.baseURL +
                                                      "uploads/user-faces/${faceData?.userFaces?.first}",
                                                  loadingBuilder: (BuildContext context, Widget child,
                                                      ImageChunkEvent? loadingProgress) {
                                                    if (loadingProgress == null) {
                                                      // If the image is fully loade1d, display the image
                                                      return child;
                                                    } else {
                                                      // If the image is still loading, display a circular loader
                                                      return Center(
                                                        child: CircularProgressIndicator(
                                                          value: loadingProgress.expectedTotalBytes != null
                                                              ? loadingProgress.cumulativeBytesLoaded /
                                                                  (loadingProgress.expectedTotalBytes ?? 1)
                                                              : null,
                                                        ),
                                                      );
                                                    }
                                                  },
                                                  errorBuilder: (context, error, stackTrace) => Container(
                                                        decoration: BoxDecoration(
                                                            border: Border.all(),
                                                            borderRadius: BorderRadius.circular(15)),
                                                        child: Center(
                                                          child: Icon(
                                                            Icons.broken_image_outlined,
                                                            color: Colors.red,
                                                            size: 0.2 * width,
                                                          ),
                                                        ),
                                                      )),
                                        ),
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            ),
                          ),
                        ),
                        // ),
                      )
                    ],
                  ),
      ),
    );
  }
}
