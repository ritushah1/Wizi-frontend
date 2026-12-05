class LeaveBalanceModel {
  int? status;
  List<Data>? data;

  LeaveBalanceModel({this.status, this.data});

  LeaveBalanceModel.fromJson(Map<String, dynamic> json) {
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
  dynamic userMasterID;
  String? leaveName;
  String? leaveDesc;
  int? leaveTranId;
  int? leaveID;
  dynamic balance;

  Data(
      {this.userMasterID,
      this.leaveName,
      this.leaveDesc,
      this.leaveTranId,
      this.leaveID,
      this.balance});

  Data.fromJson(Map<String, dynamic> json) {
    userMasterID = json['userMasterID'];
    leaveName = json['leaveName'];
    leaveDesc = json['LeaveDesc'];
    leaveTranId = json['LeaveTranId'];
    leaveID = json['LeaveID'];
    balance = json['Balance'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['userMasterID'] = this.userMasterID;
    data['leaveName'] = this.leaveName;
    data['LeaveDesc'] = this.leaveDesc;
    data['LeaveTranId'] = this.leaveTranId;
    data['LeaveID'] = this.leaveID;
    data['Balance'] = this.balance;
    return data;
  }
}
