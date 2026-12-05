class AttendanceStatusModel {
  int? status;
  String? message;
  Data? data;
  bool? continuePunchIN;
  List<String>? userFaces;
  List<String>? facePhotoArray;

  AttendanceStatusModel(
      {this.status, this.message, this.data, this.continuePunchIN, this.userFaces, this.facePhotoArray});

  AttendanceStatusModel.fromJson(Map<String, dynamic> json) {
    status = json['status'];
    message = json['message'];
    data = json['data'] != null ? new Data.fromJson(json['data']) : null;
    continuePunchIN = json['continuePunchIN'];
    userFaces = json['userFaces'] == null ? [] : json['userFaces']?.cast<String>();
    facePhotoArray = json['facePhotoArray'] == null ? null : json['facePhotoArray']?.cast<String>();
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['status'] = this.status;
    data['message'] = this.message;
    if (this.data != null) {
      data['data'] = this.data!.toJson();
    }
    data['continuePunchIN'] = this.continuePunchIN;
    data['userFaces'] = this.userFaces;
    data['facePhotoArray'] = this.facePhotoArray;
    return data;
  }
}

class Data {
  InData? inData;
  InData? outData;

  Data({this.inData, this.outData});

  Data.fromJson(Map<String, dynamic> json) {
    inData = json['In_Data'] != null ? new InData.fromJson(json['In_Data']) : null;
    outData = json['Out_Data'] != null ? new InData.fromJson(json['Out_Data']) : null;
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    if (this.inData != null) {
      data['In_Data'] = this.inData!.toJson();
    }
    if (this.outData != null) {
      data['Out_Data'] = this.outData!.toJson();
    }
    return data;
  }
}

class InData {
  String? logDateTime;
  String? direction;
  String? address;

  InData({this.logDateTime, this.direction, this.address});

  InData.fromJson(Map<String, dynamic> json) {
    logDateTime = json['logDateTime'];
    direction = json['direction'];
    address = json['address'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['logDateTime'] = this.logDateTime;
    data['direction'] = this.direction;
    data['address'] = this.address;
    return data;
  }
}
