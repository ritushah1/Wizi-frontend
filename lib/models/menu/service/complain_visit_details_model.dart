class ComplainVisitDataDetailsModel {
  int? status;
  String? message;
  Data? data;

  ComplainVisitDataDetailsModel({this.status, this.message, this.data});

  ComplainVisitDataDetailsModel.fromJson(Map<String, dynamic> json) {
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
  int? count;
  List<Rows>? rows;

  Data({this.count, this.rows});

  Data.fromJson(Map<String, dynamic> json) {
    count = json['count'];
    if (json['rows'] != null) {
      rows = <Rows>[];
      json['rows'].forEach((v) {
        rows!.add(new Rows.fromJson(v));
      });
    }
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['count'] = this.count;
    if (this.rows != null) {
      data['rows'] = this.rows!.map((v) => v.toJson()).toList();
    }
    return data;
  }
}

class Rows {
  String? complainVisitLogId;
  String? complainVisitId;
  String? checkInDateTime;
  String? checkInLatitude;
  String? checkInLongitude;
  String? checkOutDateTime;
  String? checkOutLatitude;
  String? checkOutLongitude;
  String? remark;
  int? status;
  dynamic? createdBy;
  dynamic? updatedBy;
  dynamic? deletedBy;
  String? createdAt;
  String? updatedAt;

  Rows(
      {this.complainVisitLogId,
        this.complainVisitId,
        this.checkInDateTime,
        this.checkInLatitude,
        this.checkInLongitude,
        this.checkOutDateTime,
        this.checkOutLatitude,
        this.checkOutLongitude,
        this.remark,
        this.status,
        this.createdBy,
        this.updatedBy,
        this.deletedBy,
        this.createdAt,
        this.updatedAt});

  Rows.fromJson(Map<String, dynamic> json) {
    complainVisitLogId = json['complainVisitLogId'];
    complainVisitId = json['complainVisitId'];
    checkInDateTime = json['checkInDateTime'];
    checkInLatitude = json['checkInLatitude'];
    checkInLongitude = json['checkInLongitude'];
    checkOutDateTime = json['checkOutDateTime'];
    checkOutLatitude = json['checkOutLatitude'];
    checkOutLongitude = json['checkOutLongitude'];
    remark = json['remark'];
    status = json['status'];
    createdBy = json['createdBy'];
    updatedBy = json['updatedBy'];
    deletedBy = json['deletedBy'];
    createdAt = json['createdAt'];
    updatedAt = json['updatedAt'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['complainVisitLogId'] = this.complainVisitLogId;
    data['complainVisitId'] = this.complainVisitId;
    data['checkInDateTime'] = this.checkInDateTime;
    data['checkInLatitude'] = this.checkInLatitude;
    data['checkInLongitude'] = this.checkInLongitude;
    data['checkOutDateTime'] = this.checkOutDateTime;
    data['checkOutLatitude'] = this.checkOutLatitude;
    data['checkOutLongitude'] = this.checkOutLongitude;
    data['remark'] = this.remark;
    data['status'] = this.status;
    data['createdBy'] = this.createdBy;
    data['updatedBy'] = this.updatedBy;
    data['deletedBy'] = this.deletedBy;
    data['createdAt'] = this.createdAt;
    data['updatedAt'] = this.updatedAt;
    return data;
  }
}
