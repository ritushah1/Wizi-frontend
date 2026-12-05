import 'dart:async';
import 'dart:io';

import 'package:camera/camera.dart';
import 'package:flutter/material.dart';
import 'package:image_cropper/image_cropper.dart';
import 'package:path_provider/path_provider.dart';
import 'package:permission_handler/permission_handler.dart';

// ---------------------------------------------------------------------------
// CustomCameraScreen
//
// In-app camera for Android to avoid the app-restart issue caused by handing
// off to the system camera via ImagePicker.
//
// Flow: capture photo → image_cropper (uCrop) → return cropped File to caller.
// Returns a [File] (the cropped image) or null if the user cancels.
// ---------------------------------------------------------------------------

class CustomCameraScreen extends StatefulWidget {
  const CustomCameraScreen({super.key});

  @override
  State<CustomCameraScreen> createState() => _CustomCameraScreenState();
}

class _CustomCameraScreenState extends State<CustomCameraScreen>
    with WidgetsBindingObserver, SingleTickerProviderStateMixin {
  List<CameraDescription> _cameras = [];
  CameraController? _controller;
  int _selectedCameraIndex = 0;
  bool _isCameraInitialized = false;
  bool _permissionDenied = false;

  // Zoom
  double _minZoomLevel = 1.0;
  double _maxZoomLevel = 1.0;
  double _currentZoomLevel = 1.0;
  double _baseZoomLevel = 1.0;
  bool _showZoomIndicator = false;
  Timer? _zoomIndicatorTimer;

  // Focus ring
  Offset? _focusPoint;
  bool _showFocusRing = false;
  double _focusRingScale = 1.0;

  // Shutter animation
  late AnimationController _shutterAnimController;
  late Animation<double> _shutterScaleAnimation;

  // Flash
  FlashMode _currentFlashMode = FlashMode.off;

  // Prevent double-tap while processing
  bool _isTakingPhoto = false;

  // Prevent lifecycle disposal during crop navigation
  bool _isOpeningCropper = false;

  // Prevent parallel camera initialization
  bool _isInitializingCamera = false;

  // ── Lifecycle ──────────────────────────────────────────────────────────────

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addObserver(this);
    _shutterAnimController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 150),
    );
    _shutterScaleAnimation = Tween<double>(begin: 1.0, end: 1.15).animate(
      CurvedAnimation(parent: _shutterAnimController, curve: Curves.easeInOut),
    );
    _checkPermissionsAndInit();
  }

  @override
  void dispose() {
    WidgetsBinding.instance.removeObserver(this);
    _zoomIndicatorTimer?.cancel();
    _shutterAnimController.dispose();
    _controller?.dispose();
    super.dispose();
  }

  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    final ctrl = _controller;
    if (ctrl == null || !ctrl.value.isInitialized) return;

    // Don't dispose if we're opening the cropper — that would recreate the
    // camera restart issue we're trying to avoid
    if (state == AppLifecycleState.paused) {
      if (!_isOpeningCropper) {
        ctrl.dispose();
        _controller = null; // Clear reference to disposed controller
        if (mounted) setState(() => _isCameraInitialized = false);
      }
    } else if (state == AppLifecycleState.resumed) {
      // Only reinitialize if camera was actually disposed
      if (!_isCameraInitialized && _controller == null && mounted) {
        _initializeCamera(_selectedCameraIndex);
      }
    }
  }

  // ── Permissions & init ─────────────────────────────────────────────────────

  Future<void> _checkPermissionsAndInit() async {
    try {
      final status = await Permission.camera.request();
      debugPrint('CustomCamera: permission status — $status');
      if (status.isGranted) {
        if (mounted) setState(() => _permissionDenied = false);
        await _initCameras();
      } else {
        debugPrint('CustomCamera: permission denied');
        if (mounted) setState(() => _permissionDenied = true);
      }
    } catch (e) {
      debugPrint('CustomCamera: permission check error — $e');
      if (mounted) setState(() => _permissionDenied = true);
    }
  }

  Future<void> _initCameras() async {
    try {
      debugPrint('CustomCamera: fetching available cameras...');
      _cameras = await availableCameras();
      debugPrint('CustomCamera: found ${_cameras.length} cameras');
      if (_cameras.isNotEmpty) {
        await _initializeCamera(0);
      } else {
        debugPrint('CustomCamera: no cameras found on device');
      }
    } catch (e) {
      debugPrint('CustomCamera: error finding cameras — $e');
      // Show error to user
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text('Camera error: $e'),
            backgroundColor: Colors.red,
          ),
        );
      }
    }
  }

  Future<void> _initializeCamera(int index) async {
    if (_isInitializingCamera) {
      debugPrint('CustomCamera: initialization already in progress, skipping');
      return;
    }

    _isInitializingCamera = true;

    try {
      debugPrint('CustomCamera: disposing old controller...');
      await _controller?.dispose();
      _controller = null;

      debugPrint('CustomCamera: creating controller for camera $index (${_cameras[index].lensDirection})');
      final ctrl = CameraController(
        _cameras[index],
        ResolutionPreset.high,
        enableAudio: false,
        imageFormatGroup: ImageFormatGroup.jpeg,
      );
      _controller = ctrl;

      debugPrint('CustomCamera: initializing controller...');
      await ctrl.initialize();

      if (!mounted) {
        debugPrint('CustomCamera: widget disposed during init, cleaning up');
        await ctrl.dispose();
        _controller = null;
        return;
      }

      debugPrint('CustomCamera: getting zoom levels...');
      _minZoomLevel = await ctrl.getMinZoomLevel();
      _maxZoomLevel = await ctrl.getMaxZoomLevel();
      debugPrint('CustomCamera: zoom range: $_minZoomLevel - $_maxZoomLevel');

      debugPrint('CustomCamera: setting flash mode...');
      await ctrl.setFlashMode(_currentFlashMode);

      debugPrint('CustomCamera: initialization complete!');
      if (mounted) {
        setState(() {
          _selectedCameraIndex = index;
          _isCameraInitialized = true;
        });
      }
    } catch (e, stack) {
      debugPrint('CustomCamera: init error — $e');
      debugPrint('CustomCamera: stack trace — $stack');
      // Show error to user
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text('Failed to initialize camera: $e'),
            backgroundColor: Colors.red,
            duration: const Duration(seconds: 5),
          ),
        );
      }
    } finally {
      _isInitializingCamera = false;
    }
  }

  // ── Camera controls ────────────────────────────────────────────────────────

  void _toggleFlash() async {
    if (_controller == null || !_isCameraInitialized) return;
    final next = {
      FlashMode.off: FlashMode.auto,
      FlashMode.auto: FlashMode.always,
      FlashMode.always: FlashMode.torch,
      FlashMode.torch: FlashMode.off,
    }[_currentFlashMode]!;
    try {
      await _controller!.setFlashMode(next);
      if (mounted) setState(() => _currentFlashMode = next);
    } catch (e) {
      debugPrint('CustomCamera: flash error — $e');
    }
  }

  void _flipCamera() {
    if (_cameras.length < 2) return;
    _currentZoomLevel = 1.0; // Reset zoom for new camera
    _initializeCamera((_selectedCameraIndex + 1) % _cameras.length);
  }

  void _handleScaleStart(ScaleStartDetails d) {
    _baseZoomLevel = _currentZoomLevel;
  }

  void _handleScaleUpdate(ScaleUpdateDetails d) {
    if (_controller == null || !_isCameraInitialized) return;
    final z = (_baseZoomLevel * d.scale).clamp(_minZoomLevel, _maxZoomLevel);
    _controller!.setZoomLevel(z);
    if (mounted) {
      setState(() {
        _currentZoomLevel = z;
        _showZoomIndicator = true;
      });
    }
    _zoomIndicatorTimer?.cancel();
    _zoomIndicatorTimer = Timer(const Duration(seconds: 2), () {
      if (mounted) setState(() => _showZoomIndicator = false);
    });
  }

  void _handleTapToFocus(TapUpDetails d) async {
    if (_controller == null || !_isCameraInitialized) return;
    final size = MediaQuery.of(context).size;
    final x = d.localPosition.dx / size.width;
    final y = d.localPosition.dy / size.height;
    if (mounted) {
      setState(() {
        _focusPoint = d.localPosition;
        _showFocusRing = true;
        _focusRingScale = 1.3;
      });
    }
    Future.delayed(const Duration(milliseconds: 50), () {
      if (mounted) setState(() => _focusRingScale = 1.0);
    });
    try {
      await _controller!.setFocusPoint(Offset(x, y));
      await _controller!.setExposurePoint(Offset(x, y));
    } catch (_) {}
    Future.delayed(const Duration(seconds: 2), () {
      if (mounted && _focusPoint == d.localPosition) {
        setState(() => _showFocusRing = false);
      }
    });
  }

  // ── Capture + crop ─────────────────────────────────────────────────────────

  Future<void> _takePhoto() async {
    if (_controller == null || !_isCameraInitialized || _isTakingPhoto) return;
    setState(() => _isTakingPhoto = true);

    _shutterAnimController.forward().then((_) {
      if (mounted) _shutterAnimController.reverse();
    });

    try {
      final XFile xfile = await _controller!.takePicture();

      // Persist to documents dir — temp files can be cleaned up by the OS
      // before uCrop finishes reading them on some devices.
      final dir = await getApplicationDocumentsDirectory();
      final ts = DateTime.now().millisecondsSinceEpoch;
      final saved = await File(xfile.path).copy('${dir.path}/CAP_$ts.jpg');
      final tmp = File(xfile.path);
      if (await tmp.exists()) await tmp.delete();

      if (!mounted) return;

      // Set flag to prevent lifecycle disposal during crop navigation
      _isOpeningCropper = true;

      CroppedFile? cropped;
      try {
        // Hand off to image_cropper (uCrop on Android)
        cropped = await ImageCropper().cropImage(
          sourcePath: saved.path,
          uiSettings: [
            AndroidUiSettings(
              toolbarTitle: 'Crop Photo',
              toolbarColor: Colors.black,
              toolbarWidgetColor: Colors.white,
              statusBarLight: false,
              navBarLight: false,
              backgroundColor: Colors.black,
              activeControlsWidgetColor: Colors.white,
              dimmedLayerColor: Colors.black54,
              cropFrameColor: Colors.white,
              cropGridColor: Colors.white54,
              cropFrameStrokeWidth: 2,
              cropGridRowCount: 2,
              cropGridColumnCount: 2,
              showCropGrid: true,
              lockAspectRatio: false,
              hideBottomControls: false,
              initAspectRatio: CropAspectRatioPreset.original,
              aspectRatioPresets: [
                CropAspectRatioPreset.original,
                CropAspectRatioPreset.square,
                CropAspectRatioPreset.ratio4x3,
                CropAspectRatioPreset.ratio16x9,
              ],
            ),          ],
        );
      } finally {
        _isOpeningCropper = false;
      }

      if (!mounted) return;

      if (cropped != null) {
        Navigator.pop(context, File(cropped.path));
      } else {
        // User cancelled crop — clean up the saved file
        if (await saved.exists()) await saved.delete();
      }
    } catch (e) {
      debugPrint('CustomCamera: capture/crop error — $e');
    } finally {
      if (mounted) setState(() => _isTakingPhoto = false);
    }
  }

  // ── Helpers ────────────────────────────────────────────────────────────────

  IconData get _flashIcon => {
        FlashMode.off: Icons.flash_off,
        FlashMode.auto: Icons.flash_auto,
        FlashMode.always: Icons.flash_on,
        FlashMode.torch: Icons.highlight,
      }[_currentFlashMode]!;

  // ── Build ──────────────────────────────────────────────────────────────────

  @override
  Widget build(BuildContext context) {
    if (_permissionDenied) return _buildPermissionDenied();
    final size = MediaQuery.of(context).size;

    return Scaffold(
      backgroundColor: Colors.black,
      body: Stack(
        children: [
          // ── Camera preview ──────────────────────────────────────────────
          if (_isCameraInitialized && _controller != null)
            GestureDetector(
              onScaleStart: _handleScaleStart,
              onScaleUpdate: _handleScaleUpdate,
              onTapUp: _handleTapToFocus,
              child: SizedBox(
                width: size.width,
                height: size.height,
                child: ClipRect(
                  child: OverflowBox(
                    alignment: Alignment.center,
                    child: FittedBox(
                      fit: BoxFit.cover,
                      child: SizedBox(
                        width: size.width,
                        height: size.width * _controller!.value.aspectRatio,
                        child: CameraPreview(_controller!),
                      ),
                    ),
                  ),
                ),
              ),
            )
          else
            const Center(child: CircularProgressIndicator(color: Colors.white)),

          // ── Tap-to-focus ring ───────────────────────────────────────────
          if (_showFocusRing && _focusPoint != null)
            Positioned(
              left: _focusPoint!.dx - 30,
              top: _focusPoint!.dy - 30,
              child: AnimatedScale(
                scale: _focusRingScale,
                duration: const Duration(milliseconds: 100),
                child: Container(
                  width: 60,
                  height: 60,
                  decoration: BoxDecoration(
                    border: Border.all(color: Colors.yellow, width: 1.5),
                  ),
                ),
              ),
            ),

          // ── Zoom level bubble ───────────────────────────────────────────
          if (_showZoomIndicator)
            Positioned(
              top: 100,
              left: size.width / 2 - 35,
              child: Container(
                padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                decoration: BoxDecoration(
                  color: Colors.black.withValues(alpha: 0.6),
                  borderRadius: BorderRadius.circular(20),
                ),
                child: Text(
                  '${_currentZoomLevel.toStringAsFixed(1)}x',
                  style: const TextStyle(
                    color: Colors.white,
                    fontWeight: FontWeight.bold,
                    fontSize: 14,
                  ),
                ),
              ),
            ),

          // ── Top Bar ─────────────────────────────────────────────────────
          Positioned(
            top: 0,
            left: 0,
            right: 0,
            child: SafeArea(
              bottom: false,
              minimum: const EdgeInsets.only(top: 12.0),
              child: _buildTopBar(),
            ),
          ),

          // ── Bottom Controls ─────────────────────────────────────────────
          Positioned(
            bottom: 0,
            left: 0,
            right: 0,
            child: SafeArea(
              top: false,
              child: _buildBottomControls(),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildTopBar() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          _CircleButton(
            icon: Icons.close,
            onTap: () => Navigator.pop(context),
          ),
          _CircleButton(
            icon: _flashIcon,
            color: _currentFlashMode == FlashMode.off ? Colors.white : Colors.yellow,
            onTap: _toggleFlash,
          ),
        ],
      ),
    );
  }

  Widget _buildBottomControls() {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 24),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              const SizedBox(width: 50),

              // Shutter button
              GestureDetector(
                onTap: _isTakingPhoto ? null : _takePhoto,
                child: ScaleTransition(
                  scale: _shutterScaleAnimation,
                  child: Stack(
                    alignment: Alignment.center,
                    children: [
                      Container(
                        width: 80,
                        height: 80,
                        decoration: BoxDecoration(
                          shape: BoxShape.circle,
                          border: Border.all(
                            color: _isTakingPhoto ? Colors.white38 : Colors.white,
                            width: 5,
                          ),
                        ),
                      ),
                      Container(
                        width: 64,
                        height: 64,
                        decoration: BoxDecoration(
                          color: _isTakingPhoto ? Colors.white38 : Colors.white,
                          shape: BoxShape.circle,
                        ),
                      ),
                    ],
                  ),
                ),
              ),

              _CircleButton(
                icon: Icons.flip_camera_android,
                onTap: _isTakingPhoto ? () {} : _flipCamera,
              ),
            ],
          ),
        ),
        const SizedBox(height: 20),
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
          decoration: BoxDecoration(
            color: Colors.black.withValues(alpha: 0.4),
            borderRadius: BorderRadius.circular(16),
          ),
          child: const Text(
            'Tap to take photo',
            style: TextStyle(color: Colors.white, fontSize: 12),
          ),
        ),
        const SizedBox(height: 24),
      ],
    );
  }

  Widget _buildPermissionDenied() {
    return Scaffold(
      backgroundColor: Colors.black,
      body: Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            const Icon(Icons.camera_alt_outlined, color: Colors.white, size: 80),
            const SizedBox(height: 24),
            const Text(
              'Camera Permission Required',
              textAlign: TextAlign.center,
              style: TextStyle(
                color: Colors.white,
                fontSize: 20,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 12),
            const Text(
              'Please grant camera access to take photos.',
              textAlign: TextAlign.center,
              style: TextStyle(color: Colors.grey, fontSize: 15),
            ),
            const SizedBox(height: 40),
            ElevatedButton(
              onPressed: _checkPermissionsAndInit,
              style: ElevatedButton.styleFrom(
                padding: const EdgeInsets.symmetric(vertical: 14),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(30),
                ),
              ),
              child: const Text('Grant Permission', style: TextStyle(fontSize: 16)),
            ),
            const SizedBox(height: 12),
            TextButton(
              onPressed: () => Navigator.pop(context),
              child: const Text('Cancel', style: TextStyle(color: Colors.grey)),
            ),
          ],
        ),
      ),
    );
  }
}

// ---------------------------------------------------------------------------
// Small reusable circle icon button
// ---------------------------------------------------------------------------

class _CircleButton extends StatelessWidget {
  final IconData icon;
  final Color color;
  final VoidCallback onTap;

  const _CircleButton({
    required this.icon,
    required this.onTap,
    this.color = Colors.white,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.all(10),
        decoration: BoxDecoration(
          color: Colors.black.withValues(alpha: 0.35),
          shape: BoxShape.circle,
        ),
        child: Icon(icon, color: color, size: 26),
      ),
    );
  }
}
