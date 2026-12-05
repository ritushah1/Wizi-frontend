// ignore_for_file: unnecessary_null_comparison
import 'dart:convert';
import 'dart:io';
import 'dart:math';
import 'dart:ui';
import 'package:animated_text_kit/animated_text_kit.dart';
import 'package:app_settings/app_settings.dart';
import 'package:camera/camera.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter_image_compress/flutter_image_compress.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:geolocator/geolocator.dart';
import 'package:get/get.dart';
import 'package:lottie/lottie.dart';
import 'package:path_provider/path_provider.dart';
import 'package:permission_handler/permission_handler.dart';
import 'package:provider/provider.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:hrms/base/app_colors.dart';
import 'dart:async';
import 'package:flutter/services.dart';
import 'package:google_mlkit_face_detection/google_mlkit_face_detection.dart';
import 'package:image/image.dart' as img;
import 'package:image/image.dart' as imglib;
import 'package:hrms/base/constants.dart';
import 'package:hrms/base/req_constants.dart';
import 'package:hrms/base/session_expire_alert.dart';
import 'package:hrms/main.dart';
import 'package:hrms/network/api_response_handler.dart';
import 'package:hrms/network/network.dart';
import 'package:http/http.dart' as http;
import 'package:http_parser/http_parser.dart';
import 'package:hrms/responsive_ui/responsive_ui.dart';
import 'package:hrms/screens/menu_screens/me_menu_screen/face_verification/face_verification_list.dart';

import '../../../../models/base_model.dart';
import '../../../misc/tf_lite.dart';
import 'components/alertbox.dart';

bool isFaceInsideBox = false;

enum Rulesets { blink, toLeft, toRight }

class EwaManual extends StatefulWidget {
  final int faceRecogStatus;
  final String punchStatus;
  final String displayName;
  final int userMasterId;
  final bool isContinuePunchIN;
  final List<double>? facePhotoArray;

  const EwaManual(
      {super.key,
      required this.faceRecogStatus,
      required this.punchStatus,
      required this.displayName,
      required this.userMasterId,
      this.isContinuePunchIN = false,
      this.facePhotoArray});
  @override
  State<EwaManual> createState() => _EwaManualState();
}

class _EwaManualState extends State<EwaManual> {
  CameraDescription? description;
  CameraImage? cameraImage;
  bool loading = false;
  bool pictureTaken = false;
  bool faceNotAligned = false, faceTooFar = false;
  static List<CameraDescription> _cameras = [];
  CameraController? _controller;
  double _challengeProgress = 0.0;
  bool _showTutorial = false;
  late final TFLiteService tfliteService;
  final int boundingWidth = 90;

  loadModel() async {
    tfliteService = Provider.of<TFLiteService>(context, listen: false);
    await tfliteService.loadModel();
  }

  Future<void> _startChallengeTutorial(Rulesets ruleset) async {
    setState(() {
      _showTutorial = true;
    });

    // Show tutorial GIF for 3 seconds
    await Future.delayed(const Duration(milliseconds: 5000));

    setState(() {
      _showTutorial = false;
      requireActiveChallenge = true; // 🔥 now user has to perform it
    });
  }

  bool requireActiveChallenge = false;
  late ValueNotifier<Rulesets?> _currentTest;
  List<Rulesets> _challengeSet = [];
  int _challengeIndex = 0;
  bool _challengeCompleted = false;

  void _goToNextChallenge() {
    if (_challengeIndex + 1 < _challengeSet.length) {
      setState(() {
        _challengeIndex++;
        _currentTest.value = _challengeSet[_challengeIndex];
        _challengeProgress = 0.0;
        _challengeCompleted = false; // unlock for next challenge
      });
      _startChallengeTutorial(_currentTest.value!); // 🔥 Show tutorial before challenge
    } else {
      print("✅ All challenges completed, starting timer...");
      setState(() {
        challengesFinished = true;
        _challengeCompleted = false;
      });
    }
  }

  double? _lastEyeOpen; // keeps memory of last frame's eye openness

  void resetTimer() {
    detectionFrameCount = 0;
    _timer?.cancel();
    done = false;
    challengesFinished = false;
    timerSec = initialValue;
    requireActiveChallenge = false;
    _challengeCompleted = false;
    _challengeSet.clear();
    _challengeIndex = 0;
    _challengeProgress = 0.0;
    _currentTest.value = null;
    if (mounted) setState(() {});
  }

  int initialValue = 1;
  Timer? _timer;
  int timerSec = 1;

  void startTimer() {
    if (done) return;
    done = true;

    _timer = Timer.periodic(const Duration(milliseconds: 150), (timer) async {
      if (timerSec >= 0) {
        timerSec--;
      } else {
        _timer?.cancel();
        await takePicture();
        if (!pictureTaken) resetTimer();
      }
    });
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
      quality: 60,
    );

