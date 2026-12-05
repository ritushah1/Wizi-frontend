import 'dart:convert';

LeaveDataModel leaveDataModelFromJson(String str) => LeaveDataModel.fromJson(json.decode(str));

String leaveDataModelToJson(LeaveDataModel data) => json.encode(data.toJson());

class LeaveDataModel {
  LeaveDataModel({
    this.status,
    this.data,
  });

  int? status;
  LeaveData? data;

  factory LeaveDataModel.fromJson(Map<String, dynamic> json) => LeaveDataModel(
        status: json["status"],
        data: LeaveData.fromJson(json["data"]),
      );

  Map<String, dynamic> toJson() => {
        "status": status,
        "data": data!.toJson(),
      };
}

class LeaveData {
  LeaveData({
    this.userLeaveApplicationId,
    this.leaveTranId,
    this.userMasterId,
    this.companyMasterId,
    this.dayType,
    this.attachment,
    this.fromDate,
    this.toDate,
    this.leaveDays,
    this.remark,
    this.authorizationStatus,
    this.createBy,
    this.updateBy,
    this.createByIp,
    this.updateByIp,
    this.status,
    this.createdAt,
    this.updatedAt,
  });

  String? userLeaveApplicationId;
  String? leaveTranId;
  String? userMasterId;
  String? companyMasterId;
  String? dayType;
  String? attachment;
  DateTime? fromDate;
  DateTime? toDate;
  String? leaveDays;
  String? remark;
  dynamic authorizationStatus;
  String? createBy;
  dynamic updateBy;
  String? createByIp;
  dynamic updateByIp;
  int? status;
  DateTime? createdAt;
  DateTime? updatedAt;

  factory LeaveData.fromJson(Map<String, dynamic> json) => LeaveData(
        userLeaveApplicationId: json["UserLeaveApplicationID"],
        leaveTranId: json["LeaveTranId"],
        userMasterId: json["userMasterID"],
        companyMasterId: json["companyMasterID"],
        dayType: json["DayType"],
        fromDate: DateTime.parse(json["FromDate"]),
        toDate: DateTime.parse(json["ToDate"]),
        leaveDays: json["LeaveDays"],
        remark: json["Remark"],
        authorizationStatus: json["authorizationStatus"],
        createBy: json["createBy"],
        updateBy: json["updateBy"],
        createByIp: json["createByIp"],
        updateByIp: json["updateByIp"],
        status: json["status"],
    attachment: json["attachment"],
      );

  Map<String, dynamic> toJson() => {
        "UserLeaveApplicationID": userLeaveApplicationId,
        "LeaveTranId": leaveTranId,
        "userMasterID": userMasterId,
        "companyMasterID": companyMasterId,
        "DayType": dayType,
        "FromDate": fromDate,
        "ToDate": toDate,
        "LeaveDays": leaveDays,
        "Remark": remark,
        "authorizationStatus": authorizationStatus,
        "createBy": createBy,
        "updateBy": updateBy,
        "createByIp": createByIp,
        "updateByIp": updateByIp,
        "status": status,
        "attachment": attachment,
      };
}
