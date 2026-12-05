import 'package:google_maps_flutter/google_maps_flutter.dart';

class TrackingDataModel {
  int? status;
  String? message;
  Data? data;

  TrackingDataModel({this.status, this.message, this.data});

  TrackingDataModel.fromJson(Map<String, dynamic> json) {
    status = json['status'];
    message = json['message'];
    data = json['data'] != null ? new Data.fromJson(json['data']) : null;
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['status'] = this.status;
    data['message'] = this.message;
    if (this.data != null) {
      data['data'] = this.data!.toJson();
    }
    return data;
  }
}

class Data {
  List<Tracking>? tracking;
  List<TrackingPoints>? trackingPoints;
  String? trackingKM;
  String? trackingOpenSourceKM;
  String? user;
  dynamic totalVisit;
  dynamic totalExpense;
  bool? showOpenSourceDistance;
  bool? showHarversineDistance;
  List<OpenSourceTrackingPoints>? openSourceTrackingPoints;
  bool? showServiceCount;
  dynamic totalServiceVisits;

  Data(
      {this.tracking,
      this.trackingPoints,
      this.trackingKM,
      this.trackingOpenSourceKM,
      this.user,
      this.totalVisit,
      this.totalExpense,
      this.showOpenSourceDistance,
      this.showHarversineDistance,
      this.openSourceTrackingPoints,
      this.showServiceCount,
      this.totalServiceVisits});

  Data.fromJson(Map<String, dynamic> json) {
    if (json['tracking'] != null) {
      tracking = <Tracking>[];
      json['tracking'].forEach((v) {
        tracking!.add(new Tracking.fromJson(v));
      });
    }
    if (json['trackingPoints'] != null) {
      trackingPoints = <TrackingPoints>[];
      json['trackingPoints'].forEach((v) {
        trackingPoints!.add(new TrackingPoints.fromJson(v));
      });
    }
    trackingKM = json['trackingKM'];
    trackingOpenSourceKM = json['trackingOpenSourceKM'];
    user = json['user'];
    totalVisit = json['totalVisit']?.toString();
    totalExpense = json['totalExpense']?.toString();
    showOpenSourceDistance = json['showOpenSourceDistance'];
    showHarversineDistance = json['showHarversineDistance'];
    if (json['openSourceTrackingPoints'] != null) {
      openSourceTrackingPoints = <OpenSourceTrackingPoints>[];
      json['openSourceTrackingPoints'].forEach((v) {
        openSourceTrackingPoints!.add(new OpenSourceTrackingPoints.fromJson(v));
      });
    }
    showServiceCount = json['showServiceCount'];
    totalServiceVisits = json['totalServiceVisits'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    if (this.tracking != null) {
      data['tracking'] = this.tracking!.map((v) => v.toJson()).toList();
    }
    if (this.trackingPoints != null) {
      data['trackingPoints'] = this.trackingPoints!.map((v) => v.toJson()).toList();
    }
    data['trackingKM'] = this.trackingKM;
    data['trackingOpenSourceKM'] = this.trackingOpenSourceKM;
    data['user'] = this.user;
    data['totalVisit'] = this.totalVisit;
    data['totalExpense'] = this.totalExpense;
    data['showOpenSourceDistance'] = this.showOpenSourceDistance;
    data['showHarversineDistance'] = this.showHarversineDistance;
    if (this.openSourceTrackingPoints != null) {
      data['openSourceTrackingPoints'] = this.openSourceTrackingPoints!.map((v) => v.toJson()).toList();
    }
    return data;
  }
}

class Tracking {
  String? lattitude;
  String? longitude;
  String? address;
  String? trackDatetime;
  String? battery;
  String? gps;
  String? wifi;
  String? mobileName;
  String? type;
  String? developerMode;
  String? geofence;
  dynamic accuracy;
  String? batteryOptimization;
  String? batterySaver;
  Tracking({
    this.lattitude,
    this.longitude,
    this.address,
    this.trackDatetime,
    this.battery,
    this.gps,
    this.wifi,
    this.mobileName,
    this.type,
    this.developerMode,
    this.geofence,
    this.accuracy,
    this.batteryOptimization,
    this.batterySaver,
  });

  Tracking.fromJson(Map<String, dynamic> json) {
    lattitude = json['Lattitude'];
    longitude = json['Longitude'];
    address = json['Address'];
    trackDatetime = json['Track_datetime'];
    battery = json['Battery'];
    gps = json['Gps'];
    wifi = json['Wifi'];
    mobileName = json['Mobile_name'];
    type = json['type'];
    developerMode = json['developerMode'];
    geofence = json['geofence'];
    accuracy = json['accuracy'];
    batteryOptimization = json['batteryOptimization'];
    batterySaver = json['batterySaver'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['Lattitude'] = this.lattitude;
    data['Longitude'] = this.longitude;
    data['Address'] = this.address;
    data['Track_datetime'] = this.trackDatetime;
    data['Battery'] = this.battery;
    data['Gps'] = this.gps;
    data['Wifi'] = this.wifi;
    data['Mobile_name'] = this.mobileName;
    data['type'] = this.type;
    data['developerMode'] = this.developerMode;
    data['geofence'] = this.geofence;
    data['accuracy'] = this.accuracy;
    data['batteryOptimization'] = this.batteryOptimization;
    data['batterySaver'] = this.batterySaver;
    return data;
  }
}

class TrackingPoints {
  String? address;
  String? time;
  String? type;
  String? battery;
  String? gps;
  String? wifi;
  String? developerMode;
  String? mobileName;
  String? geofence;
  dynamic accuracy;
  String? batteryOptimization;
  String? batterySaver;

  TrackingPoints(
      {this.address,
      this.time,
      this.type,
      this.battery,
      this.gps,
      this.wifi,
      this.developerMode,
      this.mobileName,
      this.geofence,
      this.accuracy,
      this.batteryOptimization,
      this.batterySaver});

  TrackingPoints.fromJson(Map<String, dynamic> json) {
    address = json['address'];
    time = json['time'];
    type = json['type'];
    battery = json['battery'];
    gps = json['gps'];
    wifi = json['wifi'];
    developerMode = json['developerMode'];
    mobileName = json['mobile_name'];
    geofence = json['geofence'];
    accuracy = json['accuracy'];
    batteryOptimization = json['batteryOptimization'];
    batterySaver = json['batterySaver'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['address'] = this.address;
    data['time'] = this.time;
    data['type'] = this.type;
    data['battery'] = this.battery;
    data['gps'] = this.gps;
    data['wifi'] = this.wifi;
    data['developerMode'] = this.developerMode;
    data['mobile_name'] = this.mobileName;
    data['geofence'] = this.geofence;
    data['accuracy'] = this.accuracy;
    data['batteryOptimization'] = this.batteryOptimization;
    data['batterySaver'] = this.batterySaver;
    return data;
  }
}

class LatLongData {
  LatLng? latLng;
  Tracking? tracking;
  String? type;

  LatLongData({this.latLng, this.tracking, this.type});
}

class OpenSourceTrackingPoints {
  double? longitude;
  double? lattitude;

  OpenSourceTrackingPoints({this.longitude, this.lattitude});

  OpenSourceTrackingPoints.fromJson(Map<String, dynamic> json) {
    longitude = json['Longitude'];
    lattitude = json['Lattitude'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['Longitude'] = this.longitude;
    data['Lattitude'] = this.lattitude;
    return data;
  }
}