    return result;
  }

  @override
  void initState() {
    super.initState();
    _currentTest = ValueNotifier<Rulesets?>(null);
    loadModel();
    isFaceInsideBox = false;
    _checkPermissions();
  }

  Future<void> _checkPermissions() async {
    final status = await Permission.camera.request();

    if (status.isGranted) {
      _initialize();
    } else if (status.isDenied || status.isPermanentlyDenied) {
      _showPermissionDialog();
    }
  }

  void _showPermissionDialog() {
    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (ctx) {
        return AlertDialog(
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(16),
          ),
          title: Row(
            children: const [
              Icon(Icons.camera_alt, color: Colors.blue, size: 28),
              SizedBox(width: 8),
              Flexible(child: Text("Camera Access Needed")),
            ],
          ),
          content: const Text(
            "To use this feature, please allow camera access "
            "in your device settings.",
          ),
          actions: [
            TextButton(
              onPressed: () {
                Navigator.of(ctx).pop();
                Navigator.of(ctx).pop();
              },
              child: const Text("Cancel"),
            ),
            ElevatedButton(
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.blue,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
              ),
              onPressed: () {
                openAppSettings();
                Navigator.of(ctx).pop();
                Navigator.of(ctx).pop();
              },
              child: const Text("Open Settings"),
            ),
          ],
        );
      },
    );
  }

  Face? faceDetected;

  Future checkSelfieVerification(XFile file) async {
    if (mounted) {
      setState(() {
        loading = true;
      });
    }
    var result = await checkConnectivity();
    if (result) {
      try {
        String url = '${AppColors.baseURL}empJoining/v1/checkUserFaces';

        List<int> fileBytes = File(file.path).readAsBytesSync();
        String base64String = base64Encode(fileBytes);

        Map req = {
          paramUserMasterId: widget.userMasterId,
          "userFace": base64String,
        };
        await Network().getSelfieVerificationStatus(url, jsonEncode(req)).then((resp) async {
          if (resp.status == 200 && resp.data?.matchResult == true) {
            getLocation(
              croppedImage: file,
            );
          } else if (resp.status == sessionTimeout) {
            setState(() {
              loading = false;
            });
            SessionExpireAlert().show(context);
          } else if (resp.status == 401) {
            if (mounted) {
              setState(() {
                loading = false;
              });
            }
            double width = MediaQuery.of(context).size.width;
            showDialog(
              context: context,
              builder: (context) {
                return WillPopScope(
                  onWillPop: () async {
                    setState(() {
                      pictureTaken = false;
                      resetTimer();
                    });
                    Navigator.pop(context);
                    return true;
                  },
                  child: AlertDialog(
                    shape: const RoundedRectangleBorder(borderRadius: BorderRadius.all(Radius.circular(20))),
                    actionsAlignment: MainAxisAlignment.center,
                    content: Column(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        const Padding(
                          padding: EdgeInsets.all(8.0),
                          child: Text("Your face is not registered.\nPlease register user's face."),
                        ),
                        Stack(
                          clipBehavior: Clip.none,
                          children: [
                            Container(
                              width: width * 0.4,
                              height: width * 0.4,
                              decoration: const BoxDecoration(
                                  shape: BoxShape.circle,
                                  image: DecorationImage(image: AssetImage('assets/images/face_input.png'))),
                            ),
                            Positioned(
                              bottom: -5,
                              right: -5,
                              child: CircleAvatar(
                                backgroundColor: Colors.red,
                                radius: width * 0.06,
                                child: Text(
                                  "!",
                                  style: setBigTitleStyle(context).copyWith(color: Colors.white),
                                ),
                              ),
                            ),
                          ],
                        )
                      ],
                    ),
                    actions: [
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                        children: [
                          OutlinedButton(
                            style: OutlinedButton.styleFrom(
                                minimumSize: const Size(100, 40),
                                side: const BorderSide(color: Colors.black),
                                backgroundColor: Colors.transparent,
                                shape:
                                    const RoundedRectangleBorder(borderRadius: BorderRadius.all(Radius.circular(15)))),
                            child: const Padding(
                              padding: EdgeInsets.all(8.0),
                              child: Text('Cancel', style: TextStyle(color: Colors.red)),
                            ),
                            onPressed: () {
                              setState(() {
                                pictureTaken = false;
                                resetTimer();
                              });
                              Navigator.pop(context);
                            },
                          ),
                          ElevatedButton(
                            style: ElevatedButton.styleFrom(
                                minimumSize: const Size(100, 40),
                                // backgroundColor: ThemeColors.primaryBtnColor,
                                shape:
                                    const RoundedRectangleBorder(borderRadius: BorderRadius.all(Radius.circular(15)))),
                            child: const Padding(
                              padding: EdgeInsets.all(8.0),
                              child: Text(
                                'Register Face',
                              ),
                            ),
                            onPressed: () {
                              Navigator.pop(context);
                              Navigator.pushReplacement(
                                context,
                                MaterialPageRoute(
                                  builder: (context) => FaceVerificationList(
                                    userId: widget.userMasterId.toString(),
                                  ),
                                ),
                              );
                            },
                          ),
                        ],
                      ),
                    ],
                  ),
                );
              },
            );
          } else if (resp.status == 200 && (resp.data?.error != null || resp.data?.matchResult == false)) {
            if (mounted) {
              setState(() {
                loading = false;
              });
            }
            double width = MediaQuery.of(context).size.width;
            showDialog(
              context: context,
              barrierDismissible: false,
              builder: (context) {
                return WillPopScope(
                  onWillPop: () async {
                    setState(() {
                      pictureTaken = false;
                      resetTimer();
                    });
                    Navigator.pop(context);
                    return true;
                  },
                  child: AlertDialog(
                    shape: const RoundedRectangleBorder(borderRadius: BorderRadius.all(Radius.circular(20))),
                    actionsAlignment: MainAxisAlignment.center,
                    content: Column(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Padding(
                          padding: const EdgeInsets.all(8.0),
                          child: Text(resp.data?.error ?? 'Unauthorized User'),
                        ),
                        Stack(
                          clipBehavior: Clip.none,
                          children: [
                            Container(
                              width: width * 0.4,
                              height: width * 0.4,
                              decoration: const BoxDecoration(
                                  shape: BoxShape.circle,
                                  image: DecorationImage(image: AssetImage('assets/images/restricted.png'))),
                            ),
                            Positioned(
                              bottom: -5,
                              right: -5,
                              child: CircleAvatar(
                                backgroundColor: Colors.red,
                                radius: width * 0.06,
                                child: Text(
                                  "!",
                                  style: setBigTitleStyle(context).copyWith(color: Colors.white),
                                ),
                              ),
                            ),
                          ],
                        )
                      ],
                    ),
                    actions: [
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                        children: [
                          OutlinedButton(
                            style: OutlinedButton.styleFrom(
                                minimumSize: const Size(100, 40),
                                side: const BorderSide(color: Colors.black),
                                backgroundColor: Colors.transparent,
                                shape:
                                    const RoundedRectangleBorder(borderRadius: BorderRadius.all(Radius.circular(15)))),
                            child: const Padding(
                              padding: EdgeInsets.all(8.0),
                              child: Text('Close', style: TextStyle(color: AppColors.primaryBtnColor)),
                            ),
                            onPressed: () {
                              Navigator.pop(context);
                              Navigator.pop(context);
                            },
                          ),
                          ElevatedButton(
                            style: ElevatedButton.styleFrom(
                                minimumSize: const Size(100, 40),
                                // backgroundColor: ThemeColors.primaryBtnColor,
                                shape:
                                    const RoundedRectangleBorder(borderRadius: BorderRadius.all(Radius.circular(15)))),
                            child: const Padding(
                              padding: EdgeInsets.all(8.0),
                              child: Text(
                                'Try Again',
                              ),
                            ),
                            onPressed: () {
                              setState(() {
                                pictureTaken = false;
                                resetTimer();
                              });
                              Navigator.pop(context);
                            },
                          ),
                        ],
                      ),
                    ],
                  ),
                );
              },
            );
          } else if (resp.status == 900) {
            if (mounted) {
              setState(() {
                loading = false;
              });
            }
            double width = MediaQuery.of(context).size.width;

            showDialog(
              context: context,
              barrierDismissible: false,
              builder: (context) {
                return WillPopScope(
                  onWillPop: () async {
                    setState(() {
                      pictureTaken = false;
                      resetTimer();
                    });
                    Navigator.pop(context);
                    return true;
                  },
                  child: AlertDialog(
                    shape: const RoundedRectangleBorder(borderRadius: BorderRadius.all(Radius.circular(20))),
                    actionsAlignment: MainAxisAlignment.center,
                    content: Column(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        const Padding(
                          padding: EdgeInsets.all(8.0),
                          child: Text(
                            'Unable to fetch Request, Please try again.',
                            textAlign: TextAlign.center,
                          ),
                        ),
                        const SizedBox(
                          height: 20,
                        ),
                        Stack(
                          clipBehavior: Clip.none,
                          children: [
                            Container(
                              width: width * 0.4,
                              height: width * 0.4,
                              decoration: const BoxDecoration(
                                  image: DecorationImage(image: AssetImage('assets/images/error.png'))),
                            ),
                          ],
                        )
                      ],
                    ),
                    actions: [
                      ElevatedButton(
                        style: ElevatedButton.styleFrom(
                            minimumSize: const Size(100, 40),
                            // backgroundColor: ThemeColors.primaryBtnColor,
                            shape: const RoundedRectangleBorder(borderRadius: BorderRadius.all(Radius.circular(15)))),
                        child: const Padding(
                          padding: EdgeInsets.all(8.0),
                          child: Text(
                            'Try Again',
                          ),
                        ),
                        onPressed: () {
                          setState(() {
                            pictureTaken = false;
                            resetTimer();
                          });
                          Navigator.pop(context);
                        },
                      ),
                    ],
                  ),
                );
              },
            );
          } else {
            Fluttertoast.showToast(
              msg:
                  resp.message.toString().trim().isEmpty ? "Error Occurred, Please Try Again" : resp.message.toString(),
              fontSize: Get.width >= 600 ? 26 : 16,
              gravity: ToastGravity.TOP,
              backgroundColor: Colors.white,
              textColor: AppColors.primaryColor,
            );

            if (mounted) {
              setState(() {
                loading = false;
              });
            }
            Future.delayed(
              const Duration(seconds: 2),
              () {
                if (mounted) {
                  setState(() {
                    pictureTaken = false;
                    resetTimer();
                  });
                }
              },
            );
          }
        }).whenComplete(() {
          if (mounted) {
            setState(() {
              loading = false;
            });
          }
        });
      } on SocketException {
        if (mounted) {
          setState(() {
            loading = false;
          });
        }
        if (mounted) {
          Future.delayed(
            const Duration(seconds: 2),
            () {
              if (mounted) {
                setState(() {
                  pictureTaken = false;
                  resetTimer();
                });
              }
            },
          );
        }
        ScaffoldMessenger.of(context).showSnackBar(const SnackBar(
          content: Text(
            'Check Your Internet Connection',
            textAlign: TextAlign.center,
          ),
          duration: Duration(seconds: 2),
        ));
      } catch (e) {
        if (mounted) {
          setState(() {
            loading = false;
          });
        }
        if (mounted) {
          Future.delayed(
            const Duration(seconds: 2),
            () {
              if (mounted) {
                setState(() {
                  pictureTaken = false;
                  resetTimer();
                });
              }
            },
          );
        }
        if (mounted) {
          ScaffoldMessenger.of(context).showSnackBar(const SnackBar(
            content: Text(
              'Error occur while loading data!',
              textAlign: TextAlign.center,
            ),
            duration: Duration(seconds: 2),
          ));
        }
      }
    } else {
      if (mounted) {
        setState(() {
          loading = false;
        });
      }
      if (mounted) {
        Future.delayed(
          const Duration(seconds: 2),
          () {
            if (mounted) {
              setState(() {
                pictureTaken = false;
                resetTimer();
              });
            }
          },
        );
      }
      customToast(AppColors.connectError);
    }
  }

  Future showAlertForFaceNotMatching() async {
    double width = MediaQuery.of(context).size.width;
    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (context) {
        return WillPopScope(
          onWillPop: () async {
            setState(() {
              pictureTaken = false;
              resetTimer();
            });
            Navigator.pop(context);
            return true;
          },
          child: AlertDialog(
            shape: const RoundedRectangleBorder(borderRadius: BorderRadius.all(Radius.circular(20))),
            actionsAlignment: MainAxisAlignment.center,
            content: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Padding(
                  padding: const EdgeInsets.all(8.0),
                  child: Text('Unauthorized User'),
                ),
                Stack(
                  clipBehavior: Clip.none,
                  children: [
                    Container(
                      width: width * 0.4,
                      height: width * 0.4,
                      decoration: const BoxDecoration(
                          shape: BoxShape.circle,
                          image: DecorationImage(image: AssetImage('assets/images/restricted.png'))),
                    ),
                    Positioned(
                      bottom: -5,
                      right: -5,
                      child: CircleAvatar(
                        backgroundColor: Colors.red,
                        radius: width * 0.06,
                        child: Text(
                          "!",
                          style: setBigTitleStyle(context).copyWith(color: Colors.white),
                        ),
                      ),
                    ),
                  ],
                )
              ],
            ),
            actions: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: [
                  OutlinedButton(
                    style: OutlinedButton.styleFrom(
                        minimumSize: const Size(100, 40),
                        side: const BorderSide(color: Colors.black),
                        backgroundColor: Colors.transparent,
                        shape: const RoundedRectangleBorder(borderRadius: BorderRadius.all(Radius.circular(15)))),
                    child: const Padding(
                      padding: EdgeInsets.all(8.0),
                      child: Text('Close', style: TextStyle(color: AppColors.primaryBtnColor)),
                    ),
                    onPressed: () {
                      Navigator.pop(context);
                      Navigator.pop(context);
                    },
                  ),
                  ElevatedButton(
                    style: ElevatedButton.styleFrom(
                        minimumSize: const Size(100, 40),
                        // backgroundColor: ThemeColors.primaryBtnColor,
                        shape: const RoundedRectangleBorder(borderRadius: BorderRadius.all(Radius.circular(15)))),
                    child: const Padding(
                      padding: EdgeInsets.all(8.0),
                      child: Text(
                        'Try Again',
                      ),
                    ),
                    onPressed: () {
                      setState(() {
                        pictureTaken = false;
                        resetTimer();
                      });
                      Navigator.pop(context);
                    },
                  ),
                ],
              ),
            ],
          ),
        );
      },
    );
  }

  int validFrameCount = 0;
  int detectionFrameCount = 0;
  int framesRequired = 3;
  int spoofConsecutiveCount = 0;
  bool strictMode = false;

  double _getDynamicThreshold() {
    if (spoofConsecutiveCount >= 25) {
      return 0.95;
    } else if (spoofConsecutiveCount >= 10) {
      return 0.92;
    } else {
      return 0.90;
    }
  }

  img.Image _convertCameraImage(CameraImage image) {
    if (Platform.isIOS) {
      return img.Image.fromBytes(
        width: image.width,
        height: image.height,
        bytes: image.planes[0].bytes.buffer,
        bytesOffset: image.planes[0].bytes.offsetInBytes,
        order: img.ChannelOrder.bgra,
        numChannels: 4,
      );
    }
    var convertedImage = _convertYUV420(image);
    var img1 = (_cameraLensDirection == CameraLensDirection.front)
        ? img.copyRotate(convertedImage, angle: 0)
        : img.copyRotate(convertedImage, angle: 180);
    return img1;
  }

  Future<void> localFaceMatchingFail(img.Image imageFile) async {
    done = true;
    Uint8List list = Uint8List.fromList(img.encodeJpg(imageFile));
    String dir = (await getApplicationDocumentsDirectory()).path;
    File file = File('$dir/image.jpg');
    await file.writeAsBytes(list);
    final XFile? compressedImage = await testCompressAndGetFile(file);
    if (mounted) {
      setState(() {
        pictureTaken = true;
      });
    }
    await checkSelfieVerification(compressedImage!);
  }

  bool challengesFinished = false;

  void detectFaceForCapture(Face face) async {
    faceDetected = face;
    if (_showTutorial) {
      return;
    }

    try {
      if (requireActiveChallenge) {
        if (!isFaceInsideBox) {
          resetTimer();
          return;
        }
        if (challengesFinished) {
          if (widget.faceRecogStatus == 2) {
            final imageFile = _convertCameraImage(cameraImage!);
            validateFaceLocally(imageFile, face);
          } else {
            if (!done) startTimer();
          }
          return;
        }
        final current = _currentTest.value;
        bool passed = false;

        // Reset by default
        double progress = 0.0;

        if (current == Rulesets.blink && face.leftEyeOpenProbability != null && face.rightEyeOpenProbability != null) {
          final avgOpen = (face.leftEyeOpenProbability! + face.rightEyeOpenProbability!) / 2;

          // Progress = how "closed" eyes are
          progress = (1 - avgOpen).clamp(0.0, 1.0);

          // Method 1: tolerant absolute threshold
          bool absBlink = progress > 0.6;

          // Method 2: detect sudden drop (blink motion)
          bool deltaBlink = false;
          if (_lastEyeOpen != null) {
            final delta = _lastEyeOpen! - avgOpen;
            if (delta > 0.25) {
              // drop of 25%+ = blink
              deltaBlink = true;
            }
          }

          // Passed if either condition met
          passed = absBlink || deltaBlink;

          _lastEyeOpen = avgOpen;
        } else if (current == Rulesets.toRight && face.headEulerAngleY != null) {
          // Right turn: positive angles on this device
          progress = (face.headEulerAngleY! / 20).clamp(0.0, 1.0);
          passed = face.headEulerAngleY! > 15;
        } else if (current == Rulesets.toLeft && face.headEulerAngleY != null) {
          // Left turn: negative angles on this device
          progress = (-face.headEulerAngleY! / 20).clamp(0.0, 1.0);
          passed = face.headEulerAngleY! < -15;
        }

        if (!_challengeCompleted) {
          if (mounted)
            setState(() {
              _challengeProgress = progress;
            });
        }

        if (passed && !_challengeCompleted) {
          _challengeCompleted = true;
          print("✅ Challenge ${current.toString()} passed");
          _lastEyeOpen = null; // reset for next challenge

          if (current == Rulesets.toLeft || current == Rulesets.toRight) {
            setState(() => _challengeProgress = 1.0);
            Future.delayed(const Duration(seconds: 1), () {
              if (!mounted) return;
              _goToNextChallenge();
            });
          } else {
            _goToNextChallenge();
          }
          // 🚀 Prevent rest of function from executing
          return;
        }
        return;
      }

      // 1️⃣ Alignment & size checks
      final yaw = face.headEulerAngleY ?? 0;
      final roll = face.headEulerAngleZ ?? 0;
      final w = face.boundingBox.width.toInt();
      final h = face.boundingBox.height.toInt();

      final isAligned = yaw.abs() <= 10 && roll.abs() <= 10;
      final isCloseEnough = w >= boundingWidth && h >= boundingWidth;

      if (!isAligned || !isCloseEnough || !isFaceInsideBox) {
        // reset timer if running
        if (_timer?.isActive ?? false) resetTimer();
        validFrameCount = 0;

        if (!isCloseEnough) {
          _setUI(faceTooFar: true, faceNotAligned: false);
        } else if (!isAligned) {
          _setUI(faceTooFar: false, faceNotAligned: true);
        }
        return;
      }

      // Face is valid
      _setUI(faceTooFar: false, faceNotAligned: false);

      final imageFile = _convertCameraImage(cameraImage!);

      // Enough valid frames → proceed to recognition or timer
      if (validFrameCount >= framesRequired) {
        if (widget.faceRecogStatus == 2) {
          validateFaceLocally(imageFile, face);
        } else {
          if (!done) startTimer();
        }
        return;
      }

      // Otherwise run spoof check
      final faceRect = Rectangle<int>(
        face.boundingBox.left.toInt(),
        face.boundingBox.top.toInt(),
        face.boundingBox.width.toInt(),
        face.boundingBox.height.toInt(),
      );

      final spoofResult = await tfliteService.detectSpoof(imageFile, faceRect);

      bool isSpoofFrame;
      if (!strictMode) {
        isSpoofFrame = spoofResult.isSpoof;
      } else {
        double threshold = _getDynamicThreshold();
        isSpoofFrame = spoofResult.isSpoof || spoofResult.probability < threshold;
      }

      if (isSpoofFrame) {
        spoofConsecutiveCount++;
        print("⚠️ Spoof frame detected (streak=$spoofConsecutiveCount)");

        if (spoofConsecutiveCount >= 4 && !strictMode) {
          print("🚫 Spoof attempt confirmed → entering strict mode");
          strictMode = true;
        }

        if (spoofConsecutiveCount >= 10 && !requireActiveChallenge) {
          // Pick 2 random turn challenges
          final turnChallenges = [Rulesets.toLeft, Rulesets.toRight]..shuffle();
          _challengeSet = [...turnChallenges.take(1), Rulesets.blink];

          _challengeIndex = 0;
          _currentTest.value = _challengeSet[_challengeIndex]; // update value only
          _startChallengeTutorial(_currentTest.value!);
          return;
        }

        resetTimer();
        validFrameCount = 0;
        return;
      } else {
        print("✅ Real face detected");
        validFrameCount++;
      }
    } catch (e, stack) {
      // Any error → don’t block punch-in
      print("⚠️ Spoof check failed, treating as real: $e");
      print(stack);
      if (!done) startTimer();
    }
  }

  validateFaceLocally(
    img.Image imageFile,
    Face face,
  ) async {
    try {
      if (widget.facePhotoArray != null &&
          widget.facePhotoArray!.isNotEmpty &&
          widget.facePhotoArray!.length == AppColors.faceEmbeddingSize) {
        if (!done) {
          final MlUtils mkClass = MlUtils();
          final cropped = await mkClass.cropCameraImageFace(imageFile, face);
          if (cropped != null) {
            final result = await mkClass.recog(cropped);
            detectionFrameCount++;
            final isMatch = mkClass.compareEmbeddings(result, widget.facePhotoArray!);

            if (isMatch) {
              done = true;
              debugPrint("✅ User face matched for ${widget.displayName}! Capturing photo...");

              // Save raw image
              final raw = Uint8List.fromList(img.encodeJpg(imageFile));
              final dir = (await getApplicationDocumentsDirectory()).path;
              final file = await File('$dir/image.jpg').writeAsBytes(raw);

              // Compress + mark as taken
              final compressed = await testCompressAndGetFile(file);
              if (compressed == null) return;

              final validationError = await _validateCapturedPhoto(File(compressed.path));
              if (validationError != null) {
                customToast(validationError);
                resetTimer();
                return;
              }

              if (mounted) setState(() => pictureTaken = true);

              // Trigger location
              getLocation(croppedImage: compressed);
            }
            if (detectionFrameCount >= 15) {
              done = true;
              showAlertForFaceNotMatching();
            }
          }
        }
        return;
      } else {
        localFaceMatchingFail(imageFile);
      }
    } catch (e) {
      localFaceMatchingFail(imageFile);
    }
  }

  void _setUI({required bool faceTooFar, required bool faceNotAligned}) {
    if (mounted) {
      setState(() {
        this.faceTooFar = faceTooFar;
        this.faceNotAligned = faceNotAligned;
      });
    }
  }

  Future<String?> _validateCapturedPhoto(File imageFile) async {
    try {
      final inputImage = InputImage.fromFilePath(imageFile.path);
      final faces = await _faceDetector.processImage(inputImage);

      if (faces.isEmpty) {
        return "No face detected in photo. Please hold steady and try again.";
      }
      if (faces.length > 1) {
        return "Multiple faces detected. Please ensure only one face is visible.";
      }

      final face = faces.first;
      final double tilt = face.headEulerAngleZ ?? 0;
      final double yaw = face.headEulerAngleY ?? 0;
      final double pitch = face.headEulerAngleX ?? 0;

      if (tilt.abs() > 14) {
        return "Face not aligned. Please look straight at the camera.";
      }
      if (yaw.abs() > 12 || pitch.abs() > 18) {
        return "Looking away. Please look directly into the camera.";
      }

      return null;
    } catch (e) {
      debugPrint('Error validating captured photo: $e');
      return "Could not verify photo quality. Please try again.";
    }
  }

  Future<void> takePicture() async {
    if (faceDetected == null ||
        faceDetected!.boundingBox.width.toInt() < boundingWidth ||
        faceDetected!.boundingBox.height.toInt() < boundingWidth ||
        !isFaceInsideBox) {
      resetTimer();
      return;
    }
    if (_controller != null && !_controller!.value.isInitialized) {
      return;
    }
    try {
      if (cameraImage != null) {
        img.Image? imageFile = _convertYUV420(cameraImage!);
        var img1 = (_cameraLensDirection == CameraLensDirection.front)
            ? imglib.copyRotate(imageFile, angle: 0)
            : imglib.copyRotate(imageFile, angle: 180);
        Uint8List list = Uint8List.fromList(img.encodeJpg(img1));

        // Assuming you have a directory where you want to save the file
        String dir = (await getApplicationDocumentsDirectory()).path;

        // Creating a File instance
        File file = File('$dir/image.jpg');

        // Writing the data from Uint8List to the file
        await file.writeAsBytes(list);

        if (file != null) {
          final XFile? compressedImage = await testCompressAndGetFile(file);
          if (compressedImage == null) return;

          final validationError = await _validateCapturedPhoto(File(compressedImage.path));
          if (validationError != null) {
            customToast(validationError);
            resetTimer();
            return;
          }

          if (mounted) {
            setState(() {
              pictureTaken = true;
            });
          }
          getLocation(
            croppedImage: compressedImage,
          );
        }
      }
    } on CameraException catch (e) {
      debugPrint('Error occurred while taking picture: $e');
      return;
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
                  pictureTaken = false;
                  resetTimer();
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
                      pictureTaken = false;
                      resetTimer();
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
                    pictureTaken = false;
                    resetTimer();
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
        lat = 0.0; // Set your default latitude
        lon = 0.0; // Set your default longitude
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
      ScaffoldMessenger.of(context).showSnackBar(const SnackBar(
        content: Text(
          'Error getting location',
          textAlign: TextAlign.center,
        ),
        duration: Duration(seconds: 10),
      ));
    }
  }

  var address;
  double? lat, lon;
  bool dialogActive = false;

  void showFetchingLocationDialog() {
    showDialog(
      barrierDismissible: false,
      context: context,
      builder: (context) {
        return WillPopScope(
          onWillPop: () async {
            dialogActive = false;
            pictureTaken = false;
            resetTimer();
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
                    pictureTaken = false;
                    resetTimer();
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
                      pictureTaken = false;
                      resetTimer();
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

  bool done = false;
  @override
  Widget build(BuildContext context) {
    double width = MediaQuery.of(context).size.width;
    double height = MediaQuery.of(context).size.height;
    if (_cameras.isEmpty || _controller == null || !_controller!.value.isInitialized) {
      return const Center(
        child: CircularProgressIndicator(color: Colors.white),
      );
    }
    return Scaffold(
      backgroundColor: Colors.black,
      body: Stack(
        children: [
          Center(
            child: CameraPreview(
              _controller!,
              child: _customPaint,
            ),
          ),
          IgnorePointer(
            child: ClipPath(
              clipper: InvertedCircleClipper(),
              child: Container(
                color: const Color.fromRGBO(0, 0, 0, 0.5),
              ),
            ),
          ),
          CustomPaint(
            painter: CircleBorderPainter(isFaceInsideBox),
            size: Size.infinite,
          ),
          if (!_showTutorial && isFaceInsideBox)
            CustomPaint(
              painter: ChallengeArcPainter(
                progress: _challengeProgress, // 0 → 1 based on face turning
                currentChallenge: _currentTest.value,
              ),
              size: Size.infinite,
            ),
          if (_showTutorial)
            Positioned.fill(
              child: ClipPath(
                clipper: InnerCircleClipper(), // clips to the inner circle
                child: BackdropFilter(
                  filter: ImageFilter.blur(sigmaX: 8.0, sigmaY: 8.0),
                  child: Container(
                    // optional tint so GIF pops more (adjust opacity)
                    color: Colors.black.withOpacity(0.25),
                  ),
                ),
              ),
            ),
          if (_showTutorial)
            Positioned(
              left: width / 2 - 125, // subtract half GIF width
              top: height / 2.37 - 125, // subtract half GIF height
              child: Image.asset(
                _currentTest.value == Rulesets.toLeft
                    ? "assets/left_move.gif"
                    : _currentTest.value == Rulesets.toRight
                        ? "assets/right_move.gif"
                        : "assets/blink.gif",
                key: ValueKey(_currentTest.value),
                width: 250,
                height: 250,
                gaplessPlayback: false,
              ),
            ),
          if ((requireActiveChallenge || _showTutorial) && isFaceInsideBox && detectionFrameCount == 0)
            Positioned.fill(
              top: height / 10,
              child: Align(
                alignment: Alignment.topCenter,
                child: ValueListenableBuilder<Rulesets?>(
                  valueListenable: _currentTest,
                  builder: (context, challenge, _) {
                    String text = "";
                    if (challenge == Rulesets.blink) text = "Please blink";
                    if (challenge == Rulesets.toLeft) text = "Turn their face to the left";
                    if (challenge == Rulesets.toRight) text = "Turn their face to the right";

                    return Container(
                      padding: const EdgeInsets.all(12),
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: Text(
                        text,
                        style: setBigTitleStyle(context).copyWith(
                          color: Colors.black,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    );
                  },
                ),
              ),
            ),
          Visibility(
            visible: isFaceInsideBox && _timer != null && _timer!.isActive,
            child: Positioned.fill(
                top: height / 6,
                child: Align(
                  alignment: Alignment.topCenter,
                  child: Container(
                    decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(15)),
                    height: 60,
                    width: 100,
                    child: Center(
                      child: pictureTaken
                          ? Padding(
                              padding: const EdgeInsets.all(8.0),
                              child: Container(
                                decoration: const BoxDecoration(shape: BoxShape.circle, color: Colors.green),
                                child: const Padding(
                                  padding: EdgeInsets.all(8.0),
                                  child: Icon(
                                    Icons.done,
                                    color: Colors.white,
                                  ),
                                ),
                              ),
                            )
                          : const Center(
                              child: CircularProgressIndicator(color: Colors.green),
                            ),
                    ),
                  ),
                )),
          ),
          Positioned.fill(
            top: height / 1.5,
            child: Align(
                alignment: Alignment.topCenter,
                child: Visibility(
                  visible: isFaceInsideBox,
                  child: Container(
                    decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(15)),
                    child: Padding(
                      padding: const EdgeInsets.all(8.0),
                      child: Container(
                        constraints: BoxConstraints(
                          maxWidth: width / 2,
                        ),
                        child: Column(
                          mainAxisSize: MainAxisSize.min,
                          crossAxisAlignment: CrossAxisAlignment.center,
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            const SizedBox(
                              height: 10,
                            ),
                            Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                Text("Face Align", style: setBigTitleStyle(context)),
                                Container(
                                  decoration: BoxDecoration(
                                      shape: BoxShape.circle, color: faceNotAligned ? Colors.red : Colors.green),
                                  child: const Padding(
                                    padding: EdgeInsets.all(4.0),
                                    child: Icon(
                                      Icons.done,
                                      color: Colors.white,
                                    ),
                                  ),
                                ),
                              ],
                            ),
                            const SizedBox(
                              height: 20,
                            ),
                            Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                Text("Face In Range", style: setBigTitleStyle(context)),
                                Container(
                                  decoration: BoxDecoration(
                                      shape: BoxShape.circle, color: faceTooFar ? Colors.red : Colors.green),
                                  child: const Padding(
                                    padding: EdgeInsets.all(4.0),
                                    child: Icon(
                                      Icons.done,
                                      color: Colors.white,
                                    ),
                                  ),
                                ),
                              ],
                            ),
                            const SizedBox(
                              height: 10,
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),
                )),
          ),
          Positioned.fill(
            top: height / 7,
            child: Align(
              alignment: Alignment.topCenter,
              child: Visibility(
                  visible: faceTooFar && isFaceInsideBox,
                  child: DefaultTextStyle(
                    style: setBigTitleStyle(context).copyWith(color: Colors.white, fontWeight: FontWeight.bold),
                    child: AnimatedTextKit(
                      repeatForever: true,
                      animatedTexts: [
                        FadeAnimatedText("Please move closer to the camera", duration: const Duration(seconds: 1)),
                      ],
                    ),
                  )),
            ),
          ),
          Positioned(
            bottom: 0,
            child: Container(
              height: 0.1 * height,
              width: width,
              color: !isFaceInsideBox
                  ? Colors.black
                  : detectionFrameCount > 0
                      ? Colors.blue // Verifying user
                      : (validFrameCount > 0 || spoofConsecutiveCount > 0)
                          ? Colors.orange // Checking liveness
                          : _timer != null && _timer!.isActive && isFaceInsideBox
                              ? Colors.green // Hold steady
                              : Colors.black, // Default
              child: Center(
                child: ValueListenableBuilder<Rulesets?>(
                  valueListenable: _currentTest,
                  builder: (context, challenge, _) {
                    String text;
                    if (!isFaceInsideBox) {
                      text = "Align face in Circular Region";
                    } else if (detectionFrameCount > 0) {
                      text = "Verifying User...";
                    } else if (requireActiveChallenge && challenge != null) {
                      // Challenge messages
                      if (challenge == Rulesets.blink)
                        text = "Please blink 👀";
                      else if (challenge == Rulesets.toLeft)
                        text = "Turn LEFT ⬅️";
                      else if (challenge == Rulesets.toRight)
                        text = "Turn RIGHT ➡️";
                      else
                        text = "";
                    } else if (validFrameCount > 0 || spoofConsecutiveCount > 0) {
                      text = "Checking...";
                    } else if (isFaceInsideBox) {
                      text = _timer != null && _timer!.isActive ? "Hold Steady" : "Bring your face closer";
                    } else {
                      text = "Align face in Circular Region";
                    }

                    return Text(
                      text,
                      textAlign: TextAlign.center,
                      style: setBiggerTitleStyle(context).copyWith(color: Colors.white, fontWeight: FontWeight.bold),
                    );
                  },
                ),
              ),
            ),
          ),
          Visibility(
            visible: loading || detectionFrameCount > 0,
            child: Positioned.fill(
                top: height / 6,
                child: Align(
                  alignment: Alignment.topCenter,
                  child: Container(
                    decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(15)),
                    height: 60,
                    width: 100,
                    child: const Center(
                      child: Center(
                        child: CircularProgressIndicator(),
                      ),
                    ),
                  ),
                )),
          )
        ],
      ),
    );
  }

  @override
  void dispose() {
    try {
      _timer?.cancel();
      clearTempFiles();
      _stopLiveFeed();
    } catch (e) {
      debugPrint(e.toString());
    }
    super.dispose();
  }

  Future<void> clearTempFiles() async {
    try {
      final tempDir = await getTemporaryDirectory();
      if (await tempDir.exists()) {
        for (var file in tempDir.listSync()) {
          try {
            if (file is File) {
              await file.delete();
            }
          } catch (e) {
            debugPrint("[SYNC] Failed to delete temp file: $e");
          }
        }
      }
      debugPrint("[SYNC] Cleared all temp files");
    } catch (e) {
      debugPrint("[SYNC] Error clearing temp files: $e");
    }
  }

  Future _stopLiveFeed() async {
    await _controller?.stopImageStream();
    await _controller?.dispose();
    await _faceDetector.close();
    _controller = null;
  }

  static Future<CameraDescription> getCamera(CameraLensDirection cameraLensDirection) async {
    return await availableCameras().then((List<CameraDescription> cameras) => cameras
        .firstWhere((CameraDescription cameraDescription) => cameraDescription.lensDirection == cameraLensDirection));
  }

  void _initialize() async {
    if (_cameras.isEmpty) {
      _cameras = await availableCameras();
    }
    await _startLiveFeed();
  }

  CameraLensDirection _cameraLensDirection = CameraLensDirection.back;

  Future _startLiveFeed() async {
    description = await getCamera(_cameraLensDirection);

    _controller = CameraController(
      description!,
      // Set to ResolutionPreset.high. Do NOT set it to ResolutionPreset.max because for some phones does NOT work.
      ResolutionPreset.high,
      enableAudio: false,
      imageFormatGroup: Platform.isAndroid ? ImageFormatGroup.nv21 : ImageFormatGroup.bgra8888,
    );
    _controller?.initialize().then((_) {
      if (!mounted) {
        return;
      }
      _controller?.startImageStream(_processCameraImage);
      setState(() {});
    });
  }

  void _processCameraImage(CameraImage image) {
    cameraImage = image;
    final inputImage = _inputImageFromCameraImage(image);
    if (inputImage == null) return;
    _processImage(inputImage);
  }

  final bool _canProcess = true;
  bool _isBusy = false;
  CustomPaint? _customPaint;

  final FaceDetector _faceDetector = FaceDetector(
    options: FaceDetectorOptions(
      performanceMode: FaceDetectorMode.accurate,
      enableClassification: true,
      enableContours: true,
      enableLandmarks: true,
      minFaceSize: 1.0,
    ),
  );

  Future<void> _processImage(InputImage inputImage) async {
    if (!_canProcess || _isBusy) return;
    _isBusy = true;

    final faces = await _faceDetector.processImage(inputImage);
    if (faces.isNotEmpty) {
      Face? largestFace = faces.reduce((a, b) {
        double areaA = a.boundingBox.width * a.boundingBox.height;
        double areaB = b.boundingBox.width * b.boundingBox.height;
        return areaA > areaB ? a : b;
      });
      detectFaceForCapture(largestFace);
    } else {
      validFrameCount = 0;
      detectionFrameCount = 0;
      isFaceInsideBox = false;
    }
    if (inputImage.metadata?.size != null && inputImage.metadata?.rotation != null) {
      final painter = FaceDetectorPainter(
        faces,
        inputImage.metadata!.size,
        inputImage.metadata!.rotation,
        _cameraLensDirection,
      );
      _customPaint = CustomPaint(painter: painter);
    }
    _isBusy = false;
    if (mounted) setState(() {});
  }

  final _orientations = {
    DeviceOrientation.portraitUp: 0,
    DeviceOrientation.landscapeLeft: 90,
    DeviceOrientation.portraitDown: 180,
    DeviceOrientation.landscapeRight: 270,
  };

  InputImage? _inputImageFromCameraImage(CameraImage image) {
    if (_controller == null) return null;

    // get image rotation
    // it is used in android to convert the InputImage from Dart to Java: https://github.com/flutter-ml/google_ml_kit_flutter/blob/master/packages/google_mlkit_commons/android/src/main/java/com/google_mlkit_commons/InputImageConverter.java
    // `rotation` is not used in iOS to convert the InputImage from Dart to Obj-C: https://github.com/flutter-ml/google_ml_kit_flutter/blob/master/packages/google_mlkit_commons/ios/Classes/MLKVisionImage%2BFlutterPlugin.m
    // in both platforms `rotation` and `camera.lensDirection` can be used to compensate `x` and `y` coordinates on a canvas: https://github.com/flutter-ml/google_ml_kit_flutter/blob/master/packages/example/lib/vision_detector_views/painters/coordinates_translator.dart
    final camera = description!;
    final sensorOrientation = camera.sensorOrientation;
    // debugP(
    //     'lensDirection: ${camera.lensDirection}, sensorOrientation: $sensorOrientation, ${_controller?.value.deviceOrientation} ${_controller?.value.lockedCaptureOrientation} ${_controller?.value.isCaptureOrientationLocked}');
    InputImageRotation? rotation;
    if (Platform.isIOS) {
      rotation = InputImageRotationValue.fromRawValue(sensorOrientation);
    } else if (Platform.isAndroid) {
      var rotationCompensation = _orientations[_controller!.value.deviceOrientation];
      if (rotationCompensation == null) return null;
      if (camera.lensDirection == CameraLensDirection.front) {
        // front-facing
        rotationCompensation = (sensorOrientation + rotationCompensation) % 360;
      } else {
        // back-facing
        rotationCompensation = (sensorOrientation - rotationCompensation + 360) % 360;
      }
      rotation = InputImageRotationValue.fromRawValue(rotationCompensation);
      // debugPrint('rotationCompensation: $rotationCompensation');
    }
    if (rotation == null) return null;
    // debugPrint('final rotation: $rotation');

    // get image format
    final format = InputImageFormatValue.fromRawValue(image.format.raw);
    // validate format depending on platform
    // only supported formats:
    // * nv21 for Android
    // * bgra8888 for iOS
    if (format == null ||
        (Platform.isAndroid && format != InputImageFormat.nv21) ||
        (Platform.isIOS && format != InputImageFormat.bgra8888)) return null;

    // since format is constraint to nv21 or bgra8888, both only have one plane
    if (image.planes.length != 1) return null;
    final plane = image.planes.first;

    // compose InputImage using bytes
    return InputImage.fromBytes(
      bytes: plane.bytes,
      metadata: InputImageMetadata(
        size: Size(image.width.toDouble(), image.height.toDouble()),
        rotation: rotation, // used only in Android
        format: format, // used only in iOS
        bytesPerRow: plane.bytesPerRow, // used only in iOS
      ),
    );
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

  imglib.Image _convertYUV420(CameraImage image) {
    final width = image.width.toInt();
    final height = image.height.toInt();
    Uint8List yuv420sp = image.planes[0].bytes;

    // Initial conversion from NV21 to RGB
    final outImg = imglib.Image(width: height, height: width); // Note the swapped dimensions
    final int frameSize = width * height;

    for (int j = 0, yp = 0; j < height; j++) {
      int uvp = frameSize + (j >> 1) * width, u = 0, v = 0;
      for (int i = 0; i < width; i++, yp++) {
        int y = (0xff & yuv420sp[yp]) - 16;
        if (y < 0) y = 0;
        if ((i & 1) == 0) {
          v = (0xff & yuv420sp[uvp++]) - 128;
          u = (0xff & yuv420sp[uvp++]) - 128;
        }
        int y1192 = 1192 * y;
        int r = (y1192 + 1634 * v);
        int g = (y1192 - 833 * v - 400 * u);
        int b = (y1192 + 2066 * u);

        if (r < 0) {
          r = 0;
        } else if (r > 262143) r = 262143;
        if (g < 0) {
          g = 0;
        } else if (g > 262143) g = 262143;
        if (b < 0) {
          b = 0;
        } else if (b > 262143) b = 262143;

        outImg.setPixelRgba(
            j, width - i - 1, ((r << 6) & 0xff0000) >> 16, ((g >> 2) & 0xff00) >> 8, (b >> 10) & 0xff, 255);
      }
    }
    img.Image flippedImage = img.flipHorizontal(outImg);
    return flippedImage;
    // Rotate the image by 90 degrees (or 270 degrees if needed)
    // return imglib.copyRotate(outImg, -90); // Use -90 for a 270 degrees rotation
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

class FaceDetectorPainter extends CustomPainter {
  final int boundingWidth = 90;

  FaceDetectorPainter(
    this.faces,
    this.imageSize,
    this.rotation,
    this.cameraLensDirection,
  );

  final List<Face> faces;
  final Size imageSize;
  final InputImageRotation rotation;
  final CameraLensDirection cameraLensDirection;

  @override
  void paint(Canvas canvas, Size size) {
    if (faces.isNotEmpty) {
      Face? face = faces.reduce((a, b) {
        double areaA = a.boundingBox.width * a.boundingBox.height;
        double areaB = b.boundingBox.width * b.boundingBox.height;
        return areaA > areaB ? a : b;
      });
      final left = translateX(
        face.boundingBox.left,
        size,
        imageSize,
        rotation,
        cameraLensDirection,
      );
      final top = translateY(
        face.boundingBox.top,
        size,
        imageSize,
        rotation,
        cameraLensDirection,
      );
      final right = translateX(
        face.boundingBox.right,
        size,
        imageSize,
        rotation,
        cameraLensDirection,
      );
      final bottom = translateY(
        face.boundingBox.bottom,
        size,
        imageSize,
        rotation,
        cameraLensDirection,
      );
      // Paint paint;
      //
      // if (face.boundingBox.width.toInt() < boundingWidth || face.boundingBox.height.toInt() < boundingWidth) {
      //   paint = Paint()
      //     ..style = PaintingStyle.stroke
      //     ..strokeWidth = 3.0
      //     ..color = Colors.red;
      // } else {
      //   paint = Paint()
      //     ..style = PaintingStyle.stroke
      //     ..strokeWidth = 3.0
      //     ..color = Colors.green;
      // }
      // canvas.drawRRect(
      //   RRect.fromLTRBR(left, top, right, bottom, Radius.circular(30)),
      //   paint,
      // );

      Rect hardCodedBox = Rect.fromLTRB(0, size.height / 13, size.width, size.height / 1.3);
      if (face.boundingBox.width.toInt() > 50 && face.boundingBox.height.toInt() > 50) {
        isFaceInsideBox = hardCodedBox.contains(Offset(left, top)) && hardCodedBox.contains(Offset(right, bottom));
      } else {
        isFaceInsideBox = false;
      }
      // debugPrint(face.boundingBox.width.toInt().toString());
    } else {
      isFaceInsideBox = false;
    }
    // canvas.drawRRect(
    //   RRect.fromLTRBR(size.width, size.height / 13, 0, size.height / 1.3, Radius.circular(180)),
    //   Paint()
    //     ..style = PaintingStyle.stroke
    //     ..strokeWidth = 4.0
    //     ..color = Colors.black,
    // );
  }

  @override
  bool shouldRepaint(FaceDetectorPainter oldDelegate) {
    return oldDelegate.imageSize != imageSize || oldDelegate.faces != faces;
  }
}

double translateX(
  double x,
  Size canvasSize,
  Size imageSize,
  InputImageRotation rotation,
  CameraLensDirection cameraLensDirection,
) {
  switch (rotation) {
    case InputImageRotation.rotation90deg:
      return x * canvasSize.width / (Platform.isIOS ? imageSize.width : imageSize.height);
    case InputImageRotation.rotation270deg:
      return canvasSize.width - x * canvasSize.width / (Platform.isIOS ? imageSize.width : imageSize.height);
    case InputImageRotation.rotation0deg:
    case InputImageRotation.rotation180deg:
      switch (cameraLensDirection) {
        case CameraLensDirection.back:
          return x * canvasSize.width / imageSize.width;
        default:
          return canvasSize.width - x * canvasSize.width / imageSize.width;
      }
  }
}

double translateY(
  double y,
  Size canvasSize,
  Size imageSize,
  InputImageRotation rotation,
  CameraLensDirection cameraLensDirection,
) {
  switch (rotation) {
    case InputImageRotation.rotation90deg:
    case InputImageRotation.rotation270deg:
      return y * canvasSize.height / (Platform.isIOS ? imageSize.height : imageSize.width);
    case InputImageRotation.rotation0deg:
    case InputImageRotation.rotation180deg:
      return y * canvasSize.height / imageSize.height;
  }
}

class CircleBorderPainter extends CustomPainter {
  final bool isFaceInsideBox;

  CircleBorderPainter(this.isFaceInsideBox);

  @override
  void paint(Canvas canvas, Size size) {
    final Paint paint = Paint()
      ..color = isFaceInsideBox ? Colors.green : Colors.white
      ..style = PaintingStyle.stroke
      ..strokeWidth = 9.0;

    final double radius = size.width * 0.46;
    final Offset center = Offset(size.width / 2, size.height / 2.37);

    canvas.drawCircle(center, radius, paint);
  }

  @override
  bool shouldRepaint(CustomPainter oldDelegate) => true;
}

class InnerCircleClipper extends CustomClipper<Path> {
  @override
  Path getClip(Size size) {
    final Offset center = Offset(size.width / 2, size.height / 2.37);
    final double radius = size.width * 0.46;
    return Path()..addOval(Rect.fromCircle(center: center, radius: radius));
  }

  @override
  bool shouldReclip(CustomClipper<Path> oldClipper) => false;
}

class ChallengeArcPainter extends CustomPainter {
  final double progress; // 0.0 → 1.0
  final Rulesets? currentChallenge;

  ChallengeArcPainter({
    required this.progress,
    required this.currentChallenge,
  });

  @override
  void paint(Canvas canvas, Size size) {
    final Offset center = Offset(size.width / 2, size.height / 2.37);
    final double radius = size.width * 0.35;

    // Base arc (grey track)
    final basePaint = Paint()
      ..color = Colors.grey.shade100
      ..strokeWidth = 6
      ..style = PaintingStyle.stroke
      ..strokeCap = StrokeCap.round;

    // Arc angle length (about 60 degrees segment)
    const double arcLength = pi / 2;

    // Where to draw arc
    double baseAngle;
    if (currentChallenge == Rulesets.toLeft) {
      baseAngle = pi; // left center
    } else if (currentChallenge == Rulesets.toRight) {
      baseAngle = 0; // right center
    } else {
      return; // only draw for left/right challenges
    }

    // Draw grey background arc
    canvas.drawArc(
      Rect.fromCircle(center: center, radius: radius),
      baseAngle - arcLength / 2,
      arcLength,
      false,
      basePaint,
    );

    // Progress arc color → orange until complete, then green
    final progressPaint = Paint()
      ..color = Colors.green.shade600
      ..strokeWidth = 8
      ..style = PaintingStyle.stroke
      ..strokeCap = StrokeCap.round;

    // Fill from center
    double sweep = arcLength * progress;
    double halfSweep = sweep / 2;

    if (progress > 0) {
      canvas.drawArc(
        Rect.fromCircle(center: center, radius: radius),
        baseAngle - halfSweep,
        sweep,
        false,
        progressPaint,
      );
    }

    // Icon logic
    final bool isComplete = progress >= 1.0;
    final IconData icon =
        isComplete ? Icons.check : (currentChallenge == Rulesets.toLeft ? Icons.arrow_back : Icons.arrow_forward);

    // Position for icon at arc center
    final arrowX = center.dx + radius * cos(baseAngle);
    final arrowY = center.dy + radius * sin(baseAngle);

    // Circle background for icon
    final Paint circlePaint = Paint()..color = isComplete ? Colors.green : Colors.white;

    canvas.drawCircle(Offset(arrowX, arrowY), 18, circlePaint);

    // Draw icon
    final tp = TextPainter(
      text: TextSpan(
        text: String.fromCharCode(icon.codePoint),
        style: TextStyle(
          fontSize: 26,
          fontFamily: icon.fontFamily,
          package: icon.fontPackage,
          color: Colors.black,
        ),
      ),
      textDirection: TextDirection.ltr,
    )..layout();

    tp.paint(
      canvas,
      Offset(arrowX - tp.width / 2, arrowY - tp.height / 2),
    );
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => true;
}

class InvertedCircleClipper extends CustomClipper<Path> {
  @override
  Path getClip(Size size) {
    return Path()
      ..addOval(Rect.fromCircle(center: Offset(size.width / 2, size.height / 2.37), radius: size.width * 0.46))
      ..addRect(Rect.fromLTWH(0.0, 0.0, size.width, size.height))
      ..fillType = PathFillType.evenOdd;
  }

  @override
  bool shouldReclip(CustomClipper<Path> oldClipper) => false;
}
