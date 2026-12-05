class MonthlyLeaveAddedModel {
  int? status;
  List<Data>? data;

  MonthlyLeaveAddedModel({this.status, this.data});

  MonthlyLeaveAddedModel.fromJson(Map<String, dynamic> json) {
    status = json['status'];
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
    if (this.data != null) {
      data['data'] = this.data!.map((v) => v.toJson()).toList();
    }
    return data;
  }
}

class Data {
  String? yearMM;
  dynamic leaveAddNew;
  dynamic hrLeaveTypeLeaveMasterLeaveID;
  String? hrLeaveTypeLeaveMasterLeaveName;
  String? hrLeaveTypeLeaveMasterLeaveDesc;

  Data(
      {this.yearMM,
      this.leaveAddNew,
      this.hrLeaveTypeLeaveMasterLeaveID,
      this.hrLeaveTypeLeaveMasterLeaveName,
      this.hrLeaveTypeLeaveMasterLeaveDesc});

  Data.fromJson(Map<String, dynamic> json) {
    yearMM = json['YearMM'];
    leaveAddNew = json['LeaveAddNew'];

    hrLeaveTypeLeaveMasterLeaveID = json['hrLeaveType.LeaveMaster.LeaveID'];
    hrLeaveTypeLeaveMasterLeaveName = json['hrLeaveType.LeaveMaster.LeaveName'];
    hrLeaveTypeLeaveMasterLeaveDesc = json['hrLeaveType.LeaveMaster.LeaveDesc'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();

    data['YearMM'] = this.yearMM;
    data['LeaveAddNew'] = this.leaveAddNew;

    data['hrLeaveType.LeaveMaster.LeaveID'] = this.hrLeaveTypeLeaveMasterLeaveID;
    data['hrLeaveType.LeaveMaster.LeaveName'] = this.hrLeaveTypeLeaveMasterLeaveName;
    data['hrLeaveType.LeaveMaster.LeaveDesc'] = this.hrLeaveTypeLeaveMasterLeaveDesc;
    return data;
  }
}
