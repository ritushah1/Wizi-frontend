class reportSubmitModel {
  int? status;
  String? message;
  Data? data;

  reportSubmitModel({this.status, this.message, this.data});

  reportSubmitModel.fromJson(Map<String, dynamic> json) {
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
  String? reportDataId;
  String? reportFormId;
  String? customerMasterId;
  String? customerComplainId;
  int? companyMasterId;
  int? empId;
  String? updatedAt;
  String? createdAt;
  int? status;
  int? updatedBy;
  int? createdBy;
  String? productMasterId;
  String? customerMachineId;
  int? branchId;
  String? ttNo;
  String? installationDate;
  String? ownerDOB;
  String? trainingPeriodFromDate;
  String? trainingPeriodToDate;
  String? engineerSignature;
  String? customerSignature;
  String? amcId;

  Data(
      {this.reportDataId,
        this.reportFormId,
        this.customerMasterId,
        this.customerComplainId,
        this.companyMasterId,
        this.empId,
        this.updatedAt,
        this.createdAt,
        this.status,
        this.updatedBy,
        this.createdBy,
        this.productMasterId,
        this.customerMachineId,
        this.branchId,
        this.ttNo,
        this.installationDate,
        this.ownerDOB,
        this.trainingPeriodFromDate,
        this.trainingPeriodToDate,
        this.engineerSignature,
        this.customerSignature,
        this.amcId,
        });

  Data.fromJson(Map<String, dynamic> json) {
    reportDataId = json['reportDataId'];
    reportFormId = json['reportFormId'];
    customerMasterId = json['customerMasterId'];
    customerComplainId = json['customerComplainId'];
    companyMasterId = json['companyMasterId'];
    empId = json['empId'];
    updatedAt = json['updatedAt'];
    createdAt = json['createdAt'];
    status = json['status'];
    updatedBy = json['updatedBy'];
    createdBy = json['createdBy'];
    productMasterId = json['productMasterId'];
    customerMachineId = json['customerMachineId'];
    branchId = json['branchId'];
    ttNo = json['ttNo'];
    installationDate = json['installationDate'];
    ownerDOB = json['ownerDOB'];
    trainingPeriodFromDate = json['trainingPeriodFromDate'];
    trainingPeriodToDate = json['trainingPeriodToDate'];
    engineerSignature = json['engineerSignature'];
    customerSignature = json['customerSignature'];
    amcId = json['amcId'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['reportDataId'] = this.reportDataId;
    data['reportFormId'] = this.reportFormId;
    data['customerMasterId'] = this.customerMasterId;
    data['customerComplainId'] = this.customerComplainId;
    data['companyMasterId'] = this.companyMasterId;
    data['empId'] = this.empId;
    data['updatedAt'] = this.updatedAt;
    data['createdAt'] = this.createdAt;
    data['status'] = this.status;
    data['updatedBy'] = this.updatedBy;
    data['createdBy'] = this.createdBy;
    data['productMasterId'] = this.productMasterId;
    data['customerMachineId'] = this.customerMachineId;
    data['branchId'] = this.branchId;
    data['ttNo'] = this.ttNo;
    data['installationDate'] = this.installationDate;
    data['ownerDOB'] = this.ownerDOB;
    data['trainingPeriodFromDate'] = this.trainingPeriodFromDate;
    data['trainingPeriodToDate'] = this.trainingPeriodToDate;
    data['engineerSignature'] = this.engineerSignature;
    data['customerSignature'] = this.customerSignature;
    data['amcId'] = this.amcId;
    return data;
  }
}
