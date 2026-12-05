class MonthlyLeaveUsedModel {
  int? status;
  List<Data>? data;

  MonthlyLeaveUsedModel({this.status, this.data});

  MonthlyLeaveUsedModel.fromJson(Map<String, dynamic> json) {
    status = json['status'];
    if (json['data'] != null) {
      data = <Data>[];
      json['data'].forEach((v) {
        data!.add(Data.fromJson(v));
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

class Data {
  String? date;
  String? userLeaveDayType;
  String? userLeaveRemark;

  Data(
      {
      this.date,
      this.userLeaveDayType,
      this.userLeaveRemark});

  Data.fromJson(Map<String, dynamic> json) {
    date = json['date'];
    userLeaveDayType = json['userLeave.DayType'];
    userLeaveRemark = json['userLeave.Remark'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['date'] = date;
    data['userLeave.DayType'] = userLeaveDayType;
    data['userLeave.Remark'] = userLeaveRemark;
    return data;
  }
}
