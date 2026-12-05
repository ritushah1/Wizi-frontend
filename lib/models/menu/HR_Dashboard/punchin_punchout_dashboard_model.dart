class PunchinAndPunchOutDashboardModel {
  int? status;
  List<Data>? data;

  PunchinAndPunchOutDashboardModel({this.status, this.data});

  PunchinAndPunchOutDashboardModel.fromJson(Map<String, dynamic> json) {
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
  int? totalActive;
  int? totalPunchin;
  int? totalNotPunchin;
  int? totalPunchout;

  Data({this.totalActive, this.totalPunchin, this.totalNotPunchin, this.totalPunchout});

  Data.fromJson(Map<String, dynamic> json) {
    totalActive = json['total_active'];
    totalPunchin = json['total_punchin'];
    totalNotPunchin = json['total_not_punchin'];
    totalPunchout = json['total_punchout'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['total_active'] = this.totalActive;
    data['total_punchin'] = this.totalPunchin;
    data['total_not_punchin'] = this.totalNotPunchin;
    data['total_punchout'] = this.totalPunchout;
    return data;
  }
}
