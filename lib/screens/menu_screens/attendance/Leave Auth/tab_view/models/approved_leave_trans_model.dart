class ApprovedLeaveTransactionModel {
  int? status;
  int? totalCount;
  List<Data>? data;

  ApprovedLeaveTransactionModel({this.status, this.totalCount, this.data});

  ApprovedLeaveTransactionModel.fromJson(Map<String, dynamic> json) {
    status = json['status'];
    totalCount = json['totalCount'];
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
    data['totalCount'] = this.totalCount;
    if (this.data != null) {
      data['data'] = this.data!.map((v) => v.toJson()).toList();
    }
    return data;
  }
}

class Data {
  String? leaveName;
  dynamic days;
  String? date;
  String? status;
  String? createBy;
  String? updateBy;
  String? createdOn;
  String? updatedOn;

  Data(
      {this.leaveName,
        this.days,
        this.date,
        this.status,
        this.createBy,
        this.updateBy,
        this.createdOn,
        this.updatedOn});

  Data.fromJson(Map<String, dynamic> json) {
    leaveName = json['LeaveName'];
    days = json['Days']?.toString();
    date = json['Date'];
    status = json['Status'];
    createBy = json['Create By'];
    updateBy = json['Update By'];
    createdOn = json['Created On'];
    updatedOn = json['Updated On'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['LeaveName'] = this.leaveName;
    data['Days'] = this.days;
    data['Date'] = this.date;
    data['Status'] = this.status;
    data['Create By'] = this.createBy;
    data['Update By'] = this.updateBy;
    data['Created On'] = this.createdOn;
    data['Updated On'] = this.updatedOn;
    return data;
  }
}
