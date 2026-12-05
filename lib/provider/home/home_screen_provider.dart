import 'dart:typed_data';
import 'package:geolocator/geolocator.dart';
import 'package:flutter/material.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';
import 'package:hrms/services/device_capabilities.dart';

class HomeScreenProvider with ChangeNotifier {
  Position? currentPosition;
  Set<Marker>? markers = {};
  bool currentLocationMarkerExists = false;
  late Uint8List customMarker;
  bool isCircleDisplay = false;
  bool mapReady = false;
  bool isLowMemoryDevice = false;
  String? locationError;

  Future<void> initDeviceCapabilities() async {
    isLowMemoryDevice = await DeviceCapabilities.isLowEndDevice();
    notifyListeners();
  }

  setCustomMarker(Uint8List customMarker) {
    this.customMarker = customMarker;
    notifyListeners();
  }

  setCurrentPosition(Position currentPosition) {
    this.currentPosition = currentPosition;
    locationError = null; // clear error on success
    notifyListeners();
  }

  resetCurrentPosition() {
    this.currentPosition = null;
    locationError = null;
    notifyListeners();
  }

  void setLocationError(String message) {
    locationError = message;
    notifyListeners();
  }

  void clearLocationError() {
    locationError = null;
    notifyListeners();
  }

  updateMarker(Marker updatedLocationMarker, String markerId) {
    markers!.removeWhere((m) => m.markerId.value == markerId);
    markers!.add(updatedLocationMarker);
    if (!this.currentLocationMarkerExists) {
      this.markers!.add(updatedLocationMarker);
    }
    notifyListeners();
  }

  clearMarker() {
    markers?.clear();
    notifyListeners();
  }

  updateMap() {
    notifyListeners();
  }

  addMarker(Marker marker) {
    this.markers!.add(marker);
    notifyListeners();
  }

  setMapReadyLoader(bool isMapReady) {
    if (isLowMemoryDevice) {
      this.mapReady = isLowMemoryDevice;
    } else {
      this.mapReady = isMapReady;
    }
    notifyListeners();
  }
}
