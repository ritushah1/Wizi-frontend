class GetHrTypeLeaveModel {
  int? status;
  Data? data;

  GetHrTypeLeaveModel({this.status, this.data});

  GetHrTypeLeaveModel.fromJson(Map<String, dynamic> json) {
    status = json['status'];
    data = json['data'] != null ? new Data.fromJson(json['data']) : null;
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['status'] = this.status;
    if (this.data != null) {
      data['data'] = this.data!.toJson();
    }
    return data;
  }
}

class Data {
  int? leaveTranId;
  int? leaveID;
  int? companyMasterID;
  int? sortIndex;
  String? leaveAllow;
  bool? leaveTypeChange;

  Data(
      {this.leaveTranId,
      this.leaveID,
      this.companyMasterID,
      this.sortIndex,
      this.leaveAllow,
      this.leaveTypeChange});

  Data.fromJson(Map<String, dynamic> json) {
    leaveTranId = json['LeaveTranId'];
    leaveID = json['LeaveID'];
    companyMasterID = json['companyMasterID'];
    sortIndex = json['SortIndex'];
    leaveAllow = json['Leave_Allow'];
    leaveTypeChange = json['leaveTypeChange'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['LeaveTranId'] = this.leaveTranId;
    data['LeaveID'] = this.leaveID;
    data['companyMasterID'] = this.companyMasterID;
    data['SortIndex'] = this.sortIndex;
    data['Leave_Allow'] = this.leaveAllow;
    data['leaveTypeChange'] = this.leaveTypeChange;
    return data;
  }
}
