class PunchInAndPunchOutPieModel {
  int? status;
  Data? data;

  PunchInAndPunchOutPieModel({this.status, this.data});

  PunchInAndPunchOutPieModel.fromJson(Map<String, dynamic> json) {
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
  int? allActiveUser;
  int? totalPunchin;
  int? totalPunchout;
  int? totalWeekoff;
  int? totalOnLeave;
  int? totalOnHoliday;
  int? totalNotpunchin;

  Data(
      {this.allActiveUser,
      this.totalPunchin,
      this.totalPunchout,
      this.totalWeekoff,
      this.totalOnLeave,
      this.totalOnHoliday,
      this.totalNotpunchin});

  Data.fromJson(Map<String, dynamic> json) {
    allActiveUser = json['allActiveUser'];
    totalPunchin = json['total_punchin'];
    totalPunchout = json['total_punchout'];
    totalWeekoff = json['total_weekoff'];
    totalOnLeave = json['total_onLeave'];
    totalOnHoliday = json['total_onHoliday'];
    totalNotpunchin = json['total_notpunchin'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['allActiveUser'] = this.allActiveUser;
    data['total_punchin'] = this.totalPunchin;
    data['total_punchout'] = this.totalPunchout;
    data['total_weekoff'] = this.totalWeekoff;
    data['total_onLeave'] = this.totalOnLeave;
    data['total_onHoliday'] = this.totalOnHoliday;
    data['total_notpunchin'] = this.totalNotpunchin;
    return data;
  }
}
