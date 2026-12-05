class PendingComplainVisitModel {
  int? status;
  String? message;
  List<Data>? data;
  int? totalcount;

  PendingComplainVisitModel(
      {this.status, this.message, this.data, this.totalcount});

  PendingComplainVisitModel.fromJson(Map<String, dynamic> json) {
    status = json['status'];
    message = json['message'];
    if (json['data'] != null) {
      data = <Data>[];
      json['data'].forEach((v) {
        data!.add(new Data.fromJson(v));
      });
    }
    totalcount = json['totalcount'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['status'] = this.status;
    data['message'] = this.message;
    if (this.data != null) {
      data['data'] = this.data!.map((v) => v.toJson()).toList();
    }
    data['totalcount'] = this.totalcount;
    return data;
  }
}

class Data {
  String? complainVisitId;
  String? customerMasterId;
  int? assignId;
  String? visitDate;
  String? visitTime;
  String? visitStatus;
  int? companyMasterId;
  String? customerComplainId;
  String? remark;
  int? status;
  int? createdBy;
  int? updatedBy;
  int? deletedBy;
  String? createdAt;
  String? updatedAt;
  CustomerComplain? customerComplain;

  Data(
      {this.complainVisitId,
        this.customerMasterId,
        this.assignId,
        this.visitDate,
        this.visitTime,
        this.visitStatus,
        this.companyMasterId,
        this.customerComplainId,
        this.remark,
        this.status,
        this.createdBy,
        this.updatedBy,
        this.deletedBy,
        this.createdAt,
        this.updatedAt,
        this.customerComplain});

  Data.fromJson(Map<String, dynamic> json) {
    complainVisitId = json['complainVisitId'];
    customerMasterId = json['customerMasterId'];
    assignId = json['assignId'];
    visitDate = json['visitDate'];
    visitTime = json['visitTime'];
    visitStatus = json['visitStatus'];
    companyMasterId = json['companyMasterId'];
    customerComplainId = json['customerComplainId'];
    remark = json['remark'];
    status = json['status'];
    createdBy = json['createdBy'];
    updatedBy = json['updatedBy'];
    deletedBy = json['deletedBy'];
    createdAt = json['createdAt'];
    updatedAt = json['updatedAt'];
    customerComplain = json['customerComplain'] != null
        ? new CustomerComplain.fromJson(json['customerComplain'])
        : null;
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['complainVisitId'] = this.complainVisitId;
    data['customerMasterId'] = this.customerMasterId;
    data['assignId'] = this.assignId;
    data['visitDate'] = this.visitDate;
    data['visitTime'] = this.visitTime;
    data['visitStatus'] = this.visitStatus;
    data['companyMasterId'] = this.companyMasterId;
    data['customerComplainId'] = this.customerComplainId;
    data['remark'] = this.remark;
    data['status'] = this.status;
    data['createdBy'] = this.createdBy;
    data['updatedBy'] = this.updatedBy;
    data['deletedBy'] = this.deletedBy;
    data['createdAt'] = this.createdAt;
    data['updatedAt'] = this.updatedAt;
    if (this.customerComplain != null) {
      data['customerComplain'] = this.customerComplain!.toJson();
    }
    return data;
  }
}

class CustomerComplain {
  String? customerComplainId;
  String? complainTypeId;
  String? complainNo;
  String? complainDate;
  String? remark;
  String? complainStatus;
  CustomerMaster? customerMaster;

  CustomerComplain(
      {this.customerComplainId,
        this.complainTypeId,
        this.complainNo,
        this.complainDate,
        this.remark,
        this.complainStatus,
        this.customerMaster});

  CustomerComplain.fromJson(Map<String, dynamic> json) {
    customerComplainId = json['customerComplainId'];
    complainTypeId = json['complainTypeId'];
    complainNo = json['complainNo'];
    complainDate = json['complainDate'];
    remark = json['remark'];
    complainStatus = json['complainStatus'];
    customerMaster = json['customerMaster'] != null
        ? new CustomerMaster.fromJson(json['customerMaster'])
        : null;
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['customerComplainId'] = this.customerComplainId;
    data['complainTypeId'] = this.complainTypeId;
    data['complainNo'] = this.complainNo;
    data['complainDate'] = this.complainDate;
    data['remark'] = this.remark;
    data['complainStatus'] = this.complainStatus;
    if (this.customerMaster != null) {
      data['customerMaster'] = this.customerMaster!.toJson();
    }
    return data;
  }
}

class CustomerMaster {
  String? customerMasterId;
  String? customerName;
  String? phone1;
  String? phone2;
  String? whatsAppNumber;
  String? email;

  CustomerMaster(
      {this.customerMasterId,
        this.customerName,
        this.phone1,
        this.phone2,
        this.whatsAppNumber,
        this.email});

  CustomerMaster.fromJson(Map<String, dynamic> json) {
    customerMasterId = json['customerMasterId'];
    customerName = json['customerName'];
    phone1 = json['phone1'];
    phone2 = json['phone2'];
    whatsAppNumber = json['whatsAppNumber'];
    email = json['email'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['customerMasterId'] = this.customerMasterId;
    data['customerName'] = this.customerName;
    data['phone1'] = this.phone1;
    data['phone2'] = this.phone2;
    data['whatsAppNumber'] = this.whatsAppNumber;
    data['email'] = this.email;
    return data;
  }
}
