class ComplainVisitCheckModel {
  int? status;
  String? message;
  Data? data;

  ComplainVisitCheckModel({this.status, this.message, this.data});

  ComplainVisitCheckModel.fromJson(Map<String, dynamic> json) {
    status = json['status'];
    message = json['message'];
    data = json['data'] != null ? new Data.fromJson(json['data']) : null;
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['status'] = this.status;
    data['message'] = this.message;
    if (this.data != null) {
      data['data'] = this.data!.toJson();
    }
    return data;
  }
}

class Data {
  String? complainVisitLogId;
  String? complainVisitId;
  String? checkInDateTime;
  String? checkInLatitude;
  String? checkInLongitude;
  String? remark;
  int? status;

  Data(
      {this.complainVisitLogId,
        this.complainVisitId,
        this.checkInDateTime,
        this.checkInLatitude,
        this.checkInLongitude,
        this.remark,
        this.status});

  Data.fromJson(Map<String, dynamic> json) {
    complainVisitLogId = json['complainVisitLogId'];
    complainVisitId = json['complainVisitId'];
    checkInDateTime = json['checkInDateTime'];
    checkInLatitude = json['checkInLatitude'];
    checkInLongitude = json['checkInLongitude'];
    remark = json['remark'];
    status = json['status'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['complainVisitLogId'] = this.complainVisitLogId;
    data['complainVisitId'] = this.complainVisitId;
    data['checkInDateTime'] = this.checkInDateTime;
    data['checkInLatitude'] = this.checkInLatitude;
    data['checkInLongitude'] = this.checkInLongitude;
    data['remark'] = this.remark;
    data['status'] = this.status;
    return data;
  }
}
