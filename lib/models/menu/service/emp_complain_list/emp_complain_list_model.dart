class EmpComplainListModel {
  int? status;
  int? total;
  List<Data>? data;

  EmpComplainListModel({this.status, this.total, this.data});

  EmpComplainListModel.fromJson(Map<String, dynamic> json) {
    status = json['status'];
    total = json['total'];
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
    data['total'] = this.total;
    if (this.data != null) {
      data['data'] = this.data!.map((v) => v.toJson()).toList();
    }
    return data;
  }
}

class Data {
  String? complainNo;
  int? complainInwardIdPK;
  int? complainManagementidpk;
  String? docDate;
  String? expectedScheduleDate;
  String? startDateTime;
  String? endDateTime;

  Data(
      {this.complainNo,
      this.complainInwardIdPK,
      this.complainManagementidpk,
      this.docDate,
      this.expectedScheduleDate,
      this.startDateTime,
      this.endDateTime});

  Data.fromJson(Map<String, dynamic> json) {
    complainNo = json['complainNo'];
    complainInwardIdPK = json['complainInwardIdPK'];
    complainManagementidpk = json['ComplainManagementidpk'];
    docDate = json['DocDate'];
    expectedScheduleDate = json['ExpectedScheduleDate'];
    startDateTime = json['StartDateTime'];
    endDateTime = json['EndDateTime'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['complainNo'] = this.complainNo;
    data['complainInwardIdPK'] = this.complainInwardIdPK;
    data['ComplainManagementidpk'] = this.complainManagementidpk;
    data['DocDate'] = this.docDate;
    data['ExpectedScheduleDate'] = this.expectedScheduleDate;
    data['StartDateTime'] = this.startDateTime;
    data['EndDateTime'] = this.endDateTime;
    return data;
  }
}
