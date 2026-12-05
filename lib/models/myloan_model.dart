class Myloan_model {
  int? status;
  List<Data>? data;
  int? totalcount;

  Myloan_model({this.status, this.data, this.totalcount});

  Myloan_model.fromJson(Map<String, dynamic> json) {
    status = json['status'];
    if (json['data'] != null) {
      data = <Data>[];
      json['data'].forEach((v) {
        data!.add(Data.fromJson(v));
      });
    }
    totalcount = json['totalcount'];
  }
}

class Data {
  int? loanID;
  String? companyMasterID;
  String? userMasterID;
  dynamic loanAmount;
  String? loanRemark;
  int? eMIMonths;
  int? interest;
  int? startMonth;
  String? givenDate;
  String? paymentmode;
  String? referenceNO;
  String? referenceDate;
  int? status;
  String? createBy;
  String? updateBy;
  String? createByIp;
  String? updateByIp;
  int? loanstatus;
  String? rejectionremarks;
  int? viewstatus;
  String? payrollFrequency;
  String? authorizedBy;
  String? authorizedAt;
  bool? isAuthorizedBy;
  String? authorizerRemark;
  int? authorizationStatus;
  String? createdAt;
  String? updatedAt;
  List<LoanTransactions>? loanTransactions;
  UserMaster? userMaster;
  List<LoanAuthorizationRequests>? loanAuthorizationRequests;
  CreatedByUser? createdByUser;
  CreatedByUser? updatedByUser;
  dynamic paidEmi;
  dynamic paidAmount;
  dynamic remainingAmount;
  dynamic paidAdvance;
  Data(
      {this.loanID,
      this.companyMasterID,
      this.userMasterID,
      this.loanAmount,
      this.loanRemark,
      this.eMIMonths,
      this.interest,
      this.startMonth,
      this.givenDate,
      this.paymentmode,
      this.referenceNO,
      this.referenceDate,
      this.status,
      this.createBy,
      this.updateBy,
      this.createByIp,
      this.updateByIp,
      this.loanstatus,
      this.rejectionremarks,
      this.viewstatus,
      this.payrollFrequency,
      this.authorizedBy,
      this.authorizedAt,
      this.isAuthorizedBy,
      this.authorizerRemark,
      this.authorizationStatus,
      this.createdAt,
      this.updatedAt,
      this.loanTransactions,
      this.userMaster,
      this.loanAuthorizationRequests,
      this.createdByUser,
      this.updatedByUser,
      this.paidEmi,
      this.paidAmount,
      this.remainingAmount,
      this.paidAdvance});

  Data.fromJson(Map<String, dynamic> json) {
    loanID = json['LoanID'];
    companyMasterID = json['companyMasterID'];
    userMasterID = json['userMasterID'];
    loanAmount = json['LoanAmount'];
    loanRemark = json['LoanRemark'];
    eMIMonths = json['EMIMonths'];
    interest = json['interest'];
    startMonth = json['startMonth'];
    givenDate = json['givenDate'];
    paymentmode = json['paymentmode'];
    referenceNO = json['referenceNO'];
    referenceDate = json['referenceDate'];
    status = json['status'];
    createBy = json['createBy'];
    updateBy = json['updateBy'];
    createByIp = json['createByIp'];
    updateByIp = json['updateByIp'];
    loanstatus = json['loanstatus'];
    rejectionremarks = json['rejectionremarks'];
    viewstatus = json['viewstatus'];
    payrollFrequency = json['payrollFrequency'];
    authorizedBy = json['authorizedBy'];
    authorizedAt = json['authorizedAt'];
    isAuthorizedBy = json['isAuthorizedBy'];
    authorizerRemark = json['authorizerRemark'];
    authorizationStatus = json['authorizationStatus'];
    createdAt = json['createdAt'];
    updatedAt = json['updatedAt'];
    if (json['loanTransactions'] != null) {
      loanTransactions = <LoanTransactions>[];
      json['loanTransactions'].forEach((v) {
        loanTransactions!.add(LoanTransactions.fromJson(v));
      });
    }
    userMaster = json['userMaster'] != null ? UserMaster.fromJson(json['userMaster']) : null;
    if (json['loanAuthorizationRequests'] != null) {
      loanAuthorizationRequests = <LoanAuthorizationRequests>[];
      json['loanAuthorizationRequests'].forEach((v) {
        loanAuthorizationRequests!.add(LoanAuthorizationRequests.fromJson(v));
      });
    }
    createdByUser = json['createdByUser'] != null ? CreatedByUser.fromJson(json['createdByUser']) : null;
    updatedByUser = json['updatedByUser'] != null ? CreatedByUser.fromJson(json['updatedByUser']) : null;
    paidEmi = json['paidEmi'];
    paidAmount = json['paidAmount'];
    remainingAmount = json['remainingAmount'];
    paidAdvance = json['paidAdvance'];
  }
}

class LoanTransactions {
  int? eMIAmount;
  int? refrenceId;

  LoanTransactions({this.eMIAmount, this.refrenceId});

  LoanTransactions.fromJson(Map<String, dynamic> json) {
    eMIAmount = json['EMIAmount'];
    refrenceId = json['RefrenceId'];
  }
}

class UserMaster {
  int? userMasterID;
  String? displayName;

  UserMaster({this.userMasterID, this.displayName});

  UserMaster.fromJson(Map<String, dynamic> json) {
    userMasterID = json['userMasterID'];
    displayName = json['displayName'];
  }
}

class CompanyMaster {
  int? companyMasterID;
  String? companyName;

  CompanyMaster({
    this.companyMasterID,
    this.companyName,
  });

  CompanyMaster.fromJson(Map<String, dynamic> json) {
    companyMasterID = json['companyMasterID'];
    companyName = json['companyName'];
  }
}

class LoanAuthorizationRequests {
  int? loanAuthorizationID;
  int? userMasterID;
  int? authstatus;
  int? status;
  String? remarks;
  int? createBy;
  int? updateBy;
  String? createdAt;
  String? updatedAt;
  int? loanID;

  LoanAuthorizationRequests(
      {this.loanAuthorizationID,
      this.userMasterID,
      this.authstatus,
      this.status,
      this.remarks,
      this.createBy,
      this.updateBy,
      this.createdAt,
      this.updatedAt,
      this.loanID});

  LoanAuthorizationRequests.fromJson(Map<String, dynamic> json) {
    loanAuthorizationID = json['loanAuthorizationID'];
    userMasterID = json['userMasterID'];
    authstatus = json['authstatus'];
    status = json['status'];
    remarks = json['remarks'];
    createBy = json['createBy'];
    updateBy = json['updateBy'];
    createdAt = json['createdAt'];
    updatedAt = json['updatedAt'];
    loanID = json['LoanID'];
  }
}

class CreatedByUser {
  String? displayName;

  CreatedByUser({this.displayName});

  CreatedByUser.fromJson(Map<String, dynamic> json) {
    displayName = json['displayName'];
  }
}
