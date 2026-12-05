// ignore_for_file: unnecessary_null_comparison
import 'dart:async';
import 'dart:convert';
import 'dart:io';
import 'dart:math';

import 'package:animated_text_kit/animated_text_kit.dart';
import 'package:camera/camera.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_image_compress/flutter_image_compress.dart';
import 'package:google_mlkit_face_detection/google_mlkit_face_detection.dart';
import 'package:hrms/base/app_colors.dart';
import 'package:hrms/base/common_methods.dart';
import 'package:hrms/base/req_constants.dart';
import 'package:hrms/responsive_ui/responsive_ui.dart';
import 'package:hrms/screens/misc/tf_lite.dart';
import 'package:http/http.dart' as http;
import 'package:http_parser/http_parser.dart';
import 'package:image/image.dart' as img;
import 'package:path_provider/path_provider.dart';
import 'package:provider/provider.dart';
import 'package:shared_preferences/shared_preferences.dart';

bool isFaceInsideBox = false;

class FaceVerificationScreen extends StatefulWidget {
  final String? userId;
  const FaceVerificationScreen({super.key, this.userId});
  @override
  State<FaceVerificationScreen> createState() => _FaceVerificationScreenState();
}

class _FaceVerificationScreenState extends State<FaceVerificationScreen> {
  CameraImage? cameraStreamImage;
  bool pictureTaken = false;
  bool permissionAlert = false,
      faceNotAligned = false,
      faceTooFar = false,
      faceLookingAway = false,
      multipleFacesDetected = false;
  static List<CameraDescription> _cameras = [];
  CameraController? _controller;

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
        cameraStreamImage == null ||
        faceDetected!.boundingBox.width.toInt() < boundingWidth ||
        faceDetected!.boundingBox.height.toInt() < boundingWidth ||
        !isFaceInsideBox) {
      resetTimer();
      return;
    }
    if (!_controller!.value.isInitialized) {
      return;
    }
    try {
      final currentImage = cameraStreamImage;
      if (currentImage == null || _isDisposing) {
        resetTimer();
        return;
      }
      img.Image? imageFile = _convertYUV420(currentImage);
      if (cameraDirection.lensDirection == CameraLensDirection.back) {
        imageFile = img.flipHorizontal(img.flipVertical(imageFile));
        imageFile = img.flipHorizontal(imageFile);
      }
      final boundingBox = faceDetected!.boundingBox;

      const padding = 200.0;
      final x = max(0, (boundingBox.left - padding).round());
      final y = max(0, (boundingBox.top - padding).round());
      final w = min(imageFile.width - x, (boundingBox.width + padding * 2).round());
      final h = min(imageFile.height - y, (boundingBox.height + padding * 2).round());

      img.Image? croppedImage = img.copyCrop(
        imageFile,
        x: x.round(),
        y: y.round(),
        width: w.round(),
        height: h.round(),
      );

      Uint8List list = Uint8List.fromList(img.encodeJpg(croppedImage));

      // Assuming you have a directory where you want to save the file
      String dir = (await getApplicationDocumentsDirectory()).path;

      // Creating a File instance
      File file = File('$dir/image.jpg');

      // Writing the data from Uint8List to the file
      await file.writeAsBytes(list);

      if (file != null) {
        final XFile? compressedImage = await testCompressAndGetFile(file);
        print("image convert");
        File? finalImage = File(compressedImage!.path);

        final validationError = await _validateCapturedPhoto(finalImage);
        if (validationError != null) {
          customToast(validationError);
          resetTimer();
          return;
        }

        int fileSizeInBytes = finalImage.lengthSync();
        double fileSizeInMB = fileSizeInBytes / 1048576; // 1024 * 1024 = 1048576

        print('File Size in Megabytes: $fileSizeInMB MB');

        setState(() {
          pictureTaken = true;
        });
        await showDialog(
          context: context,
          builder: (context) {
            return WillPopScope(
              onWillPop: () async {
                Navigator.pop(context);
                Future.delayed(
                  const Duration(seconds: 1),
                  () {
                    setState(() {
                      pictureTaken = false;
                      resetTimer();
                    });
                  },
                );
                return true;
              },
              child: _MyAlertDialog(
                onConfirmPressed: () async {
                  await getFaceEmbedding(faceImage: finalImage);
                },
                onCancelPressed: () {
                  Navigator.pop(context);
                  Future.delayed(
                    const Duration(seconds: 1),
                    () {
                      setState(() {
                        pictureTaken = false;
                        resetTimer();
                      });
                    },
                  );
                },
                photo: finalImage,
              ),
            );
          },
        );
      }
    } on CameraException catch (e) {
      debugPrint('Error occurred while taking picture: $e');
      return;
    }
  }

  Future<void> getFaceEmbedding({required File faceImage}) async {
    try {
      final faceEmbeddings = await MlUtils().processEmployeeFromFile(faceImage);

      if (faceEmbeddings != null &&
          faceEmbeddings.isNotEmpty &&
          faceEmbeddings.length == AppColors.faceEmbeddingSize &&
          !faceEmbeddings.every((e) => e == 0.0)) {
        await uploadFaceData(face: faceImage, newEmbedding: faceEmbeddings);
      } else {
        Navigator.pop(context);
        customToast("Unable to process image, Please try again");
        Future.delayed(
          const Duration(seconds: 1),
          () {
            setState(() {
              pictureTaken = false;
              resetTimer();
            });
          },
        );
      }
    } catch (e) {
      Navigator.pop(context);
      customToast("Unable to process image, Please try again");
      Future.delayed(
        const Duration(seconds: 1),
        () {
          setState(() {
            pictureTaken = false;
            resetTimer();
          });
        },
      );
    }
  }

  Future<void> uploadFaceData({required File face, required List<double> newEmbedding}) async {
    try {
      String userId;
      if (widget.userId != null) {
        userId = widget.userId!;
      } else {
        SharedPreferences prefs = await SharedPreferences.getInstance();
        userId = prefs.getString('userid')!;
      }
      String url = AppColors.baseURL + 'empJoining/v1/updateUserFaces';
      String faceArray = newEmbedding.map((e) => e.toString()).join(', ');

      var request = http.MultipartRequest('POST', Uri.parse(url));
      request.fields[paramUserMasterId] = userId;

      request.files.add(await http.MultipartFile.fromPath(
        'userFaces',
        face.path,
        contentType: MediaType('image', 'jpeg'),
      ));
      String? authToken = await getAuthToken();
      request.headers['Authorization'] = 'Bearer $authToken';
      request.fields['facePhotoArray'] = faceArray;

      var resp = await request.send();

      if (resp.statusCode == 200) {
        var responseMessage = await resp.stream.bytesToString();
        var jsonResponse = json.decode(responseMessage);
        var status = jsonResponse['status'];
        if (status == 200) {
          if (widget.userId == null) {
            await FaceStorage.saveEmbedding(newEmbedding);
          }
          var message = jsonResponse['message'];
          customToast(message.toString());
          Navigator.pop(context);
          Future.delayed(
            const Duration(milliseconds: 500),
            () {
              Navigator.pop(context, true);
            },
          );
        } else {
          Navigator.pop(context);
          ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text("Error occurred, Try Again")));
          Future.delayed(
            const Duration(seconds: 1),
            () {
              setState(() {
                pictureTaken = false;
                resetTimer();
              });
            },
          );
        }
      } else {
        Navigator.pop(context);
        Future.delayed(
          const Duration(seconds: 1),
          () {
            setState(() {
              pictureTaken = false;
              resetTimer();
            });
          },
        );
      }
    } catch (e) {
      Navigator.pop(context);
      debugPrint(e.toString());
      ScaffoldMessenger.of(context).showSnackBar(SnackBar(
        content: Text("$e"),
        duration: const Duration(seconds: 1),
      ));
      Future.delayed(
        const Duration(seconds: 1),
        () {
          setState(() {
            pictureTaken = false;
            resetTimer();
          });
        },
      );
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
      quality: 60,
    );

    return result;
  }

  late final TFLiteService tfliteService;

  Future<void> loadModel() async {
    tfliteService = Provider.of<TFLiteService>(context, listen: false);
    await tfliteService.loadModel();
  }

  @override
  void initState() {
    super.initState();
    isFaceInsideBox = false;
    _initialize();
  }

  Face? faceDetected;
  final int boundingWidth = 90;

  void detectFaceForCapture(Face face, List<Face> faces) async {
    if (pictureTaken) return;
    // Multi-face validation
    final bool isMultipleFacesDetected = faces.length > 1;

    // Size checks
    final bool isFaceTooFar =
        face.boundingBox.width.toInt() < boundingWidth || face.boundingBox.height.toInt() < boundingWidth;

    // Pose checks
    final double tilt = face.headEulerAngleZ ?? 0;
    final double yaw = face.headEulerAngleY ?? 0;
    final double pitch = face.headEulerAngleX ?? 0;

    final bool isFaceTilted = tilt.abs() > 10;
    final bool isLookingLeftOrRight = yaw.abs() > 10;
    final bool isLookingUpOrDown = pitch.abs() > 15;

    final bool hasBadPose = isFaceTooFar ||
        isFaceTilted ||
        isLookingLeftOrRight ||
        isLookingUpOrDown ||
        !isFaceInsideBox ||
        isMultipleFacesDetected;

    if (hasBadPose) {
      if (_timer != null && _timer!.isActive) resetTimer();

      if (mounted) {
        setState(() {
          faceTooFar = isFaceTooFar;
          faceNotAligned = isFaceTilted;
          faceLookingAway = isLookingLeftOrRight || isLookingUpOrDown;
          multipleFacesDetected = isMultipleFacesDetected;
        });
      }
      return;
    }

    final currentImage = cameraStreamImage;
    if (currentImage == null || _isDisposing) return;
    img.Image? imageFile = _convertYUV420(currentImage);
    if (cameraDirection.lensDirection == CameraLensDirection.back) {
      imageFile = img.flipVertical(imageFile);
      imageFile = img.flipHorizontal(imageFile);
    }
    // Passed all checks
    if (mounted) {
      setState(() {
        faceTooFar = false;
        faceNotAligned = false;
        faceLookingAway = false;
        multipleFacesDetected = false;
      });
    }

    bool spoofDetected = false;

    try {
      // Prepare face rectangle
      final faceRect = Rectangle<int>(
        face.boundingBox.left.toInt(),
        face.boundingBox.top.toInt(),
        face.boundingBox.width.toInt(),
        face.boundingBox.height.toInt(),
      );

      final spoofResult = await tfliteService.detectSpoof(imageFile, faceRect);

      if (spoofResult.isSpoof) {
        print("⚠️ Spoof detected!");
        spoofDetected = true;
      } else {
        print("✅ Real face detected");
      }
    } catch (e, s) {
      print("⚠️ Spoof check failed — treating as real. Error: $e");
      print(s);
    }

    // If spoof detected → block
    if (spoofDetected) {
      resetTimer();
      return;
    }

    if (!done) {
      done = true;
      startTimer();
    }
  }

  int initialValue = 3;
  int timerSec = 3;

  Timer? _timer;
  bool done = false;

  void startTimer() {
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

  void resetTimer() {
    _timer?.cancel();
    done = false;
    timerSec = initialValue;
  }

  @override
  Widget build(BuildContext context) {
    double width = MediaQuery.of(context).size.width;
    double height = MediaQuery.of(context).size.height;
    List<Widget> stackList = [];
    if (_cameras.isEmpty) return Container();
    if (_controller == null) return Container();
    if (_controller?.value.isInitialized == false) return Container();

    stackList.add(
      Center(
        child: CameraPreview(
          _controller!,
          child: _customPaint,
        ),
      ),
    );

    stackList.add(IgnorePointer(
      child: ClipPath(
        clipper: InvertedCircleClipper(),
        child: Container(
          color: const Color.fromRGBO(0, 0, 0, 0.5),
        ),
      ),
    ));

    stackList.add(
      CustomPaint(
        painter: CircleBorderPainter(isFaceInsideBox),
        size: Size.infinite,
      ),
    );

    stackList.add(Visibility(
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
    ));

    stackList.add(Positioned.fill(
      top: height / 1.55,
      child: Align(
          alignment: Alignment.topCenter,
          child: Visibility(
            visible: isFaceInsideBox,
            child: Container(
              decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(15)),
              child: Padding(
                padding: const EdgeInsets.all(8.0),
                child: Container(
                  constraints: BoxConstraints(maxWidth: width / 2, maxHeight: 150),
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    crossAxisAlignment: CrossAxisAlignment.center,
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Expanded(
                        child: Row(
                          children: [
                            Container(
                              decoration: BoxDecoration(
                                  shape: BoxShape.circle, color: faceNotAligned ? Colors.red : Colors.green.shade800),
                              child: const Padding(
                                padding: EdgeInsets.all(4.0),
                                child: Icon(
                                  Icons.done,
                                  color: Colors.white,
                                ),
                              ),
                            ),
                            const SizedBox(
                              width: 10,
                            ),
                            Text("Face Align",
                                style: setBigTitleStyle(context).copyWith(
                                    color: faceNotAligned ? Colors.red : Colors.green.shade800,
                                    fontWeight: FontWeight.bold)),
                          ],
                        ),
                      ),
                      const SizedBox(
                        height: 5,
                      ),
                      Expanded(
                        child: Row(
                          children: [
                            Container(
                              decoration: BoxDecoration(
                                  shape: BoxShape.circle, color: faceTooFar ? Colors.red : Colors.green.shade800),
                              child: const Padding(
                                padding: EdgeInsets.all(4.0),
                                child: Icon(
                                  Icons.done,
                                  color: Colors.white,
                                ),
                              ),
                            ),
                            const SizedBox(
                              width: 10,
                            ),
                            Text("Face In Range",
                                style: setBigTitleStyle(context).copyWith(
                                    color: faceTooFar ? Colors.red : Colors.green.shade800,
                                    fontWeight: FontWeight.bold)),
                          ],
                        ),
                      ),
                      const SizedBox(height: 5),
                      Expanded(
                        child: Row(
                          children: [
                            Container(
                              decoration: BoxDecoration(
                                  shape: BoxShape.circle, color: faceLookingAway ? Colors.red : Colors.green.shade800),
                              child: const Padding(
                                padding: EdgeInsets.all(4.0),
                                child: Icon(
                                  Icons.done,
                                  color: Colors.white,
                                ),
                              ),
                            ),
                            const SizedBox(width: 10),
                            Text("Looking Straight",
                                style: setBigTitleStyle(context).copyWith(
                                    color: faceLookingAway ? Colors.red : Colors.green.shade800,
                                    fontWeight: FontWeight.bold)),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          )),
    ));

    stackList.add(
      Positioned(
        bottom: 0,
        child: Container(
          color: Colors.white,
          height: 0.1 * height,
          width: width,
          child: Center(
            child: Text(
              isFaceInsideBox
                  ? (multipleFacesDetected
                      ? "Multiple faces detected"
                      : (faceNotAligned
                          ? "Align face straight"
                          : (!faceTooFar ? "Hold Steady.." : "Bring your face closer")))
                  : "Align face in Circular Region",
              style: setBigTitleStyle(context).copyWith(
                fontWeight: FontWeight.bold,
                color: isFaceInsideBox
                    ? (multipleFacesDetected
                        ? Colors.red
                        : (faceNotAligned ? Colors.red : (!faceTooFar ? Colors.green : Colors.amber)))
                    : Colors.black,
              ),
            ),
          ),
        ),
      ),
    );

    stackList.add(Positioned.fill(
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
    ));
    return Scaffold(
      body: Container(
        margin: const EdgeInsets.only(top: 0),
        color: Colors.black,
        child: Stack(
          children: stackList,
        ),
      ),
    );
  }

  bool _isDisposing = false;

  @override
  void dispose() {
    _isDisposing = true;
    _canProcess = false;
    _timer?.cancel();
    cameraStreamImage = null;
    // Fire-and-forget: _safeCleanup handles the sequential async teardown.
    // We null _controller immediately so no Dart code can use it after dispose.
    final controller = _controller;
    _controller = null;
    _safeCleanup(controller);
    super.dispose();
  }

  /// Sequential cleanup that ensures the native CameraBackground handler thread
  /// has fully drained pending onImageAvailable callbacks before the controller
  /// is disposed and its ImageReader surfaces are abandoned.
  Future<void> _safeCleanup(CameraController? controller) async {
    // Step 1: Stop the image stream so no new frames are queued.
    if (controller != null) {
      try {
        if (controller.value.isStreamingImages) {
          await controller.stopImageStream();
        }
      } catch (e) {
        debugPrint('Error stopping image stream: $e');
      }

      // Step 2: Wait for the native CameraBackground handler thread to finish
      // processing any pending onImageAvailable callbacks. Without this delay,
      // controller.dispose() abandons the ImageReader surfaces while the native
      // thread is still reading from them (via unpackPlane), causing SIGSEGV.
      await Future.delayed(const Duration(milliseconds: 500));

      // Step 3: Now safe to dispose — native callbacks have drained.
      try {
        await controller.dispose();
      } catch (e) {
        debugPrint('Error disposing camera: $e');
      }
    }

    // Step 4: Close face detector after camera is fully disposed.
    try {
      _faceDetector.close();
    } catch (e) {
      debugPrint('Error closing face detector: $e');
    }
  }

  late CameraDescription cameraDirection;
  void _initialize() async {
    await loadModel();
    if (_cameras.isEmpty) {
      _cameras = await availableCameras();
    }
    cameraDirection = _cameras[1];
    if (widget.userId != null) {
      cameraDirection = await getCamera(_cameraLensDirection);
    }
    _startLiveFeed();
  }

  CameraLensDirection _cameraLensDirection = CameraLensDirection.back;
  static Future<CameraDescription> getCamera(CameraLensDirection cameraLensDirection) async {
    return await availableCameras().then((List<CameraDescription> cameras) => cameras
        .firstWhere((CameraDescription cameraDescription) => cameraDescription.lensDirection == cameraLensDirection));
  }

  Future _startLiveFeed() async {
    _controller = CameraController(
      cameraDirection,
      // Set to ResolutionPreset.high. Do NOT set it to ResolutionPreset.max because for some phones does NOT work.
      ResolutionPreset.high,
      enableAudio: false,
      imageFormatGroup: Platform.isAndroid ? ImageFormatGroup.nv21 : ImageFormatGroup.bgra8888,
    );
    _controller?.initialize().then((_) async {
      if (!mounted) {
        return;
      }
      _controller?.startImageStream(_processCameraImage);
      setState(() {});
    });
  }

  void _processCameraImage(CameraImage image) {
    if (_isDisposing || !_canProcess || !mounted || pictureTaken) return;
    cameraStreamImage = image;
    final inputImage = _inputImageFromCameraImage(image);
    if (inputImage == null) return;
    _processImage(inputImage);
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
    // final camera = _cameras[1];
    final sensorOrientation = cameraDirection.sensorOrientation;
    // print(
    //     'lensDirection: ${camera.lensDirection}, sensorOrientation: $sensorOrientation, ${_controller?.value.deviceOrientation} ${_controller?.value.lockedCaptureOrientation} ${_controller?.value.isCaptureOrientationLocked}');
    InputImageRotation? rotation;
    if (Platform.isIOS) {
      rotation = InputImageRotationValue.fromRawValue(sensorOrientation);
    } else if (Platform.isAndroid) {
      var rotationCompensation = _orientations[_controller!.value.deviceOrientation];
      if (rotationCompensation == null) return null;
      if (cameraDirection.lensDirection == CameraLensDirection.front) {
        // front-facing
        rotationCompensation = (sensorOrientation + rotationCompensation) % 360;
      } else {
        // back-facing
        rotationCompensation = (sensorOrientation - rotationCompensation + 360) % 360;
      }
      rotation = InputImageRotationValue.fromRawValue(rotationCompensation!);
      // print('rotationCompensation: $rotationCompensation');
    }
    if (rotation == null) return null;
    // print('final rotation: $rotation');

    // get image format
    final format = InputImageFormatValue.fromRawValue(image.format.raw);
    // validate format depending on platform
    // only supported formats:
    // * nv21 for Android
    // * bgra8888 for iOS
    if (format == null ||
        (Platform.isAndroid && format != InputImageFormat.nv21) ||
        (Platform.isIOS && format != InputImageFormat.bgra8888)) {
      return null;
    }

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

  img.Image _convertYUV420(CameraImage image) {
    final width = image.width.toInt();
    final height = image.height.toInt();
    Uint8List yuv420sp = image.planes[0].bytes;

    // Initial conversion from NV21 to RGB
    final outImg = img.Image(width: height, height: width); // Note the swapped dimensionssions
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
    // return img.copyRotate(outImg, -90); // Use -90 for a 270 degrees rotation
  }

  bool _canProcess = true;
  bool _isBusy = false;
  CustomPaint? _customPaint;

  final FaceDetector _faceDetector = FaceDetector(
    options:
        FaceDetectorOptions(performanceMode: FaceDetectorMode.accurate, enableClassification: true, minFaceSize: 1.0),
  );

  Future<void> _processImage(InputImage inputImage) async {
    if (!_canProcess) return;
    if (_isBusy) return;
    if (_isDisposing || !mounted || pictureTaken) return;
    _isBusy = true;

    try {
      final faces = await _faceDetector.processImage(inputImage);
      if (_isDisposing || !mounted) {
        _isBusy = false;
        return;
      }
      if (faces.isNotEmpty) {
        faceDetected = faces[0];
        if (mounted && !_isDisposing) detectFaceForCapture(faces[0], faces);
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
    } catch (e) {
      debugPrint('Error processing image: $e');
    }
    _isBusy = false;
    if (mounted && !_isDisposing) {
      setState(() {});
    }
  }
}

class FaceDetectorPainter extends CustomPainter {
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
  final boundingWidth = 50;

  @override
  void paint(Canvas canvas, Size size) {
    if (faces.isNotEmpty) {
      Face face = faces[0];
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
      // final int boundingWidth = 200;
      //
      // if (face.boundingBox.width.toInt() < boundingWidth ||
      //     face.boundingBox.height.toInt() < boundingWidth) {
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

      Rect hardCodedBox = Rect.fromLTRB(5, size.height / 12, size.width - 5, size.height / 1.35);
      if (face.boundingBox.width.toInt() > boundingWidth && face.boundingBox.height.toInt() > boundingWidth) {
        isFaceInsideBox = hardCodedBox.contains(Offset(left, top)) && hardCodedBox.contains(Offset(right, bottom));
      } else {
        isFaceInsideBox = false;
      }
      // debugPrint(face.boundingBox.width.toInt().toString());
    } else {
      isFaceInsideBox = false;
    }
    // canvas.drawRRect(
    //   RRect.fromLTRBR(
    //       size.width - 20, size.height / 12, 20, size.height / 1.35, Radius.circular(180)),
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

class _MyAlertDialog extends StatefulWidget {
  final Future<void> Function()? onConfirmPressed;
  final void Function()? onCancelPressed;
  final File photo;

  const _MyAlertDialog({
    super.key,
    required this.onConfirmPressed,
    required this.onCancelPressed,
    required this.photo,
  });

  @override
  State<_MyAlertDialog> createState() => _MyAlertDialogState();
}

class _MyAlertDialogState extends State<_MyAlertDialog> {
  bool isLoading = false;

  @override
  Widget build(BuildContext context) {
    double width = MediaQuery.of(context).size.width;

    return Center(
      child: SizedBox(
        child: WillPopScope(
          onWillPop: () async => !isLoading, // disable back button while loading
          child: AlertDialog(
            shape: const RoundedRectangleBorder(
              borderRadius: BorderRadius.all(Radius.circular(20)),
            ),
            actionsAlignment: MainAxisAlignment.center,
            content: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                if (!isLoading)
                  SizedBox(
                    height: 0.7 * width,
                    width: 0.55 * width,
                    child: ClipRRect(
                      borderRadius: const BorderRadius.all(Radius.circular(15)),
                      child: Image.file(
                        widget.photo,
                        fit: BoxFit.cover,
                      ),
                    ),
                  )
                else
                  const Padding(
                    padding: EdgeInsets.symmetric(vertical: 40),
                    child: CircularProgressIndicator(),
                  ),
                const SizedBox(height: 10),
                Text(
                  isLoading ? "Uploading, please wait..." : "Are you sure you want to use this face image?",
                  textAlign: TextAlign.center,
                ),
              ],
            ),
            actions: <Widget>[
              if (!isLoading)
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    OutlinedButton(
                      style: OutlinedButton.styleFrom(
                        minimumSize: const Size(100, 40),
                        side: const BorderSide(color: Colors.black),
                        shape: const RoundedRectangleBorder(
                          borderRadius: BorderRadius.all(Radius.circular(15)),
                        ),
                      ),
                      child: const Padding(
                        padding: EdgeInsets.all(8.0),
                        child: Text(
                          'Cancel',
                          style: TextStyle(color: Colors.red),
                        ),
                      ),
                      onPressed: widget.onCancelPressed,
                    ),
                    const SizedBox(width: 20),
                    ElevatedButton(
                      style: ElevatedButton.styleFrom(
                        minimumSize: const Size(100, 40),
                        shape: const RoundedRectangleBorder(
                          borderRadius: BorderRadius.all(Radius.circular(15)),
                        ),
                      ),
                      child: const Padding(
                        padding: EdgeInsets.all(8.0),
                        child: Text('Confirm'),
                      ),
                      onPressed: () async {
                        if (widget.onConfirmPressed != null) {
                          setState(() => isLoading = true);
                          try {
                            await widget.onConfirmPressed!();
                          } catch (e) {
                            setState(() => isLoading = false);
                            ScaffoldMessenger.of(context).showSnackBar(
                              SnackBar(content: Text('Error: $e')),
                            );
                          }
                        }
                      },
                    ),
                  ],
                ),
            ],
          ),
        ),
      ),
    );
  }
}
