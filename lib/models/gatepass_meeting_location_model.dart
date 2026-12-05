// ignore_for_file: unnecessary_question_mark

class GatePassMeetingLocationModel {
  int? status;
  List<LocationData>? data;

  GatePassMeetingLocationModel(key, value, {this.status, this.data});

  GatePassMeetingLocationModel.fromJson(Map<String, dynamic> json) {
    status = json['status'];
    if (json['data'] != null) {
      data = <LocationData>[];
      json['data'].forEach((v) {
        data!.add(new LocationData.fromJson(v));
      });
    }
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['status'] = this.status;
    if (this.data != null) {
      data['data'] = this.data!.map((v) => v.toJson()).toList();
    }
    return data;
  }
}

class LocationData {
  bool? isSelected;
  int? meetingPlaceid;
  String? meetingPlaceName;
  int? companyMasterID;
  int? status;
  String? createBy;
  String? createdAt;
  String? updatedAt;

  LocationData(
      {this.meetingPlaceid,
      this.meetingPlaceName,
      this.companyMasterID,
      this.status,
      this.createBy,
      this.createdAt,
      this.updatedAt});

  LocationData.fromJson(Map<String, dynamic> json) {
    meetingPlaceid = json['meetingPlaceid'];
    meetingPlaceName = json['meetingPlaceName'];
    companyMasterID = json['companyMasterID'];
    status = json['status'];
    createBy = json['createBy'];
    createdAt = json['createdAt'];
    updatedAt = json['updatedAt'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['meetingPlaceid'] = this.meetingPlaceid;
    data['meetingPlaceName'] = this.meetingPlaceName;
    data['companyMasterID'] = this.companyMasterID;
    data['status'] = this.status;
    data['createBy'] = this.createBy;
    data['createdAt'] = this.createdAt;
    data['updatedAt'] = this.updatedAt;
    return data;
  }
}
