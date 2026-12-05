class EditLoanDataModel {
  int? status;
  Data? data;
  List<ChildData>? childData;
  List<LoanAdvance>? loanAdvance;

  EditLoanDataModel({this.status, this.data, this.childData, this.loanAdvance});

  EditLoanDataModel.fromJson(Map<String, dynamic> json) {
    status = json['status'];
    data = json['data'] != null ? new Data.fromJson(json['data']) : null;
    // data = json['LoanAdvance'] != null ? new Data.fromJson(json['LoanAdvance']) : null;
    if (json['childData'] != null) {
      childData = <ChildData>[];
      json['childData'].forEach((v) {
        childData!.add(new ChildData.fromJson(v));
      });
    }
    if (json['LoanAdvance'] != null) {
      loanAdvance = <LoanAdvance>[];
      json['LoanAdvance'].forEach((v) {
        loanAdvance!.add(new LoanAdvance.fromJson(v));
      });
    }
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['status'] = this.status;
    if (this.data != null) {
      data['data'] = this.data!.toJson();
    }
    if (this.childData != null) {
      data['childData'] = this.childData!.map((v) => v.toJson()).toList();
    }
    if (this.loanAdvance != null) {
      data['LoanAdvance'] = this.loanAdvance!.map((v) => v.toJson()).toList();
    }
    return data;
  }
}

class Data {
  int? loanID;
  String? companyMasterID;
  String? userMasterID;
  dynamic loanAmount;
  String? loanRemark;
  int? eMIMonths;
  int? startMonth;
  String? givenDate;
  String? paymentmode;
  String? referenceNO;
  String? referenceDate;
  int? status;
  int? loanstatus;
  String? rejectionremarks;
  int? viewstatus;
  UserMaster? userMaster;
  CompanyMaster? companyMaster;

  Data({
    this.loanID,
    this.companyMasterID,
    this.userMasterID,
    this.loanAmount,
    this.loanRemark,
    this.eMIMonths,
    this.startMonth,
    this.givenDate,
    this.paymentmode,
    this.referenceNO,
    this.referenceDate,
    this.status,
    this.loanstatus,
    this.rejectionremarks,
    this.viewstatus,
    this.userMaster,
    this.companyMaster,
  });

  Data.fromJson(Map<String, dynamic> json) {
    loanID = json['LoanID'];
    companyMasterID = json['companyMasterID'];
    userMasterID = json['userMasterID'];
    loanAmount = json['LoanAmount'];
    loanRemark = json['LoanRemark'];
    eMIMonths = json['EMIMonths'];
    startMonth = json['startMonth'];
    givenDate = json['givenDate'];
    paymentmode = json['paymentmode'];
    referenceNO = json['referenceNO'];
    referenceDate = json['referenceDate'];
    status = json['status'];
    loanstatus = json['loanstatus'];
    rejectionremarks = json['rejectionremarks'];
    viewstatus = json['viewstatus'];
    userMaster = json['userMaster'] != null ? new UserMaster.fromJson(json['userMaster']) : null;
    companyMaster =
        json['companyMaster'] != null ? new CompanyMaster.fromJson(json['companyMaster']) : null;
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['LoanID'] = this.loanID;
    data['companyMasterID'] = this.companyMasterID;
    data['userMasterID'] = this.userMasterID;
    data['LoanAmount'] = this.loanAmount;
    data['LoanRemark'] = this.loanRemark;
    data['EMIMonths'] = this.eMIMonths;
    data['startMonth'] = this.startMonth;
    data['givenDate'] = this.givenDate;
    data['paymentmode'] = this.paymentmode;
    data['referenceNO'] = this.referenceNO;
    data['referenceDate'] = this.referenceDate;
    data['status'] = this.status;
    data['loanstatus'] = this.loanstatus;
    data['rejectionremarks'] = this.rejectionremarks;
    data['viewstatus'] = this.viewstatus;
    if (this.userMaster != null) {
      data['userMaster'] = this.userMaster!.toJson();
    }
    if (this.companyMaster != null) {
      data['companyMaster'] = this.companyMaster!.toJson();
    }
    return data;
  }
}

