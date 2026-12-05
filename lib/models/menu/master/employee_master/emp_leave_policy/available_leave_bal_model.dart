class AvailableLeaveBalModel {
  int? status;
  List<Data>? data;

  AvailableLeaveBalModel({this.status, this.data});

  AvailableLeaveBalModel.fromJson(Map<String, dynamic> json) {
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
  String? leaveName;
  dynamic balance;

  Data({this.leaveName, this.balance});

  Data.fromJson(Map<String, dynamic> json) {
    leaveName = json['leaveName'];
    balance = json['Balance'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['leaveName'] = this.leaveName;
    data['Balance'] = this.balance;
    return data;
  }
}
