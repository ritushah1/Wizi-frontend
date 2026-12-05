import 'dart:async';
import 'dart:convert';
import 'dart:io';

import 'package:app_settings/app_settings.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:geolocator/geolocator.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';
import 'package:hrms/base/app_colors.dart';
import 'package:hrms/base/common_methods.dart';
import 'package:hrms/base/common_ui_methods.dart';
import 'package:hrms/custom_widgets/map_file_components/punch_confirmation_dialog.dart';
import 'package:hrms/models/misc/punch_branch_model.dart' as pb;
import 'package:hrms/main.dart';
import 'package:hrms/network/network.dart';
import 'package:hrms/provider/home/home_screen_provider.dart';
import 'package:hrms/screens/map_file.dart';
import 'package:hrms/screens/misc/cameraPage.dart';
import 'package:hrms/screens/misc/selfie_camera_page.dart';
import 'package:hrms/custom_widgets/file_picker_widget.dart';
import 'package:hrms/models/menu/attendance/punch_custom_form/punch_custom_form_model.dart';
import 'package:hrms/screens/menu_screens/attendance/punch_custom_form/ae_punch_custom_form_screen.dart';
import 'package:hrms/services/punch_service.dart';
import 'package:permission_handler/permission_handler.dart';
import 'package:provider/provider.dart';
import 'package:shared_preferences/shared_preferences.dart';


