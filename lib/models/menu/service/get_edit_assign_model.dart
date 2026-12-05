class getEditAssignModel {
  int? status;
  String? message;
  Data? data;

  getEditAssignModel({this.status, this.message, this.data});

  getEditAssignModel.fromJson(Map<String, dynamic> json) {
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
  String? complainMasterId;
  String? customerComplainId;
  int? priority;
  String? scheduleVisit;
  int? assignId;
  String? compRemark;
  String? expectedResolveDate;
  String? complainVisitId;
  int? branchId;
  String? detailDescription;
  bool? billingRequired;
  String? amcId;
  int? companyMasterId;
  int? status;
  int? createdBy;
  int? updatedBy;
  dynamic? deletedBy;
  String? createdAt;
  String? updatedAt;
  dynamic? deletedAt;
  CustomerComplain? customerComplain;

  Data(
      {this.complainMasterId,
        this.customerComplainId,
        this.priority,
        this.scheduleVisit,
        this.assignId,
        this.compRemark,
        this.expectedResolveDate,
        this.complainVisitId,
        this.branchId,
        this.detailDescription,
        this.billingRequired,
        this.amcId,
        this.companyMasterId,
        this.status,
        this.createdBy,
        this.updatedBy,
        this.deletedBy,
        this.createdAt,
        this.updatedAt,
        this.deletedAt,
        this.customerComplain});

  Data.fromJson(Map<String, dynamic> json) {
    complainMasterId = json['complainMasterId'];
    customerComplainId = json['customerComplainId'];
    priority = json['priority'];
    scheduleVisit = json['scheduleVisit'];
    assignId = json['assignId'];
    compRemark = json['compRemark'];
    expectedResolveDate = json['expectedResolveDate'];
    complainVisitId = json['complainVisitId'];
    branchId = json['branchId'];
    detailDescription = json['detailDescription'];
    billingRequired = json['billingRequired'];
    amcId = json['amcId'];
    companyMasterId = json['companyMasterId'];
    status = json['status'];
    createdBy = json['createdBy'];
    updatedBy = json['updatedBy'];
    deletedBy = json['deletedBy'];
    createdAt = json['createdAt'];
    updatedAt = json['updatedAt'];
    deletedAt = json['deletedAt'];
    customerComplain = json['customerComplain'] != null
        ? new CustomerComplain.fromJson(json['customerComplain'])
        : null;
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['complainMasterId'] = this.complainMasterId;
    data['customerComplainId'] = this.customerComplainId;
    data['priority'] = this.priority;
    data['scheduleVisit'] = this.scheduleVisit;
    data['assignId'] = this.assignId;
    data['compRemark'] = this.compRemark;
    data['expectedResolveDate'] = this.expectedResolveDate;
    data['complainVisitId'] = this.complainVisitId;
    data['branchId'] = this.branchId;
    data['detailDescription'] = this.detailDescription;
    data['billingRequired'] = this.billingRequired;
    data['amcId'] = this.amcId;
    data['companyMasterId'] = this.companyMasterId;
    data['status'] = this.status;
    data['createdBy'] = this.createdBy;
    data['updatedBy'] = this.updatedBy;
    data['deletedBy'] = this.deletedBy;
    data['createdAt'] = this.createdAt;
    data['updatedAt'] = this.updatedAt;
    data['deletedAt'] = this.deletedAt;
    if (this.customerComplain != null) {
      data['customerComplain'] = this.customerComplain!.toJson();
    }
    return data;
  }
}

class CustomerComplain {
  List<String>? fileNameWithUrl;
  String? customerComplainId;
  int? companyMasterId;
  String? complainTypeId;
  String? customerMasterId;
  String? complainNo;
  String? complainDate;
  List<String>? fileName;
  String? complainStatus;
  int? status;
  String? complainSource;
  String? remark;
  String? customerMachineId;
  int? createdBy;
  dynamic? updatedBy;
  dynamic? deletedBy;
  String? createdAt;
  String? updatedAt;
  dynamic? deletedAt;
  List<ComplainVisits>? complainVisits;

  CustomerComplain(
      {this.fileNameWithUrl,
        this.customerComplainId,
        this.companyMasterId,
        this.complainTypeId,
        this.customerMasterId,
        this.complainNo,
        this.complainDate,
        this.fileName,
        this.complainStatus,
        this.status,
        this.complainSource,
        this.remark,
        this.customerMachineId,
        this.createdBy,
        this.updatedBy,
        this.deletedBy,
        this.createdAt,
        this.updatedAt,
        this.deletedAt,
        this.complainVisits});

  CustomerComplain.fromJson(Map<String, dynamic> json) {
    fileNameWithUrl = json['FileNameWithUrl']?.cast<String>();
    customerComplainId = json['customerComplainId'];
    companyMasterId = json['companyMasterId'];
    complainTypeId = json['complainTypeId'];
    customerMasterId = json['customerMasterId'];
    complainNo = json['complainNo'];
    complainDate = json['complainDate'];
    fileName = json['FileName']?.cast<String>();
    complainStatus = json['complainStatus'];
    status = json['status'];
    complainSource = json['complainSource'];
    remark = json['remark'];
    customerMachineId = json['customerMachineId'];
    createdBy = json['createdBy'];
    updatedBy = json['updatedBy'];
    deletedBy = json['deletedBy'];
    createdAt = json['createdAt'];
    updatedAt = json['updatedAt'];
    deletedAt = json['deletedAt'];
    if (json['complainVisits'] != null) {
      complainVisits = <ComplainVisits>[];
      json['complainVisits'].forEach((v) {
        complainVisits!.add(new ComplainVisits.fromJson(v));
      });
    }
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['FileNameWithUrl'] = this.fileNameWithUrl;
    data['customerComplainId'] = this.customerComplainId;
    data['companyMasterId'] = this.companyMasterId;
    data['complainTypeId'] = this.complainTypeId;
    data['customerMasterId'] = this.customerMasterId;
    data['complainNo'] = this.complainNo;
    data['complainDate'] = this.complainDate;
    data['FileName'] = this.fileName;
    data['complainStatus'] = this.complainStatus;
    data['status'] = this.status;
    data['complainSource'] = this.complainSource;
    data['remark'] = this.remark;
    data['customerMachineId'] = this.customerMachineId;
    data['createdBy'] = this.createdBy;
    data['updatedBy'] = this.updatedBy;
    data['deletedBy'] = this.deletedBy;
    data['createdAt'] = this.createdAt;
    data['updatedAt'] = this.updatedAt;
    data['deletedAt'] = this.deletedAt;
    if (this.complainVisits != null) {
      data['complainVisits'] =
          this.complainVisits!.map((v) => v.toJson()).toList();
    }
    return data;
  }
}

class ComplainVisits {
  String? complainVisitId;
  String? customerMasterId;
  int? assignId;
  String? visitDate;
  String? visitTime;
  String? visitStatus;
  int? companyMasterId;
  String? customerComplainId;
  int? status;
  int? createdBy;
  dynamic? updatedBy;
  dynamic? deletedBy;
  String? createdAt;
  String? updatedAt;

  ComplainVisits(
      {this.complainVisitId,
        this.customerMasterId,
        this.assignId,
        this.visitDate,
        this.visitTime,
        this.visitStatus,
        this.companyMasterId,
        this.customerComplainId,
        this.status,
        this.createdBy,
        this.updatedBy,
        this.deletedBy,
        this.createdAt,
        this.updatedAt});

  ComplainVisits.fromJson(Map<String, dynamic> json) {
    complainVisitId = json['complainVisitId'];
    customerMasterId = json['customerMasterId'];
    assignId = json['assignId'];
    visitDate = json['visitDate'];
    visitTime = json['visitTime'];
    visitStatus = json['visitStatus'];
    companyMasterId = json['companyMasterId'];
    customerComplainId = json['customerComplainId'];
    status = json['status'];
    createdBy = json['createdBy'];
    updatedBy = json['updatedBy'];
    deletedBy = json['deletedBy'];
    createdAt = json['createdAt'];
    updatedAt = json['updatedAt'];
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
    data['status'] = this.status;
    data['createdBy'] = this.createdBy;
    data['updatedBy'] = this.updatedBy;
    data['deletedBy'] = this.deletedBy;
    data['createdAt'] = this.createdAt;
    data['updatedAt'] = this.updatedAt;
    return data;
  }
}
