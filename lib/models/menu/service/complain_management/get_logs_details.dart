class GetLogDetailsModel {
  int? status;
  String? message;
  int? count;
  List<Data>? data;

  GetLogDetailsModel({this.status, this.message, this.count, this.data});

  GetLogDetailsModel.fromJson(Map<String, dynamic> json) {
    status = json['status'];
    message = json['message'];
    count = json['count'];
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
    data['message'] = this.message;
    data['count'] = this.count;
    if (this.data != null) {
      data['data'] = this.data!.map((v) => v.toJson()).toList();
    }
    return data;
  }
}

class Data {
  String? complainVisitLogId;
  String? complainManagementId;
  String? complainInwardId;
  String? checkInDateTime;
  String? checkInLatitude;
  String? checkInLongitude;
  String? checkOutDateTime;
  String? checkOutLatitude;
  String? checkOutLongitude;
  String? remark;
  int? status;
  int? createdBy;
  int? updatedBy;
  int? deletedBy;
  String? createdAt;
  String? updatedAt;

  Data(
      {this.complainVisitLogId,
        this.complainManagementId,
        this.complainInwardId,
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

  Data.fromJson(Map<String, dynamic> json) {
    complainVisitLogId = json['complainVisitLogId'];
    complainManagementId = json['complainManagementId'];
    complainInwardId = json['complainInwardId'];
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
    data['complainManagementId'] = this.complainManagementId;
    data['complainInwardId'] = this.complainInwardId;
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
