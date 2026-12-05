class TrackingReportModel {
  int? status;
  List<Data>? data;
  int? totalcount;

  TrackingReportModel({this.status, this.data, this.totalcount});

  TrackingReportModel.fromJson(Map<String, dynamic> json) {
    status = json['status'];
    if (json['data'] != null) {
      data = <Data>[];
      json['data'].forEach((v) {
        data!.add(new Data.fromJson(v));
      });
    }
    totalcount = json['totalcount'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['status'] = this.status;
    if (this.data != null) {
      data['data'] = this.data!.map((v) => v.toJson()).toList();
    }
    data['totalcount'] = this.totalcount;
    return data;
  }
}

class Data {
  String? lattitude;
  String? longitude;
  String? address;
  String? trackDatetime;
  String? battery;
  String? gps;
  String? wifi;
  String? mobileName;
  String? type;
  UserMaster? userMaster;

  Data(
      {this.lattitude,
      this.longitude,
      this.address,
      this.trackDatetime,
      this.battery,
      this.gps,
      this.wifi,
      this.mobileName,
      this.type,
      this.userMaster});

  Data.fromJson(Map<String, dynamic> json) {
    lattitude = json['Lattitude'];
    longitude = json['Longitude'];
    address = json['Address'];
    trackDatetime = json['Track_datetime'];
    battery = json['Battery'];
    gps = json['Gps'];
    wifi = json['Wifi'];
    mobileName = json['Mobile_name'];
    type = json['type'];
    userMaster = json['userMaster'] != null ? new UserMaster.fromJson(json['userMaster']) : null;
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
    if (this.userMaster != null) {
      data['userMaster'] = this.userMaster!.toJson();
    }
    return data;
  }
}

class UserMaster {
  String? displayName;
  String? userNumber;

  UserMaster({this.displayName, this.userNumber});

  UserMaster.fromJson(Map<String, dynamic> json) {
    displayName = json['displayName'];
    userNumber = json['userNumber'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['displayName'] = this.displayName;
    data['userNumber'] = this.userNumber;
    return data;
  }
}
