class ShowOvertimeData_Model {
  int? status;
  List<ShowDataOverTime>? data;

  ShowOvertimeData_Model({this.status, this.data});

  ShowOvertimeData_Model.fromJson(Map<String, dynamic> json) {
    status = json['status'];
    if (json['data'] != null) {
      data = <ShowDataOverTime>[];
      json['data'].forEach((v) {
        data!.add(new ShowDataOverTime.fromJson(v));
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

class ShowDataOverTime {
  int? authstatus;
  String? remarks;
  String? username;

  ShowDataOverTime({this.authstatus, this.remarks, this.username});

  ShowDataOverTime.fromJson(Map<String, dynamic> json) {
    authstatus = json['authstatus'];
    remarks = json['remarks'];
    username = json['username'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['authstatus'] = this.authstatus;
    data['remarks'] = this.remarks;
    data['username'] = this.username;
    return data;
  }
}