class UserMaster {
  int? userMasterID;
  String? firstName;
  String? middleName;
  String? lastName;
  String? displayName;

  UserMaster({
    this.userMasterID,
    this.firstName,
    this.middleName,
    this.lastName,
    this.displayName,
  });

  UserMaster.fromJson(Map<String, dynamic> json) {
    userMasterID = json['userMasterID'];
    firstName = json['firstName'];
    middleName = json['middleName'];
    lastName = json['lastName'];
    displayName = json['displayName'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['userMasterID'] = this.userMasterID;
    data['firstName'] = this.firstName;
    data['middleName'] = this.middleName;
    data['lastName'] = this.lastName;
    data['displayName'] = this.displayName;
    return data;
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

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['companyMasterID'] = this.companyMasterID;
    data['companyName'] = this.companyName;
    return data;
  }
}

class ChildData {
  String? loanTrasactionId;
  String? loanID;
  dynamic eMIAmount;
  String? eMIMonth;
  dynamic refrenceId;
  dynamic tableName;
  dynamic balAmount;
  int? status;
  String? createBy;
  String? createByIp;
  String? createdAt;

  ChildData({
    this.loanTrasactionId,
    this.loanID,
    this.eMIAmount,
    this.eMIMonth,
    this.refrenceId,
    this.tableName,
    this.balAmount,
    this.status,
    this.createBy,
    this.createByIp,
    this.createdAt,
  });

  ChildData.fromJson(Map<String, dynamic> json) {
    loanTrasactionId = json['LoanTrasactionId'];
    loanID = json['LoanID'];
    eMIAmount = json['EMIAmount'];
    eMIMonth = json['EMIMonth'];
    refrenceId = json['RefrenceId'];
    tableName = json['TableName'];
    balAmount = json['BalAmount'];
    status = json['status'];
    createBy = json['createBy'];
    createByIp = json['createByIp'];
    createdAt = json['createdAt'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['LoanTrasactionId'] = this.loanTrasactionId;
    data['LoanID'] = this.loanID;
    data['EMIAmount'] = this.eMIAmount;
    data['EMIMonth'] = this.eMIMonth;
    data['RefrenceId'] = this.refrenceId;
    data['TableName'] = this.tableName;
    data['BalAmount'] = this.balAmount;
    data['status'] = this.status;
    data['createBy'] = this.createBy;
    data['createByIp'] = this.createByIp;
    data['createdAt'] = this.createdAt;
    return data;
  }
}

class LoanAdvance {
  String? loanAdvanceID;
  String? loanID;
  dynamic amount;
  String? givenDate;
  String? paymentmode;
  String? refrenceNo;
  dynamic refrenceDate;
  String? remarks;
  String? createBy;
  dynamic updateBy;
  String? createByIp;
  dynamic updateByIp;
  String? createdAt;
  String? updatedAt;

  LoanAdvance({
    this.loanAdvanceID,
    this.loanID,
    this.amount,
    this.givenDate,
    this.paymentmode,
    this.refrenceNo,
    this.refrenceDate,
    this.remarks,
  });

  LoanAdvance.fromJson(Map<String, dynamic> json) {
    loanAdvanceID = json['LoanAdvanceID'];
    loanID = json['LoanID'];
    amount = json['Amount'];
    givenDate = json['givenDate'];
    paymentmode = json['paymentmode'];
    refrenceNo = json['refrenceNo'];
    refrenceDate = json['refrenceDate'];
    remarks = json['remarks'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['LoanAdvanceID'] = this.loanAdvanceID;
    data['LoanID'] = this.loanID;
    data['Amount'] = this.amount;
    data['givenDate'] = this.givenDate;
    data['paymentmode'] = this.paymentmode;
    data['refrenceNo'] = this.refrenceNo;
    data['refrenceDate'] = this.refrenceDate;
    data['remarks'] = this.remarks;
    return data;
  }
}
