class SummaryTrackingModel {
  int? status;
  String? message;
  List<Data>? data;

  SummaryTrackingModel({this.status, this.message, this.data});

  SummaryTrackingModel.fromJson(Map<String, dynamic> json) {
    status = json['status'];
    message = json['message'];
    if (json['data'] != null) {
      data = <Data>[];
      json['data'].forEach((v) {
        data!.add(new Data.fromJson(v));
      });
    }
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['status'] = this.status;
    data['message'] = this.message;
    if (this.data != null) {
      data['data'] = this.data!.map((v) => v.toJson()).toList();
    }
    return data;
  }
}

class Data {
  String? address;
  String? time;
  String? type;
  String? battery;
  String? gps;
  String? wifi;
  String? mobileName;
  String? developerMode;
  String? geofence;
  dynamic accuracy;
  String? batteryOptimization;
  String? batterySaver;

  Data(
      {this.address,
      this.time,
      this.type,
      this.battery,
      this.gps,
      this.wifi,
      this.mobileName,
      this.developerMode,
      this.geofence,
      this.accuracy,
      this.batteryOptimization,
      this.batterySaver});

  Data.fromJson(Map<String, dynamic> json) {
    address = json['address'];
    time = json['time'];
    type = json['type'];
    battery = json['battery'];
    gps = json['gps'];
    wifi = json['wifi'];
    mobileName = json['mobile_name'];
    developerMode = json['developerMode'];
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
    data['mobile_name'] = this.mobileName;
    data['developerMode'] = this.developerMode;
    data['geofence'] = this.geofence;
    data['accuracy'] = this.accuracy;
    data['batteryOptimization'] = this.batteryOptimization;
    data['batterySaver'] = this.batterySaver;
    return data;
  }
}
