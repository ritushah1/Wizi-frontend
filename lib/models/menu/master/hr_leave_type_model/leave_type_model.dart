class LeaveTypeDropModel {
  int? status;
  List<Data>? data;
  int? totalcount;

  LeaveTypeDropModel({this.status, this.data, this.totalcount});

  LeaveTypeDropModel.fromJson(Map<String, dynamic> json) {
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
  int? leaveID;
  String? leaveName;
  String? leaveDesc;

  Data({
    this.leaveID,
    this.leaveName,
    this.leaveDesc,
  });

  Data.fromJson(Map<String, dynamic> json) {
    leaveID = json['LeaveID'];
    leaveName = json['LeaveName'];
    leaveDesc = json['LeaveDesc'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['LeaveID'] = this.leaveID;
    data['LeaveName'] = this.leaveName;
    data['LeaveDesc'] = this.leaveDesc;
    return data;
  }
}
