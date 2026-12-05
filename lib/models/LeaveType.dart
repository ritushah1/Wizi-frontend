class LeaveTypeModel {
  int? status;
  List<LeaveType>? data;

  LeaveTypeModel({this.status, this.data});

  LeaveTypeModel.fromJson(Map<String, dynamic> json) {
    status = json['status'];
    if (json['data'] != null) {
      data = <LeaveType>[];
      json['data'].forEach((v) {
        data!.add(LeaveType.fromJson(v));
      });
    }
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['status'] = status;
    if (this.data != null) {
      data['data'] = this.data!.map((v) => v.toJson()).toList();
    }
    return data;
  }
}

class LeaveType {
  String? leavename;
  String? leavedesc;
  int? leavetran;
  int? leaveid;

  LeaveType({this.leavename, this.leavedesc, this.leavetran, this.leaveid});

  LeaveType.fromJson(Map<String, dynamic> json) {
    leavename = json['leavename'];
    leavedesc = json['leavedesc'];
    leavetran = json['leavetran'];
    leaveid = json['leaveid'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['leavename'] = leavename;
    data['leavedesc'] = leavedesc;
    data['leavetran'] = leavetran;
    data['leaveid'] = leaveid;
    return data;
  }
}
