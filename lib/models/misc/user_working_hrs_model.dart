class UserWorkingHoursModel {
  int? status;
  Data? data;

  UserWorkingHoursModel({this.status, this.data});

  UserWorkingHoursModel.fromJson(Map<String, dynamic> json) {
    status = json['status'];
    data = json['data'] != null ? Data.fromJson(json['data']) : null;
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['status'] = status;
    return data;
  }
}

class Data {
  int? userMasterID;
  String? displayName;
  String? shiftName;
  String? shiftIntime;
  String? shiftOutTime;
  dynamic totalWorkingHours;
  dynamic completeWorkingHours;
  dynamic remainingWorkingHours;
  dynamic totalWorkingMinutes;
  dynamic completeWorkingMinutes;
  dynamic remainingWorkingMinutes;
  String? completeWorkingTime;
  String? remainingWorkingTime;
  dynamic outHrs;

  Data(
      {this.userMasterID,
      this.displayName,
      this.shiftName,
      this.shiftIntime,
      this.shiftOutTime,
      this.totalWorkingHours,
      this.completeWorkingHours,
      this.remainingWorkingHours,
      this.totalWorkingMinutes,
      this.completeWorkingMinutes,
      this.remainingWorkingMinutes,
      this.completeWorkingTime,
      this.remainingWorkingTime,
      this.outHrs});

  Data.fromJson(Map<String, dynamic> json) {
    userMasterID = json['userMasterID'];
    displayName = json['displayName'];
    shiftName = json['shiftName'];
    shiftIntime = json['shiftIntime'];
    shiftOutTime = json['shiftOutTime'];
    totalWorkingHours = json['totalWorkingHours'];
    completeWorkingHours = json['completeWorkingHours'];
    remainingWorkingHours = json['remainingWorkingHours'];
    totalWorkingMinutes = json['totalWorkingMinutes'];
    completeWorkingMinutes = json['completeWorkingMinutes'];
    remainingWorkingMinutes = json['remainingWorkingMinutes'];
    completeWorkingTime = json['completeWorkingTime'];
    remainingWorkingTime = json['remainingWorkingTime'];
    outHrs = json['outHrs'];
  }
}
