class PendingLeaveTransactionModel {
  int? status;
  int? totalcount;
  List<Data>? data;

  PendingLeaveTransactionModel({this.status, this.totalcount, this.data});

  PendingLeaveTransactionModel.fromJson(Map<String, dynamic> json) {
    status = json['status'];
    totalcount = json['totalcount'];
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
    data['totalcount'] = this.totalcount;
    if (this.data != null) {
      data['data'] = this.data!.map((v) => v.toJson()).toList();
    }
    return data;
  }
}

class Data {
  String? employeeName;
  String? leaveName;
  String? fromDate;
  String? toDate;
  String? totalDays;
  String? status;
  String? updateBy;
  String? createdOn;
  String? updatedOn;

  Data(
      {this.employeeName,
        this.leaveName,
        this.fromDate,
        this.toDate,
        this.totalDays,
        this.status,
        this.updateBy,
        this.createdOn,
        this.updatedOn});

  Data.fromJson(Map<String, dynamic> json) {
    employeeName = json['Employee Name'];
    leaveName = json['LeaveName'];
    fromDate = json['From Date'];
    toDate = json['To Date'];
    totalDays = json['Total Days'];
    status = json['Status'];
    updateBy = json['Update By'];
    createdOn = json['Created On'];
    updatedOn = json['Updated On'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['Employee Name'] = this.employeeName;
    data['LeaveName'] = this.leaveName;
    data['From Date'] = this.fromDate;
    data['To Date'] = this.toDate;
    data['Total Days'] = this.totalDays;
    data['Status'] = this.status;
    data['Update By'] = this.updateBy;
    data['Created On'] = this.createdOn;
    data['Updated On'] = this.updatedOn;
    return data;
  }
}
