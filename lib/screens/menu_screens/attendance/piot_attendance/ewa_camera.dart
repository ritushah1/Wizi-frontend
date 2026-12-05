import 'dart:convert';
import 'dart:io';
import 'package:app_settings/app_settings.dart';
import 'package:camera/camera.dart';
import 'package:flutter/material.dart';
import 'package:flutter_image_compress/flutter_image_compress.dart';
import 'package:geolocator/geolocator.dart';
import 'package:lottie/lottie.dart';
import 'package:path_provider/path_provider.dart';
import 'package:image/image.dart' as img;
import 'package:permission_handler/permission_handler.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../../../../base/app_colors.dart';
import '../../../../models/base_model.dart';
import '../../../../network/api_response_handler.dart';
import '../../../../network/network.dart';
import 'package:http/http.dart' as http;
import 'package:http_parser/http_parser.dart';
import '../../../../responsive_ui/responsive_ui.dart';
import 'components/alertbox.dart';

class EwaCamera extends StatefulWidget {
  final String punchStatus;
  final String displayName;
  final int userMasterId;
  final bool isContinuePunchIN;
  const EwaCamera({
    Key? key,
    required this.punchStatus,
    required this.displayName,
    required this.userMasterId,
    required this.isContinuePunchIN,
  }) : super(key: key);
  @override
  State<EwaCamera> createState() => _EwaCameraState();
}

class _EwaCameraState extends State<EwaCamera> {
  CameraController? _cameraController;
  static List<CameraDescription> _cameras = [];
  bool _loading = false;
  @override
  void initState() {
    super.initState();
    loadCamera();
  }

  loadCamera() async {
    await initCamera();
  }

  static Future<CameraDescription> getCamera(CameraLensDirection cameraLensDirection) async {
    return await availableCameras().then((List<CameraDescription> cameras) => cameras
        .firstWhere((CameraDescription cameraDescription) => cameraDescription.lensDirection == cameraLensDirection));
  }

  CameraLensDirection _cameraLensDirection = CameraLensDirection.back;
  CameraDescription? description;

  Future initCamera() async {
    if (_cameras.isEmpty) {
      _cameras = await availableCameras();
    }
    description = await getCamera(_cameraLensDirection);

    _cameraController = CameraController(description!, ResolutionPreset.low, enableAudio: false);
    try {
      await _cameraController!.initialize().then((_) {
        if (!mounted) return;
        setState(() {});
      });
    } on CameraException catch (e) {
      debugPrint("camera error $e");
    }
  }

  Future<XFile?> testCompressAndGetFile(
    File file,
  ) async {
    final appDocDir = await getApplicationDocumentsDirectory();
    final timestamp = DateTime.now().millisecondsSinceEpoch;
    final targetPath = '${appDocDir.path}/compressed_image_$timestamp.jpg';

    var result = await FlutterImageCompress.compressAndGetFile(
      file.absolute.path,
      targetPath,
      quality: 88,
    );

    return result;
  }

  Future takePicture() async {
    if (_cameraController == null || !_cameraController!.value.isInitialized) {
      return null;
    }
    if (_cameraController!.value.isTakingPicture) {
      return null;
    }
    try {
      await _cameraController?.setFlashMode(FlashMode.off);
      var picture = await _cameraController?.takePicture();
      if (picture != null) {
        final XFile? compressedImage = await testCompressAndGetFile(File(
          picture.path,
        ));

        File? finalImage = File(compressedImage!.path);

        // Load the image
        img.Image? image = img.decodeImage(finalImage.readAsBytesSync());

        // Flip the image horizontally
        // image = img.flipHorizontal(image!);

        // Save the flipped image
        finalImage.writeAsBytesSync(img.encodeJpg(image!));
        setState(() {
          _loading = true;
        });
        await getLocation(
          croppedImage: compressedImage,
        );
      }
    } on CameraException catch (e) {
      debugPrint('Error occurred while taking picture: $e');
      return null;
    }
  }

  bool permissionAlert = false;

