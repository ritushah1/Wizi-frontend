class getVehicleMeterDetailsModel {
  int? status;
  List<Data>? data;
  int? totalcount;

  getVehicleMeterDetailsModel({this.status, this.data, this.totalcount});

  getVehicleMeterDetailsModel.fromJson(Map<String, dynamic> json) {
    status = json['status'];
    if (json['data'] != null) {
      data = <Data>[];
      json['data'].forEach((v) {
        data!.add(Data.fromJson(v));
      });
    }
    totalcount = json['totalcount'];
  }
}

class Data {
  String? vehicleUsageID;
  String? userMasterID;
  String? startingMeterImage;
  String? startingDateTime;
  String? endingMeterImage;
  String? endingDateTime;
  dynamic startkilometer;
  dynamic endkilometer;
  int? status;
  bool? isS3Starting;
  bool? isS3Ending;
  String? startingSignedUrl;
  String? endingSignedUrl;
  String? createBy;
  String? updateBy;
  String? vehicleType;
  UserMaster? userMaster;
  String? branchName;

  Data(
      {this.vehicleUsageID,
      this.userMasterID,
      this.startingMeterImage,
      this.startingDateTime,
      this.endingMeterImage,
      this.endingDateTime,
      this.startkilometer,
      this.endkilometer,
      this.status,
      this.isS3Starting,
      this.isS3Ending,
      this.startingSignedUrl,
      this.endingSignedUrl,
      this.createBy,
      this.updateBy,
      this.vehicleType,
      this.userMaster,
      this.branchName});

  Data.fromJson(Map<String, dynamic> json) {
    vehicleUsageID = json['vehicleUsageID'];
    userMasterID = json['userMasterID'];
    startingMeterImage = json['startingMeterImage'];
    startingDateTime = json['startingDateTime'];
    endingMeterImage = json['endingMeterImage'];
    endingDateTime = json['endingDateTime'];
    startkilometer = json['startkilometer'];
    endkilometer = json['endkilometer'];
    status = json['status'];
    isS3Starting = json['isS3Starting'];

    isS3Ending = json['isS3Ending'];
    createBy = json['createBy'];
    updateBy = json['updateBy'];
    vehicleType = json['vehicleType'];

    userMaster = json['userMaster'] != null ? new UserMaster.fromJson(json['userMaster']) : null;
    branchName = json['branchName'];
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