/// Mixin containing the entire punch flow extracted from [_MapScreenState].
///
/// Flow:
///   punch button -> [startPunchFlow]
///     -> connectivity/GPS/permission/accuracy checks
///     -> [pickImage] (face attendance) or direct dialog
///     -> [_openPunchDialog] / [PunchConfirmationDialog]
///     -> [_submitPunch] -> [PunchService.submit]
///
/// Applied with `with PunchFlowMixin` on `_MapScreenState`, so every method
/// below has full access to setState, context, mounted, and every field
/// declared in [_MapScreenState] without any extra wiring.
mixin PunchFlowMixin on State<MapScreen> {
  // ---------------------------------------------------------------------------
  // MIXIN-OWNED STATE FIELDS
  // ---------------------------------------------------------------------------

  /// The nearest branch to the user's current position (null = not found yet).
  pb.Data? _nearestBranch;

  /// Distance (km) to [_nearestBranch].
  double _distance = 0.0;

  /// Geofence circles drawn on the map.
  Set<Circle> circles = {};

  /// Whether a branch search is currently in progress.
  bool searchingForBranch = true;

  /// Guard: prevents opening a second punch dialog simultaneously.
  bool _isPunchDialogOpen = false;
  bool get isPunchDialogOpen => _isPunchDialogOpen;

  /// Callback to expire the punch dialog when the app goes to background on iOS.
  VoidCallback? onPunchTimeout;

  // ---------------------------------------------------------------------------
  // ABSTRACT: shared fields implemented by _MapScreenState
  // ---------------------------------------------------------------------------
  // Dart resolves these against the matching field declarations already present
  // in _MapScreenState — no extra boilerplate needed in the concrete class.

  bool get loading;
  set loading(bool v);

  bool get showLoader;
  set showLoader(bool v);

  bool get isPermissionDialogOpen;
  set isPermissionDialogOpen(bool v);

  bool get isCheckPermissionCalled;
  set isCheckPermissionCalled(bool v);

  String get direction;
  set direction(String v);

  GoogleMapController? get mapController;
  set mapController(GoogleMapController? v);

  List<pb.Data> get branchs;



  bool get isFaceAttendance;
  bool get faceSelfieVerification;
  int get faceStatus;
  bool get isContinuePunchEnable;
  bool get isContinuePunchEnableFromAttendanceStatus;
  String? get singlemultiplepunchinpuchout;
  bool get punchOutRemarks;
  bool get punchInRemarks;
  bool get rawPunchInRemarks;
  bool get showUserWorkingHours;
  String? get punchInInputType;
  String? get punchOutInputType;
  String? get continuePunchInInputType;
  int? get policyCompanyMasterID;

  bool get _isContinuePunchEnabled =>
      isContinuePunchEnable &&
      isContinuePunchEnableFromAttendanceStatus &&
      singlemultiplepunchinpuchout != 'Single';

  String? get effectivePunchInInputType =>
      _isContinuePunchEnabled ? continuePunchInInputType : punchInInputType;

  // ---------------------------------------------------------------------------
  // ABSTRACT: methods provided by _MapScreenState (or its other mixins)
  // ---------------------------------------------------------------------------

  void dashboardChecks();
  Future<void> getUserTimeLog();
  Future<void> attendanceStatusApiCall();

  // ---------------------------------------------------------------------------
  // MAP + BRANCH
  // ---------------------------------------------------------------------------

  Widget getMap(HomeScreenProvider providerValue) {
    final bool isLowEnd = providerValue.isLowMemoryDevice;
    if (providerValue.isCircleDisplay &&
        _nearestBranch != null &&
        _nearestBranch?.latitude?.isNotEmpty == true &&
        _nearestBranch?.longitude?.isNotEmpty == true) {
      circles = {
        Circle(
          circleId: CircleId(_nearestBranch!.companyMasterID.toString()),
          center: LatLng(
            double.parse(_nearestBranch!.latitude!),
            double.parse(_nearestBranch!.longitude!),
          ),
          radius: getSafeRadius(_nearestBranch?.radius),
          fillColor: Colors.blue.shade50.withAlpha(200),
          strokeColor: Colors.blue.shade200,
          strokeWidth: 2,
        ),
      };
    } else {
      circles = {};
    }

    if (providerValue.currentPosition == null ||
        providerValue.markers == null) {
      return loadingProgressbar();
    }

    return GoogleMap(
      onMapCreated: (GoogleMapController controller) {
        final bool isLowEnd = providerValue.isLowMemoryDevice;
        if (isLowEnd) {
          providerValue.setMapReadyLoader(true);
        } else {
          providerValue.setMapReadyLoader(false);
        }
        _loadMapController(controller, providerValue, false);
      },
      initialCameraPosition: CameraPosition(
        target: LatLng(
          providerValue.currentPosition!.latitude,
          providerValue.currentPosition!.longitude,
        ),
      ),
      markers: providerValue.markers!,
      liteModeEnabled: isLowEnd,
      buildingsEnabled: false,
      myLocationEnabled: false,
      myLocationButtonEnabled: false,
      mapType: MapType.normal,
      zoomGesturesEnabled: true,
      zoomControlsEnabled: false,
      compassEnabled: false,
      onCameraIdle: () async {
        await Future.delayed(const Duration(milliseconds: 500));
        providerValue.setMapReadyLoader(true);
      },
      circles: providerValue.isCircleDisplay ? circles : {},
    );
  }

  double extractNumber(String input) {
    // Use a regular expression to extract the numeric part
    String numberPart = input.replaceAll(RegExp(r'[^0-9.\-]'), '');
    return double.parse(numberPart);
  }

  Future<void> _findNearestBranch(HomeScreenProvider providerValue) async {
    debugPrint(
        "[Location] _findNearestBranch called with ${branchs.length} branches. Current pos: ${providerValue.currentPosition?.latitude}, ${providerValue.currentPosition?.longitude}");
    try {
      // Get user's current location
      if (providerValue.currentPosition != null) {
        // Calculate the distance from each branch to the user's location
        double minDistance = double.infinity;
        pb.Data? nearestBranch;

        for (var branch in branchs) {
          if (branch.latitude != null &&
              branch.longitude != null &&
              branch.latitude != '' &&
              branch.longitude != '') {
            double branchLat = extractNumber(branch.latitude!);
            double branchLng = extractNumber(branch.longitude!);
            double distance = calculateDistance(
              providerValue.currentPosition!.latitude,
              providerValue.currentPosition!.longitude,
              branchLat,
              branchLng,
            );
            debugPrint(
                "[Location] Checking branch: id=${branch.companyMasterID} ($branchLat, $branchLng), distance: ${distance.toStringAsFixed(3)}km");
            if (distance.isNaN || distance.isInfinite || distance < 0) {
              continue;
            }
            if (distance <= 1 && distance < minDistance) {
              minDistance = distance;
              nearestBranch = branch;
            }
          }
        }

        if (nearestBranch != null) {
          debugPrint(
              "[Location] Nearest branch found: id=${nearestBranch.companyMasterID}, distance: ${minDistance.toStringAsFixed(3)}km");
          if (mounted) {
            setState(() {
              _nearestBranch = nearestBranch!;
              _distance = minDistance;
            });
          }
          BitmapDescriptor branchIcon =
              BitmapDescriptor.defaultMarkerWithHue(BitmapDescriptor.hueAzure);
          try {
            branchIcon = BitmapDescriptor.fromBytes(providerValue.customMarker);
          } catch (markerErr) {
            debugPrint(
                "[Location] Custom marker icon not available ($markerErr), using default azure marker");
          }
          Marker myMarker = await _createMarkerFromPosition(
              extractNumber(_nearestBranch!.latitude!),
              extractNumber(_nearestBranch!.longitude!),
              branchIcon,
              "Company");
          providerValue.addMarker(myMarker);
        } else {
          debugPrint(
              "[Location] No nearest branch found within 1km (or branches list is empty)");
          _nearestBranch = pb.Data();
        }

        await _buildMarkers(providerValue);
        if (mounted) {
          setState(() {
            searchingForBranch = false;
            loading = false;
            showLoader = false;
          });
          // Notify Consumer inside the open dialog that searchingForBranch
          // has flipped — isLocationReady will now evaluate to true.
          providerValue.updateMap();
        }
      } else {
        debugPrint(
            "[Location] _findNearestBranch skipped: providerValue.currentPosition is null");
      }
    } catch (e, stack) {
      debugPrint("[Location] ERROR in _findNearestBranch: $e\n$stack");
      if (mounted) {
        setState(() {
          searchingForBranch = false;
          loading = false;
          showLoader = false;
        });
        // Notify Consumer inside the open dialog.
        providerValue.updateMap();
        customToast('Something went wrong. Unable to locate branch: $e');
      }
    }
  }

  Future<void> _buildMarkers(HomeScreenProvider providerValue) async {
    try {
      debugPrint("[Location] _buildMarkers executing...");
      if (_nearestBranch != null &&
          providerValue.currentPosition != null &&
          _nearestBranch!.latitude != null &&
          _nearestBranch!.longitude != null &&
          _nearestBranch!.latitude!.isNotEmpty &&
          _nearestBranch!.longitude!.isNotEmpty) {
        var minDistance = calculateDistance(
          extractNumber(_nearestBranch!.latitude!),
          extractNumber(_nearestBranch!.longitude!),
          providerValue.currentPosition!.latitude,
          providerValue.currentPosition!.longitude,
        );
        if (minDistance <= 0.500) {
          providerValue.isCircleDisplay = true;
        }
      }
      if (providerValue.currentPosition != null) {
        Marker currentMarker = await _createMarkerFromPosition(
          providerValue.currentPosition!.latitude,
          providerValue.currentPosition!.longitude,
          BitmapDescriptor.defaultMarker,
          "currentLocation",
        );
        providerValue.updateMarker(currentMarker, 'currentLocation');
        debugPrint("[Location] currentLocation marker updated in provider.");
      }
    } catch (e, stack) {
      debugPrint("[Location] ERROR in _buildMarkers: $e\n$stack");
    }
  }

  Future<void> _loadMapController(
      GoogleMapController controller, HomeScreenProvider providerValue, bool isCurrentPositionLoad) async {
    try {
      if (mounted) {
        setState(() {
          mapController = controller;
        });
      }
      if (providerValue.currentPosition == null) return;

      if (_nearestBranch?.latitude != null && _nearestBranch?.longitude != null) {
        var zoomValue = 20.0;
        double radius = _nearestBranch?.radius == null || _nearestBranch?.radius == ''
            ? 10.0
            : double.parse(_nearestBranch!.radius!);

        if (radius > 10 && radius < 20) {
          zoomValue = 18.5;
        } else if (radius > 20 && radius < 30) {
          zoomValue = 19;
        } else {
          zoomValue = 18;
        }
        if (mounted) {
          controller.animateCamera(
            CameraUpdate.newCameraPosition(
              CameraPosition(
                target: !isCurrentPositionLoad
                    ? _distance > 1
                        ? LatLng(providerValue.currentPosition!.latitude, providerValue.currentPosition!.longitude)
                        : LatLng(double.parse(_nearestBranch!.latitude!), double.parse(_nearestBranch!.longitude!))
                    : LatLng(providerValue.currentPosition!.latitude, providerValue.currentPosition!.longitude),
                zoom: !isCurrentPositionLoad
                    ? _distance > 1
                        ? 13
                        : radius > 10
                            ? zoomValue
                            : 19.5
                    : 21.0,
              ),
            ),
          );
        }
      }
      if (providerValue.currentPosition != null) {
        if (providerValue.markers!.length == 1) {
          if (mounted) {
            controller.animateCamera(
              CameraUpdate.newCameraPosition(
                CameraPosition(
                  target: LatLng(providerValue.currentPosition!.latitude, providerValue.currentPosition!.longitude),
                  zoom: 18.0,
                ),
              ),
            );
          }
        } else {
          Marker currentMarker = await _createMarkerFromPosition(providerValue.currentPosition!.latitude,
              providerValue.currentPosition!.longitude, BitmapDescriptor.defaultMarker, "currentLocation");
          providerValue.updateMarker(currentMarker, 'currentLocation');
          if (mounted) {
            controller.animateCamera(
              CameraUpdate.newCameraPosition(
                CameraPosition(
                  target: LatLng(providerValue.currentPosition!.latitude, providerValue.currentPosition!.longitude),
                  zoom: 18.0,
                ),
              ),
            );
          }
        }
      }
    } catch (e) {
      debugPrint(e.toString());
    }
  }

  Future<Marker> _createMarkerFromPosition(
      double latitude, double longitude, BitmapDescriptor icon, String markerId) async {
    return Marker(markerId: MarkerId(markerId), position: LatLng(latitude, longitude), icon: icon);
  }

  Future<void> saveBranchListToPrefs(List<pb.Data> branches) async {
    final prefs = await SharedPreferences.getInstance();
    final List<String> encodedList = branches.map((e) => jsonEncode(e.toJson())).toList();
    await prefs.setStringList('branches', encodedList);
  }

  // ---------------------------------------------------------------------------
  // LOCATION
  // ---------------------------------------------------------------------------

  Future<void> _getCurrentLocation(BuildContext context, {bool toastOnError = false}) async {
    final myProvider = Provider.of<HomeScreenProvider>(context, listen: false);
    debugPrint("[Location] Starting _getCurrentLocation(toastOnError: $toastOnError)...");
    bool serviceEnabled = await Geolocator.isLocationServiceEnabled();
    debugPrint("[Location] Geolocator.isLocationServiceEnabled: $serviceEnabled");
    if (serviceEnabled) {
      try {
        debugPrint("[Location] Requesting position via Geolocator.getCurrentPosition(desiredAccuracy: LocationAccuracy.best)...");
        Position position = await Geolocator.getCurrentPosition(
          desiredAccuracy: LocationAccuracy.best,
        ).timeout(const Duration(seconds: 60));

        debugPrint(
            "[Location] Position fetched: lat=${position.latitude}, lng=${position.longitude}, accuracy=${position.accuracy}m, isMocked=${position.isMocked}");

        if (!kDebugMode && position.isMocked) {
          debugPrint("[Location] Mock location detected!");
          myProvider.setLocationError("Mock location detected. Please disable fake GPS apps.");
          customToast("Mock location detected. Please disable fake GPS apps.");
          return;
        }

        myProvider.setCurrentPosition(position); // also clears locationError via provider
        debugPrint("[Location] Position successfully updated in HomeScreenProvider.");
      } catch (e) {
        debugPrint("[Location] ERROR during getCurrentPosition: $e");
        debugPrint("[Location] Attempting fallback to Geolocator.getLastKnownPosition()...");
        try {
          Position? fallbackPosition = await Geolocator.getLastKnownPosition();
          if (fallbackPosition != null) {
            debugPrint(
                "[Location] Fallback position found: lat=${fallbackPosition.latitude}, lng=${fallbackPosition.longitude}, accuracy=${fallbackPosition.accuracy}m");
            if (!kDebugMode && fallbackPosition.isMocked) {
              debugPrint("[Location] Mock fallback location detected!");
              myProvider.setLocationError("Mock location detected. Please disable fake GPS apps.");
              customToast("Mock location detected. Please disable fake GPS apps.");
              return;
            }
            myProvider.setCurrentPosition(fallbackPosition);
            debugPrint("[Location] Fallback position successfully updated in HomeScreenProvider.");
            return;
          } else {
            debugPrint("[Location] No last known position available as fallback.");
          }
        } catch (fallbackError) {
          debugPrint("[Location] Fallback getLastKnownPosition error: $fallbackError");
        }

        if (toastOnError) {
          myProvider.clearLocationError();
          if (context.mounted) {
            customToast("Unable to fetch location. Please try again.");
          }
        } else {
          myProvider.setLocationError("Unable to fetch location. Please try again.");
        }
      }
    } else {
      debugPrint("[Location] Location service is disabled. Showing GPS disabled dialog.");
      _showGpsDisabledDialog();
    }
  }

  // ---------------------------------------------------------------------------
  // PERMISSION CHECKS
  // ---------------------------------------------------------------------------

  Future<void> checkPermission() async {
    if (isPermissionDialogOpen) return;

    var status = await Permission.locationWhenInUse.status;

    if (status.isPermanentlyDenied) {
      // WORKAROUND: permission_handler incorrectly reports approximate-only
      // location as permanentlyDenied on some Android versions. Cross-check
      // with Geolocator to confirm the real grant state.
      final bool serviceEnabled = await Geolocator.isLocationServiceEnabled();
      if (serviceEnabled) {
        try {
          final LocationPermission geolocatorPerm = await Geolocator.checkPermission();
          if (geolocatorPerm == LocationPermission.whileInUse ||
              geolocatorPerm == LocationPermission.always) {
            checkPreciseLocation();
            return;
          }
        } catch (_) {}
      }
      _showPermissionDeniedDialog(
        title: "Location Permission Required",
        message:
            "Location permission is denied. To use ${AppColors.appName}, please enable location access in App Settings.",
      );
      return;
    }

    if (status.isGranted) {
      checkPreciseLocation();
    } else if (status.isDenied) {
      final result = await Permission.locationWhenInUse.request();
      if (result.isGranted) {
        checkPreciseLocation();
      } else if (result.isPermanentlyDenied) {
        _showPermissionDeniedDialog(
          title: "Location Permission Required",
          message:
              "Location permission is denied. To use ${AppColors.appName}, please enable location access in App Settings.",
        );
      } else {
        _showPermissionDeniedDialog(
          title: "Location Permission Required",
          message:
              "Location access is required for attendance. Please grant location permission to continue.",
        );
      }
    }
  }

  void _showPermissionDeniedDialog({
    required String title,
    required String message,
  }) {
    if (!mounted || isPermissionDialogOpen) return;

    setState(() {
      isPermissionDialogOpen = true;
      isCheckPermissionCalled = true;
    });

    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (context) => WillPopScope(
        onWillPop: () async => false,
        child: AlertDialog(
          title: Row(
            children: [
              const Icon(Icons.location_off, color: AppColors.primaryColor),
              const SizedBox(width: 10),
              Flexible(child: Text(title)),
            ],
          ),
          content: Text(message),
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
          actions: [
            TextButton(
              onPressed: () {
                setState(() {
                  isPermissionDialogOpen = false;
                });
                Navigator.pop(context);
              },
              child: const Text("Cancel", style: TextStyle(color: Colors.grey)),
            ),
            ElevatedButton(
              style: ElevatedButton.styleFrom(
                backgroundColor: AppColors.primaryBtnColor,
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
              ),
              onPressed: () async {
                setState(() {
                  isPermissionDialogOpen = false;
                });
                Navigator.pop(context);
                await openAppSettings();
              },
              child: const Text("Open Settings"),
            ),
          ],
        ),
      ),
    );
  }

  Future<void> checkPreciseLocation() async {
    final prefs = await SharedPreferences.getInstance();
    final bool serviceEnabled = await Geolocator.isLocationServiceEnabled();
    if (!serviceEnabled) {
      _showGpsDisabledDialog();
      return;
    }
  }

  void checkPrecisePermission() async {
    final prefs = await SharedPreferences.getInstance();
    _showPreciseLocationDialog();
  }

  // ---------------------------------------------------------------------------
  // PERMISSION DIALOG HELPERS
  // ---------------------------------------------------------------------------

  /// Single source of truth for "GPS is disabled" dialogs.
  /// [onDismissed] lets callers reset extra state (e.g. showLoader) on close.
  void _showGpsDisabledDialog({
    VoidCallback? onDismissed,
  }) {
    if (isPermissionDialogOpen) return;
    if (mounted) setState(() => isPermissionDialogOpen = true);
    showDialog(
      barrierDismissible: false,
      context: context,
      builder: (ctx) => WillPopScope(
        onWillPop: () async => false,
        child: AlertDialog(
          title: const Row(children: [
            Icon(Icons.location_disabled, color: AppColors.primaryColor),
            SizedBox(width: 10),
            Flexible(child: Text("GPS Service Required")),
          ]),
          content: const Text(
              "Please enable GPS services to continue with attendance."),
          shape:
              RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
          actions: [
              TextButton(
                onPressed: () {
                  if (mounted) setState(() => isPermissionDialogOpen = false);
                  Navigator.pop(ctx);
                  onDismissed?.call();
                },
                child:
                    const Text("Cancel", style: TextStyle(color: Colors.grey)),
              ),
            ElevatedButton(
              style: ElevatedButton.styleFrom(
                backgroundColor: AppColors.primaryBtnColor,
                shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(10)),
              ),
              onPressed: () async {
                if (mounted) setState(() => isPermissionDialogOpen = false);
                Navigator.pop(ctx);
                await AppSettings.openAppSettings(
                    type: AppSettingsType.location);
                onDismissed?.call();
              },
              child: const Text("Enable GPS"),
            ),
          ],
        ),
      ),
    );
  }

  /// Single source of truth for "Precise location required" dialogs.
  void _showPreciseLocationDialog() {
    if (isPermissionDialogOpen) return;
    if (mounted) setState(() => isPermissionDialogOpen = true);
    showDialog(
      barrierDismissible: false,
      context: context,
      builder: (ctx) => WillPopScope(
        onWillPop: () async => false,
        child: AlertDialog(
          title: const Row(children: [
            Icon(Icons.gps_fixed, color: AppColors.primaryColor),
            SizedBox(width: 10),
            Flexible(child: Text("Precise Location Required")),
          ]),
          content: const Text(
              "Precise location is required to keep track of your whereabouts. "
              "Please enable it in App Settings."),
          shape:
              RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
          actions: [
              TextButton(
                onPressed: () {
                  if (mounted) setState(() => isPermissionDialogOpen = false);
                  Navigator.pop(ctx);
                },
                child:
                    const Text("Cancel", style: TextStyle(color: Colors.grey)),
              ),
            ElevatedButton(
              style: ElevatedButton.styleFrom(
                backgroundColor: AppColors.primaryBtnColor,
                shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(10)),
              ),
              onPressed: () async {
                if (mounted) setState(() => isPermissionDialogOpen = false);
                Navigator.pop(ctx);
                await openAppSettings();
              },
              child: const Text("Open Settings"),
            ),
          ],
        ),
      ),
    );
  }



  // ---------------------------------------------------------------------------
  // PUNCH ORCHESTRATION
  // ---------------------------------------------------------------------------

  Future<void> startPunchFlow(HomeScreenProvider providerValue) async {
    try {
      final prefs = await SharedPreferences.getInstance();
      final direction = prefs.getString('direction');
      final isPunchOut = direction == 'out';
      final bool hasCustomForm = isPunchOut
          ? punchOutInputType == "custom_form"
          : (punchInInputType == "custom_form" ||
              (_isContinuePunchEnabled && continuePunchInInputType == "custom_form"));

      if (mounted && !hasCustomForm) {
        setState(() {
          showLoader = true;
        });
      }
      final myProvider = Provider.of<HomeScreenProvider>(context, listen: false);
      myProvider.setMapReadyLoader(false);
      providerValue.resetCurrentPosition();
      searchingForBranch = true;
      var connection = await checkConnectivity();
      if (connection) {
        SharedPreferences prefs = await SharedPreferences.getInstance();
        bool serviceEnabled = await Geolocator.isLocationServiceEnabled();
        if (!serviceEnabled) {
          _showGpsDisabledDialog(
            onDismissed: () {
              if (mounted) setState(() => showLoader = false);
            },
          );
          return;
        } else {
          bool locationaccuracyflag = await checkLocationAccuracy();
          if (locationaccuracyflag) {
            var status = await Permission.locationWhenInUse.status;
            if (!status.isGranted) {
              if (mounted) {
                setState(() {
                  showLoader = false;
                });
              }
              checkPermission();
              return;
            }
            if (isFaceAttendance) {
              await pickImage(isPunchOut);
            } else {
              if (isPunchOut) {
                callPunchOutWithMap(null);
              } else {
                callPunchInWithMap(null);
              }
            }
            await _getCurrentLocation(context);
            SharedPreferences prefs = await SharedPreferences.getInstance();
            String? userid = prefs.getString("userid");
            String url = "${AppColors.baseURL}empbranch/v1/getEmployeeBranchByAttendacePolicy/$userid";

            await Network.getRequest<pb.PunchBranchModel>(
                    url: url, fromJson: (json) => pb.PunchBranchModel.fromJson(json), passedCurrentPermission: "")
                .then((resp) async {
              if (resp.data != null && resp.data!.isNotEmpty) {
                if (mounted) {
                  setState(() {
                    if (providerValue.markers!.isNotEmpty) {
                      providerValue.markers!.clear();
                    }
                    branchs.clear();
                  });
                }
                for (var element in resp.data ?? []) {
                  branchs.add(element);
                }

                saveBranchListToPrefs(branchs);

                if (providerValue.currentPosition?.latitude != null &&
                    providerValue.currentPosition?.longitude != null) {
                  await _findNearestBranch(providerValue);
                }
              }
              if (resp.data != null && resp.data!.isEmpty) {
                setState(() {
                  searchingForBranch = false;
                  loading = false;
                  showLoader = false;
                });
                providerValue.updateMap();
              }
            }).catchError((e) {
              debugPrint("Error :  ${e.toString()}");
              if (mounted) {
                setState(() {
                  showLoader = false;
                  loading = false;
                });
              }
              customToast(AppColors.baseError);
            });
          } else {
            if (isPermissionDialogOpen) return;
            if (mounted) {
              setState(() {
                isPermissionDialogOpen = true;
                showLoader = false;
              });
            }
            showDialog(
                barrierDismissible: false,
                context: context,
                builder: (context) => WillPopScope(
                      onWillPop: () async => false,
                      child: AlertDialog(
                        title: Row(
                          children: [
                            const Icon(Icons.gps_fixed, color: AppColors.primaryColor),
                            const SizedBox(width: 10),
                            const Flexible(child: Text("Precise Location Required")),
                          ],
                        ),
                        content: const Text(
                            "Please allow the app to use your precise location to keep the track of your where abouts."),
                        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
                        actions: [
                            TextButton(
                              onPressed: () {
                                if (mounted) {
                                  setState(() {
                                    isPermissionDialogOpen = false;
                                  });
                                }
                                Navigator.pop(context);
                              },
                              child: const Text("Cancel", style: TextStyle(color: Colors.grey)),
                            ),
                          ElevatedButton(
                            style: ElevatedButton.styleFrom(
                              backgroundColor: AppColors.primaryBtnColor,
                              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
                            ),
                            onPressed: () async {
                              if (mounted) {
                                setState(() {
                                  isPermissionDialogOpen = false;
                                });
                              }
                              Navigator.pop(context);
                              await openAppSettings();
                            },
                            child: const Text("Open Settings"),
                          ),
                        ],
                      ),
                    ));
            return;
          }
        }
      } else {
        if (mounted) {
          setState(() {
            showLoader = false;
          });
        }
        connectionToast(context);
        return;
      }
    } catch (e) {
      if (mounted) {
        setState(() {
          showLoader = false;
        });
      }
      debugPrint(e.toString());
    } finally {
      if (mounted) {
        setState(() {
          showLoader = false;
        });
      }
    }
  }

  // ---------------------------------------------------------------------------
  // CAMERA
  // ---------------------------------------------------------------------------

  Future<void> pickImage(bool isPunchOut) async {
    File? finalImage = await Navigator.push(
      context,
      MaterialPageRoute(
        builder: (_) => faceSelfieVerification && faceStatus != 0
            ? CameraPageWithFaceVerification(
                faceRecogStatus: faceStatus,
              )
            : const SelfieCameraPage(),
      ),
    );
    if (finalImage != null) {
      if (isPunchOut) {
        callPunchOutWithMap(finalImage);
      } else {
        callPunchInWithMap(finalImage);
      }
    } else {
      if (mounted) {
        setState(() {
          loading = false;
          showLoader = false;
        });
      }
    }
  }

  // ---------------------------------------------------------------------------
  // PUNCH DIALOG
  // ---------------------------------------------------------------------------

  Future<void> _openPunchDialog({
    required bool isPunchOut,
    required File? selfieImage,
  }) async {
    if (_isPunchDialogOpen) return;
    _isPunchDialogOpen = true;
    try {
      await showDialog(
        context: context,
        barrierDismissible: false,
        builder: (_) => Consumer<HomeScreenProvider>(
          builder: (_, providerValue, __) {
            final bool newPunchInRemark = rawPunchInRemarks ||
                punchInInputType == "remarks" ||
                punchInInputType == "remark";
            final bool continuePunchInRemark = rawPunchInRemarks ||
                continuePunchInInputType == "remarks" ||
                continuePunchInInputType == "remark";

            return PunchConfirmationDialog(
              isPunchOut: isPunchOut,
              selfieImage: selfieImage,
              showContinuePunch: _isContinuePunchEnabled,
              requireRemark: isPunchOut
                  ? punchOutRemarks
                  : (newPunchInRemark || continuePunchInRemark),
              requireRemarkForNewPunchIn:
                  isPunchOut ? punchOutRemarks : newPunchInRemark,
              requireRemarkForContinuePunchIn:
                  isPunchOut ? punchOutRemarks : continuePunchInRemark,
              mapWidget: getMap(providerValue),
              locationAccuracy:
                  providerValue.currentPosition?.accuracy,
              locationError: providerValue.locationError,
              isSearchingBranch: searchingForBranch,
              isLocationReady: providerValue.currentPosition != null &&
                  !searchingForBranch,
              onRefreshLocation: () async {
                await _getCurrentLocation(context, toastOnError: true);
                if (mapController != null) {
                  _loadMapController(
                      mapController!, providerValue, true);
                }
              },
              onRetryLocation: () async {
                providerValue.resetCurrentPosition();
                await _getCurrentLocation(context);
                if (providerValue.locationError == null &&
                    providerValue.currentPosition != null) {
                  await _findNearestBranch(providerValue);
                }
                if (mapController != null) {
                  _loadMapController(
                      mapController!, providerValue, true);
                }
              },
              onConfirm: ({
                required bool newPunchIn,
                required String remark,
                String? attachmentFileName,
                dynamic attachment,
              }) =>
                  _submitPunch(
                newPunchIn: newPunchIn,
                image: selfieImage,
                remark: remark,
                attachmentFileName: attachmentFileName,
                attachment: attachment,
              ),
              onRegisterExpire: (expireCb) {
                onPunchTimeout = expireCb;
              },
            );
          },
        ),
      );
    } finally {
      _isPunchDialogOpen = false;
      onPunchTimeout = null;
    }
  }

  Future<void> _openPunchCustomForm({
    required bool isPunchOut,
    required File? selfieImage,
  }) async {
    if (mounted) {
      setState(() => showLoader = false);
    }
    final prefs = await SharedPreferences.getInstance();
    final companyId = policyCompanyMasterID ?? prefs.getInt("companyId");

    final punchType = isPunchOut
        ? "punchOut"
        : (_isContinuePunchEnabled ? "continuePunchIn" : "punchIn");

    await Navigator.push(
      context,
      MaterialPageRoute(
        builder: (_) => Consumer<HomeScreenProvider>(
          builder: (_, providerValue, __) {
            return AePunchCustomFormScreen(
              isPunchOut: isPunchOut,
              selfieImage: selfieImage,
              companyMasterID: companyId,
              punchType: punchType,
              showContinuePunch: _isContinuePunchEnabled,
              punchInInputType: punchInInputType,
              continuePunchInInputType: continuePunchInInputType,
              punchOutInputType: punchOutInputType,
              punchInRemarks: rawPunchInRemarks ||
                  punchInInputType == "remarks" ||
                  punchInInputType == "remark",
              continuePunchInRemarks: rawPunchInRemarks ||
                  continuePunchInInputType == "remarks" ||
                  continuePunchInInputType == "remark",
              punchOutRemarks: punchOutRemarks,
              mapWidget: getMap(providerValue),
              mapWidgetBuilder: (p) => getMap(p),
              locationAccuracy: providerValue.currentPosition?.accuracy,
              locationError: providerValue.locationError,
              isSearchingBranch: searchingForBranch,
              isSearchingBranchGetter: () => searchingForBranch,
              isLocationReady: providerValue.currentPosition != null &&
                  !searchingForBranch,
              onRefreshLocation: () async {
                debugPrint("[CustomForm] onRefreshLocation callback invoked");
                await _getCurrentLocation(context, toastOnError: true);
                if (providerValue.locationError == null &&
                    providerValue.currentPosition != null) {
                  debugPrint("[CustomForm] Re-finding nearest branch after refresh...");
                  await _findNearestBranch(providerValue);
                }
                if (mapController != null) {
                  debugPrint("[CustomForm] Animating camera to refreshed position");
                  _loadMapController(mapController!, providerValue, true);
                }
              },
              onRetryLocation: () async {
                debugPrint("[CustomForm] onRetryLocation callback invoked");
                providerValue.resetCurrentPosition();
                await _getCurrentLocation(context);
                if (providerValue.locationError == null &&
                    providerValue.currentPosition != null) {
                  debugPrint("[CustomForm] Finding nearest branch on retry...");
                  await _findNearestBranch(providerValue);
                }
                if (mapController != null) {
                  debugPrint("[CustomForm] Animating camera on retry...");
                  _loadMapController(mapController!, providerValue, true);
                }
              },
              onConfirm: ({
                required String formId,
                required bool newPunchIn,
                required List<PunchCustomFormField> fields,
                required Map<String, dynamic> fieldValues,
                required Map<String, PickedFileResult?> fileValues,
              }) =>
                  _submitCustomPunch(
                formId: formId,
                newPunchIn: newPunchIn,
                fields: fields,
                fieldValues: fieldValues,
                fileValues: fileValues,
                image: selfieImage,
                isPunchOut: isPunchOut,
              ),
              onStandardConfirm: ({
                required bool newPunchIn,
                required String remark,
                String? attachmentFileName,
                dynamic attachment,
              }) =>
                  _submitPunch(
                newPunchIn: newPunchIn,
                image: selfieImage,
                remark: remark,
                attachmentFileName: attachmentFileName,
                attachment: attachment,
                showErrorDialog: false,
              ),
            );
          },
        ),
      ),
    );
  }

  Future<PunchResult> _submitCustomPunch({
    required String formId,
    required bool newPunchIn,
    required List<PunchCustomFormField> fields,
    required Map<String, dynamic> fieldValues,
    required Map<String, PickedFileResult?> fileValues,
    dynamic image,
    required bool isPunchOut,
  }) async {
    final prefs = await SharedPreferences.getInstance();
    final savedDirection = prefs.getString('direction') ?? direction;
    if (mounted) setState(() => direction = savedDirection);

    final provider = Provider.of<HomeScreenProvider>(context, listen: false);
    Position? position = provider.currentPosition;
    if (position == null) {
      try {
        position = await Geolocator.getCurrentPosition(
          desiredAccuracy: LocationAccuracy.best,
        ).timeout(const Duration(seconds: 30));
        provider.setCurrentPosition(position);
      } catch (e) {
        debugPrint('[PunchFlowMixin] Custom punch fallback location fetch failed: $e');
      }
    }

    final dir = isPunchOut ? 'out' : 'in';

    final result = await PunchService().submitCustomForm(
      direction: dir,
      newPunchIn: newPunchIn,
      position: position,
      image: image,
      formId: formId,
      fields: fields,
      fieldValues: fieldValues,
      fileValues: fileValues,
    );

    if (result.success) {
      prefs.setBool('updateCalendar3Days', true);
      dashboardChecks();
      if (showUserWorkingHours) {
        getUserTimeLog().catchError((_) {});
      }
      await attendanceStatusApiCall();
    }

    return result;
  }

  void callPunchInWithMap(File? finalImage) {
    final bool hasCustomForm = punchInInputType == "custom_form" ||
        (_isContinuePunchEnabled && continuePunchInInputType == "custom_form");
    if (hasCustomForm) {
      if (mounted) setState(() => showLoader = false);
      _openPunchCustomForm(isPunchOut: false, selfieImage: finalImage);
    } else {
      _openPunchDialog(isPunchOut: false, selfieImage: finalImage);
    }
  }

  void callPunchOutWithMap(File? finalImage) {
    if (punchOutInputType == "custom_form") {
      if (mounted) setState(() => showLoader = false);
      _openPunchCustomForm(isPunchOut: true, selfieImage: finalImage);
    } else {
      _openPunchDialog(isPunchOut: true, selfieImage: finalImage);
    }
  }

  // ---------------------------------------------------------------------------
  // API SUBMISSION
  // ---------------------------------------------------------------------------

  Future<PunchResult> _submitPunch({
    required bool newPunchIn,
    dynamic image,
    String remark = '',
    String? attachmentFileName,
    dynamic attachment,
    bool showErrorDialog = true,
  }) async {
    if (!mounted) {
      return PunchResult.error('Screen closed');
    }
    setState(() => showLoader = true);

    final prefs = await SharedPreferences.getInstance();
    final savedDirection = prefs.getString('direction') ?? direction;
    if (mounted) setState(() => direction = savedDirection);

    final provider = Provider.of<HomeScreenProvider>(context, listen: false);
    Position? position = provider.currentPosition;

    if (position == null) {
      try {
        position = await Geolocator.getCurrentPosition(
          desiredAccuracy: LocationAccuracy.best,
        ).timeout(const Duration(seconds: 30));
        provider.setCurrentPosition(position);
      } catch (e) {
        debugPrint('[PunchFlowMixin] Fallback location fetch failed: $e');
      }
    }

    if (position == null) {
      if (mounted) setState(() => showLoader = false);
      return PunchResult.error('Position is unavailable');
    }

    final result = await PunchService().submit(
      direction: direction,
      newPunchIn: newPunchIn,
      position: position,
      image: image,
      remark: remark,
      attachmentFileName: attachmentFileName,
      attachment: attachment,
    );

    if (!mounted) return result;

    if (result.success) {
      prefs.setBool('updateCalendar3Days', true);
      dashboardChecks();
      if (showUserWorkingHours) {
        getUserTimeLog().catchError((_) {});
      }
      await attendanceStatusApiCall();
    } else {
      if (showErrorDialog) {
        showPunchErrorDialog(context, result.message);
      }
    }

    if (mounted) setState(() => showLoader = false);
    return result;
  }

}