  getLocation({
    required XFile? croppedImage,
  }) async {
    try {
      bool serviceEnabled = await Geolocator.isLocationServiceEnabled();
      if (!serviceEnabled) {
        print('using service checking');
        if (permissionAlert == false) {
          if (mounted) {
            setState(() {
              permissionAlert = true;
            });
          }
          permissionAlertBox(
            context: context,
            onPressed: () async {
              Navigator.pop(context);
              AppSettings.openAppSettings(type: AppSettingsType.location);
              if (mounted) {
                setState(() {
                  permissionAlert = false;
                  _loading = false;
                });
              }
            },
          );
        }

        return;
      }
      LocationPermission permission = await Geolocator.checkPermission();
      if (permission == LocationPermission.denied) {
        print("checked in denied");
        permission = await Geolocator.requestPermission();
        if (permission == LocationPermission.deniedForever) {
          print("checked in denied forever");
          if (permissionAlert == false) {
            if (mounted) {
              setState(() {
                permissionAlert = true;
              });
            }
            permissionAlertBox(
                context: context,
                onPressed: () async {
                  Navigator.pop(context);
                  await openAppSettings();
                  if (mounted) {
                    setState(() {
                      permissionAlert = false;
                      _loading = false;
                    });
                  }
                });
          }

          return;
        } else if (permission == LocationPermission.denied) {
          print("checked in denied 2");
          if (permissionAlert == false) {
            if (mounted) {
              setState(() {
                permissionAlert = true;
              });
            }
            permissionAlertBox(
              context: context,
              onPressed: () async {
                Navigator.pop(context);
                await openAppSettings();
                if (mounted) {
                  setState(() {
                    permissionAlert = false;
                    _loading = false;
                  });
                }
              },
            );
          }

          return;
        }
      }
      // if (mounted) {
      //   setState(() {
      //     checkingUser = true;
      //     isReady = false;
      //   });
      // }
      // setState(() {
      //   fetchingLocation = true;
      // });

      dialogActive = true;
      showFetchingLocationDialog();
      Position? position;

      try {
        position = await Geolocator.getCurrentPosition(
          desiredAccuracy: LocationAccuracy.high,
        ).timeout(const Duration(seconds: 30));
      } catch (e) {
        // Handle timeout or any other location-related errors
        print('Error getting location: $e');
      }
      if (position != null) {
        // Location fetched successfully
        lat = position.latitude;
        lon = position.longitude;
        address = await getAddressFromLatLong(lat!, lon!);
      } else {
        // Location not fetched within the timeout, set default values
        lat = 0.0;
        lon = 0.0;
        address = 'Location not found';
      }
      // setState(() {
      //   fetchingLocation = false;
      // });
      if (dialogActive) {
        Navigator.pop(context);
        dialogActive = false;
        await showAttendanceDialog(faceImage: croppedImage);
      }
    } catch (e) {
      if (context.mounted) {
        ScaffoldMessenger.of(context).showSnackBar(const SnackBar(
          content: Text(
            'Error getting location',
            textAlign: TextAlign.center,
          ),
          duration: Duration(seconds: 10),
        ));
      }
    }
  }

  bool dialogActive = false;
  var address;
  double? lat, lon;

  Future showAttendanceDialog({
    required XFile? faceImage,
  }) async {
    String punchStatus = widget.punchStatus;

    showDialog(
      context: context,
      builder: (context) {
        return WillPopScope(
          onWillPop: () async {
            Navigator.pop(context);
            Future.delayed(
              const Duration(seconds: 1),
              () {
                if (mounted) {
                  setState(() {
                    _loading = false;
                  });
                }
              },
            );
            return true;
          },
          child: MyAlertDialog(
            isContinuePunchIN: widget.isContinuePunchIN,
            onContinuePunchIN: () async {
              Navigator.pop(context);
              if (punchStatus == "out") {
                await punchInPunchOutStatus(
                    isContinuePunchIN: widget.isContinuePunchIN, direction: "in", faceImage: File(faceImage.path));
              }
            },
            status: punchStatus,
            photo: File(faceImage!.path),
            title: 'Hello, ${widget.displayName}',
            message: punchStatus == "in" ? 'Are you sure you want to Punch Out?' : 'Are you sure you want to Punch In?',
            onConfirmPressed: () async {
              Navigator.pop(context);
              if (punchStatus == "in") {
                await punchInPunchOutStatus(
                  direction: "out",
                  faceImage: File(faceImage.path),
                );
              } else if (punchStatus == "out") {
                await punchInPunchOutStatus(
                  direction: "in",
                  faceImage: File(faceImage.path),
                );
              }
            },
            onCancelPressed: () {
              Navigator.pop(context);
              Future.delayed(
                const Duration(seconds: 1),
                () {
                  if (mounted) {
                    setState(() {
                      _loading = false;
                    });
                  }
                },
              );
            },
          ),
        );
      },
    );
  }

