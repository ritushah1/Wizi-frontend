class LoanMasterModel {
  int? status;
  List<Data>? data;
  int? totalcount;

  LoanMasterModel({this.status, this.data, this.totalcount});

  LoanMasterModel.fromJson(Map<String, dynamic> json) {
    status = json['status'];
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
    if (this.data != null) {
      data['data'] = this.data!.map((v) => v.toJson()).toList();
    }
    data['totalcount'] = this.totalcount;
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
  dynamic referenceNO;
  dynamic referenceDate;
  int? status;
  int? loanstatus;
  String? rejectionremarks;
  int? viewstatus;
  UserMaster? userMaster;
  CompanyMaster? companyMaster;

  Data(
      {this.loanID,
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
      this.companyMaster});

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
