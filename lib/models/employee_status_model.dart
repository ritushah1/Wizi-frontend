class EmployeeStatusModel {
  int? status;
  List<Data>? data;

  EmployeeStatusModel({this.status, this.data});

  EmployeeStatusModel.fromJson(Map<String, dynamic> json) {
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
  int? totalEmployee;
  int? totalActive;
  int? totalDeactive;
  int? totalLeftEmployee;

  Data({this.totalEmployee, this.totalActive, this.totalDeactive, this.totalLeftEmployee});

  Data.fromJson(Map<String, dynamic> json) {
    totalEmployee = json['total_employee'];
    totalActive = json['total_active'];
    totalDeactive = json['total_deactive'];
    totalLeftEmployee = json['total_left_employee'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['total_employee'] = this.totalEmployee;
    data['total_active'] = this.totalActive;
    data['total_deactive'] = this.totalDeactive;
    data['total_left_employee'] = this.totalLeftEmployee;
    return data;
  }
}