  void showFetchingLocationDialog() {
    showDialog(
      barrierDismissible: false,
      context: context,
      builder: (context) {
        return WillPopScope(
          onWillPop: () async {
            dialogActive = false;
            _loading = false;
            setState(() {});
            return true;
          },
          child: AlertDialog(
            content: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Flexible(child: Text('Fetching user\'s current  location')),
                  ],
                ),
                Container(
                  padding: const EdgeInsets.only(top: 20),
                  height: MediaQuery.of(context).size.height * 0.50,
                  width: MediaQuery.of(context).size.width * 0.7,
                  child: Lottie.asset('assets/images/location_fetching_lottie.json'),
                ),
              ],
            ),
          ),
        );
      },
    );
  }

  Future punchInPunchOutStatus({
    required String direction,
    bool isContinuePunchIN = false,
    required File? faceImage,
  }) async {
    try {
      String url = '${AppColors.baseURL}attendanceApi/v1/webMobileAttendanceApi';

      SharedPreferences prefs = await SharedPreferences.getInstance();
      String? userId = prefs.getString('userid') ?? '';
      var request = http.MultipartRequest('POST', Uri.parse(url));
      await Network.applyCommonHeaders(request);

      request.fields['userMasterID'] = widget.userMasterId.toString();
      request.fields['latitude'] = lat.toString();
      request.fields['longitude'] = lon.toString();
      request.fields['address'] = address ?? '';
      request.fields['direction'] = "$direction";
      request.fields['newpunchin'] = isContinuePunchIN ? 'false' : 'true';
      request.fields['createBy'] = userId;
      request.fields['attendnaceFrom'] = "mobile";

      if (faceImage != null && faceImage.existsSync()) {
        final bytes = faceImage.readAsBytesSync();
        final filename = faceImage.path.split('/').last.split('\\').last;
        request.files.add(
          http.MultipartFile.fromBytes(
            'photo',
            bytes,
            filename: filename.isNotEmpty ? filename : 'photo.jpg',
            contentType: MediaType('image', 'jpeg'),
          ),
        );
      }

      final streamedResponse =
          await request.send().timeout(const Duration(seconds: 100));
      final response = await http.Response.fromStream(streamedResponse);
      ApiResponseHandler.handleResponse(response, url: url);
      final json = jsonDecode(response.body) as Map<String, dynamic>;
      final resp = BaseModel.fromJson(json);
        print(resp.status);
        if (resp.status == 200) {
          _showStatusDialog(isSuccess: true, message: resp.message ?? 'Punch recorded successfully');
          await Future.delayed(const Duration(seconds: 4));
          if (mounted) Navigator.pop(context);
        } else if (resp.status == 401) {
          _showStatusDialog(isSuccess: false, message: resp.message ?? 'Error');
          await Future.delayed(const Duration(seconds: 4));
          if (mounted) Navigator.pop(context);
        } else {
          ScaffoldMessenger.of(context).showSnackBar(SnackBar(
            content: direction == "in"
                ? const Text("Not Able To Punch In, Please Try Again")
                : const Text("Not Able To Punch Out, Please Try Again"),
            duration: const Duration(seconds: 1),
          ));
        }
      } catch (e) {
      print(e);
      ScaffoldMessenger.of(context).showSnackBar(SnackBar(
        content: Text("$e"),
        duration: const Duration(seconds: 1),
      ));
      await Future.delayed(const Duration(milliseconds: 500));
      Navigator.pop(context);
    }
  }

  @override
  void dispose() {
    _cameraController?.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    double height = MediaQuery.of(context).size.height;
    return Scaffold(
        appBar: AppBar(
          centerTitle: true,
          leadingWidth: MediaQuery.of(context).size.width * 0.10,
          toolbarHeight: responsiveUi().adjustHeight(height) * 0.05,
          iconTheme: setIconThemeStyle(context),
        ),
        body: _cameraController != null && _cameraController!.value.isInitialized
            ? Center(
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    Expanded(child: CameraPreview(_cameraController!)),
                    SizedBox(
                      height: MediaQuery.of(context).size.height * 0.04,
                    ),
                    ElevatedButton(
                        onPressed: _loading
                            ? null
                            : () async {
                                await takePicture();
                              },
                        child: const Text('Take Picture')),
                    SizedBox(
                      height: MediaQuery.of(context).size.height * 0.04,
                    ),
                  ],
                ),
              )
            : const Center(child: CircularProgressIndicator()));
  }

  permissionAlertBox({required BuildContext context, required void Function()? onPressed}) {
    return showDialog(
      barrierDismissible: false,
      context: context,
      builder: (context) {
        return WillPopScope(
          onWillPop: () async {
            return false;
          },
          child: AlertDialog(
            title: const Text("Enable Location"),
            shape: const RoundedRectangleBorder(borderRadius: BorderRadius.all(Radius.circular(20))),
            actionsAlignment: MainAxisAlignment.center,
            content: const Column(
              mainAxisSize: MainAxisSize.min,
              mainAxisAlignment: MainAxisAlignment.center,
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [Text('Please Enable Your Location Services')],
            ),
            actions: <Widget>[
              ElevatedButton(
                  style: ElevatedButton.styleFrom(
                      minimumSize: const Size(100, 40),
                      // backgroundColor: ThemeColors.primaryBtnColor,
                      shape: const RoundedRectangleBorder(borderRadius: BorderRadius.all(Radius.circular(15)))),
                  onPressed: onPressed,
                  child: const Padding(
                    padding: EdgeInsets.all(8.0),
                    child: Text(
                      'Confirm',
                    ),
                  )),
            ],
          ),
        );
      },
    );
  }

  Future<void> _showStatusDialog({
    required bool isSuccess,
    required String message,
  }) async {
    return showDialog(
      context: context,
      barrierDismissible: true,
      builder: (BuildContext dialogContext) {
        return AlertDialog(
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
          contentPadding: const EdgeInsets.fromLTRB(24, 20, 24, 24),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Container(
                padding: const EdgeInsets.all(12),
                decoration: BoxDecoration(
                  color: isSuccess ? const Color(0xFFDBF9E8) : const Color(0xFFFFC3BF),
                  shape: BoxShape.circle,
                ),
                child: Icon(
                  isSuccess ? Icons.check_circle_rounded : Icons.error_outline_rounded,
                  color: isSuccess ? const Color(0xFF4FA365) : const Color(0xFFF64D43),
                  size: 40,
                ),
              ),
              const SizedBox(height: 16),
              Text(
                isSuccess ? "Success" : "Error",
                style: setTitleStyle(context).copyWith(
                  fontWeight: FontWeight.bold,
                  fontSize: 18,
                ),
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 8),
              Flexible(
                child: Text(
                  message,
                  style: setGreySubTitleStyle(context),
                  textAlign: TextAlign.center,
                ),
              ),
              const SizedBox(height: 20),
              SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: AppColors.primaryColor,
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
                  ),
                  onPressed: () {
                    Navigator.pop(dialogContext);
                  },
                  child: const Text(
                    'OK',
                    style: TextStyle(color: Colors.white),
                  ),
                ),
              ),
            ],
          ),
        );
      },
    );
  }
}
