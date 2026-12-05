class HrLeaveBalanceModel {
  int? status;
  List<Data>? data;

  HrLeaveBalanceModel({this.status, this.data});

  HrLeaveBalanceModel.fromJson(Map<String, dynamic> json) {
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
  dynamic leaveBalTranId;
  dynamic leaveTranId;
  String? userMasterID;
  String? leavename;
  String? leavedesc;
  dynamic leavebal;
  String? yearMM;

  Data(
      {this.leaveBalTranId,
      this.leaveTranId,
      this.userMasterID,
      this.leavename,
      this.leavedesc,
      this.leavebal,
      this.yearMM});

  Data.fromJson(Map<String, dynamic> json) {
    leaveBalTranId = json['LeaveBalTranId'];
    leaveTranId = json['LeaveTranId'];
    userMasterID = json['userMasterID'];
    leavename = json['leavename'];
    leavedesc = json['leavedesc'];
    leavebal = json['leavebal'];
    yearMM = json['YearMM'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['LeaveBalTranId'] = this.leaveBalTranId;
    data['LeaveTranId'] = this.leaveTranId;
    data['userMasterID'] = this.userMasterID;
    data['leavename'] = this.leavename;
    data['leavedesc'] = this.leavedesc;
    data['leavebal'] = this.leavebal;
    data['YearMM'] = this.yearMM;
    return data;
  }
}
