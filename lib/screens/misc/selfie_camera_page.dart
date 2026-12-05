import 'dart:io';
import 'package:camera/camera.dart';
import 'package:flutter/material.dart';
import 'package:flutter_image_compress/flutter_image_compress.dart';
import 'package:path_provider/path_provider.dart';
import 'package:image/image.dart' as img;
import 'package:permission_handler/permission_handler.dart';
import '../../responsive_ui/responsive_ui.dart';

class SelfieCameraPage extends StatefulWidget {
  const SelfieCameraPage({
    Key? key,
  }) : super(key: key);
  @override
  State<SelfieCameraPage> createState() => _SelfieCameraPageState();
}

class _SelfieCameraPageState extends State<SelfieCameraPage> {
  CameraController? _cameraController;
  static List<CameraDescription> _cameras = [];

  @override
  void initState() {
    super.initState();
    _checkPermissions();
  }

  Future<void> _checkPermissions() async {
    final status = await Permission.camera.request();

    if (status.isGranted) {
      await initCamera();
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

  String? _errorMessage;

  Future initCamera() async {
    try {
      if (_cameras.isEmpty) {
        _cameras = await availableCameras();
      }
      if (_cameras.isEmpty) {
        if (!mounted) return;
        setState(() {
          _errorMessage = "No camera found on this device.";
        });
        return;
      }

      CameraDescription camera = _cameras.firstWhere(
        (cam) => cam.lensDirection == CameraLensDirection.front,
        orElse: () => _cameras.first,
      );

      _cameraController = CameraController(camera, ResolutionPreset.low, enableAudio: false);
      await _cameraController!.initialize();
      if (!mounted) return;
      setState(() {});
    } catch (e) {
      debugPrint("camera error $e");
      if (!mounted) return;
      setState(() {
        _errorMessage = "Failed to initialize camera: $e";
      });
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
      await _cameraController!.setFlashMode(FlashMode.off);
      var picture = await _cameraController!.takePicture();
      if (picture != null) {
        final XFile? compressedImage = await testCompressAndGetFile(File(
          picture.path,
        ));

        File? finalImage = File(compressedImage!.path);

        // Load the image
        img.Image? image = img.decodeImage(finalImage.readAsBytesSync());

        // Flip the image horizontally
        image = img.flipHorizontal(image!);

        // Save the flipped image
        finalImage.writeAsBytesSync(img.encodeJpg(image));

        Navigator.pop(context, finalImage);
      }
    } on CameraException catch (e) {
      debugPrint('Error occurred while taking picture: $e');
      return null;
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
    double width = MediaQuery.of(context).size.width;
    return Scaffold(
        appBar: AppBar(
          centerTitle: true,
          leadingWidth: MediaQuery.of(context).size.width * 0.10,
          toolbarHeight: responsiveUi().adjustHeight(height) * 0.05,
          iconTheme: setIconThemeStyle(context),
        ),
        body: _errorMessage != null
            ? Center(
                child: Padding(
                  padding: const EdgeInsets.all(24.0),
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      const Icon(Icons.error_outline, color: Colors.red, size: 48),
                      const SizedBox(height: 16),
                      Text(
                        _errorMessage!,
                        textAlign: TextAlign.center,
                        style: const TextStyle(fontSize: 16),
                      ),
                      const SizedBox(height: 20),
                      ElevatedButton(
                        onPressed: () {
                          setState(() {
                            _errorMessage = null;
                          });
                          initCamera();
                        },
                        child: const Text('Retry'),
                      ),
                    ],
                  ),
                ),
              )
            : _cameraController != null && _cameraController!.value.isInitialized
                ? Center(
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      crossAxisAlignment: CrossAxisAlignment.center,
                      children: [
                        Expanded(child: CameraPreview(_cameraController!)),
                        SizedBox(
                          height: MediaQuery.of(context).size.height * 0.02,
                        ),
                        ElevatedButton(
                            onPressed: () async {
                              await takePicture();
                            },
                            child: const Text('Take Selfie')),
                        SizedBox(
                          height: MediaQuery.of(context).size.height * 0.02,
                        ),
                      ],
                    ),
                  )
                : const Center(child: CircularProgressIndicator()));
  }
}
