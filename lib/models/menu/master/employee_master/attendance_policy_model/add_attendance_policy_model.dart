class EmpAddAttendancePolicyModel {
  int? status;
  List<Data>? data;
  int? totalcount;

  EmpAddAttendancePolicyModel({this.status, this.data, this.totalcount});

  EmpAddAttendancePolicyModel.fromJson(Map<String, dynamic> json) {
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
  int? attendancePolicyID;
  String? attendancePolicyName;

  Data({
    this.attendancePolicyID,
    this.attendancePolicyName,
  });

  Data.fromJson(Map<String, dynamic> json) {
    attendancePolicyID = json['attendancePolicyID'];
    attendancePolicyName = json['attendancePolicyName'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['attendancePolicyID'] = this.attendancePolicyID;
    data['attendancePolicyName'] = this.attendancePolicyName;
    return data;
  }
}
