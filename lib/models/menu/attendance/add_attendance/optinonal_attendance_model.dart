class OptionalAttendanceModel {
  int? status;
  List<Data>? data;

  OptionalAttendanceModel({this.status, this.data});

  OptionalAttendanceModel.fromJson(Map<String, dynamic> json) {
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
  String? weekoffHolidayTranID;
  String? companyMasterID;
  String? userMasterID;
  int? yearMonth;
  String? date;
  String? dayName;
  int? value;
  String? tableName;
  bool? optionalHoliday;
  String? createdAt;
  String? updatedAt;

  Data(
      {this.weekoffHolidayTranID,
      this.companyMasterID,
      this.userMasterID,
      this.yearMonth,
      this.date,
      this.dayName,
      this.value,
      this.tableName,
      this.optionalHoliday,
      this.createdAt,
      this.updatedAt});

  Data.fromJson(Map<String, dynamic> json) {
    weekoffHolidayTranID = json['weekoffHolidayTranID'];
    companyMasterID = json['companyMasterID'];
    userMasterID = json['userMasterID'];
    yearMonth = json['yearMonth'];
    date = json['date'];
    dayName = json['dayName'];
    value = json['value'];
    tableName = json['tableName'];
    optionalHoliday = json['optionalHoliday'];
    createdAt = json['createdAt'];
    updatedAt = json['updatedAt'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['weekoffHolidayTranID'] = this.weekoffHolidayTranID;
    data['companyMasterID'] = this.companyMasterID;
    data['userMasterID'] = this.userMasterID;
    data['yearMonth'] = this.yearMonth;
    data['date'] = this.date;
    data['dayName'] = this.dayName;
    data['value'] = this.value;
    data['tableName'] = this.tableName;
    data['optionalHoliday'] = this.optionalHoliday;
    data['createdAt'] = this.createdAt;
    data['updatedAt'] = this.updatedAt;
    return data;
  }
}
