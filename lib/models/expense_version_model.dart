class getByVersion {
  int? status;
  List<Data>? data;
  int? totalcount;

  getByVersion({this.status, this.data, this.totalcount});

  getByVersion.fromJson(Map<String, dynamic> json) {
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
  int? userExpenseTransactionID;
  int? oldExpenseTransID;
  int? userExpenseID;
  int? expenseHeadId;
  int? expensePriceRuleID;
  dynamic expenseAmount;
  String? attachFile;
  String? attachFile2;
  String? attachFile3;
  String? attachFile4;
  bool? s3UploadattachFile;
  bool? s3UploadattachFile2;
  bool? s3UploadattachFile3;
  bool? s3UploadattachFile4;
  String? attachThumb;
  String? attach2Thumb;
  String? attach3Thumb;
  String? attach4Thumb;
  String? description;
  dynamic version;
  String? authorizationStatus;
  int? status;
  String? authorizationCriteriaID;
  String? expensePurposeID;
  String? createdAt;
  ExpenseHead? expenseHead;
  Ep? ep;
  AuthorizationCriteriaMaster? authorizationCriteriaMaster;
  List<ExpenseAuthorizations>? expenseAuthorizations;
  String? checkInDate;
  String? checkOutDate;
  dynamic days;
  String? vehicleType;
  dynamic value;
  String? policyType;
  int? cityMasterID;
  CityMasterVersion? cityMaster;

  Data(
      {this.userExpenseTransactionID,
      this.oldExpenseTransID,
      this.userExpenseID,
      this.expenseHeadId,
      this.expensePriceRuleID,
      this.expenseAmount,
      this.attachFile,
      this.attachFile2,
      this.attachFile3,
      this.attachFile4,
      this.s3UploadattachFile,
      this.s3UploadattachFile2,
      this.s3UploadattachFile3,
      this.s3UploadattachFile4,
      this.attachThumb,
      this.attach2Thumb,
      this.attach3Thumb,
      this.attach4Thumb,
      this.description,
      this.version,
      this.authorizationStatus,
      this.status,
      this.authorizationCriteriaID,
      this.expensePurposeID,
      this.createdAt,
      this.expenseHead,
      this.ep,
      this.authorizationCriteriaMaster,
      this.expenseAuthorizations,
      this.checkInDate,
      this.checkOutDate,
      this.days,
      this.vehicleType,
      this.value,
      this.policyType,
      this.cityMasterID,
      this.cityMaster});

  Data.fromJson(Map<String, dynamic> json) {
    userExpenseTransactionID = json['userExpenseTransactionID'];
    oldExpenseTransID = json['oldExpenseTransID'];
    userExpenseID = json['userExpenseID'];
    expenseHeadId = json['expenseHeadId'];
    expensePriceRuleID = json['expensePriceRuleID'];
    expenseAmount = json['expenseAmount'];
    attachFile = json['attachFile'];
    attachFile2 = json['attachFile2'];
    attachFile3 = json['attachFile3'];
    attachFile4 = json['attachFile4'];
    s3UploadattachFile = json['s3UploadattachFile'];
    s3UploadattachFile2 = json['s3UploadattachFile2'];
    s3UploadattachFile3 = json['s3UploadattachFile3'];
    s3UploadattachFile4 = json['s3UploadattachFile4'];
    attachThumb = json['attachThumb'];
    attach2Thumb = json['attach2Thumb'];
    attach3Thumb = json['attach3Thumb'];
    attach4Thumb = json['attach4Thumb'];
    description = json['description'];
    version = json['version'];
    authorizationStatus = json['authorizationStatus'];
    status = json['status'];
    authorizationCriteriaID = json['AuthorizationCriteriaID'];
    expensePurposeID = json['expensePurposeID'];
    createdAt = json['createdAt'];
    expenseHead = json['expenseHead'] != null ? new ExpenseHead.fromJson(json['expenseHead']) : null;
    ep = json['ep'] != null ? new Ep.fromJson(json['ep']) : null;
    authorizationCriteriaMaster = json['AuthorizationCriteriaMaster'] != null
        ? new AuthorizationCriteriaMaster.fromJson(json['AuthorizationCriteriaMaster'])
        : null;
    if (json['expenseAuthorizations'] != null) {
      expenseAuthorizations = <ExpenseAuthorizations>[];
      json['expenseAuthorizations'].forEach((v) {
        expenseAuthorizations!.add(new ExpenseAuthorizations.fromJson(v));
      });
    }
    checkInDate = json['checkInDate'];
    checkOutDate = json['checkOutDate'];
    days = json['days'];
    vehicleType = json['vehicleType'];
    value = json['value'];
    policyType = json['policyType'];
    cityMasterID = json['cityMasterID'];
    cityMaster = json['cityMaster'] != null ? new CityMasterVersion.fromJson(json['cityMaster']) : null;
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['userExpenseTransactionID'] = this.userExpenseTransactionID;
    data['oldExpenseTransID'] = this.oldExpenseTransID;
    data['userExpenseID'] = this.userExpenseID;
    data['expenseHeadId'] = this.expenseHeadId;
    data['expensePriceRuleID'] = this.expensePriceRuleID;
    data['expenseAmount'] = this.expenseAmount;
    data['attachFile'] = this.attachFile;
    data['attachFile2'] = this.attachFile2;
    data['attachFile3'] = this.attachFile3;
    data['attachFile4'] = this.attachFile4;
    data['s3UploadattachFile'] = this.s3UploadattachFile;
    data['s3UploadattachFile2'] = this.s3UploadattachFile2;
    data['s3UploadattachFile3'] = this.s3UploadattachFile3;
    data['s3UploadattachFile4'] = this.s3UploadattachFile4;
    data['attachThumb'] = this.attachThumb;
    data['attach2Thumb'] = this.attach2Thumb;
    data['attach3Thumb'] = this.attach3Thumb;
    data['attach4Thumb'] = this.attach4Thumb;
    data['description'] = this.description;
    data['version'] = this.version;
    data['authorizationStatus'] = this.authorizationStatus;
    data['status'] = this.status;
    data['AuthorizationCriteriaID'] = this.authorizationCriteriaID;
    data['expensePurposeID'] = this.expensePurposeID;
    data['createdAt'] = this.createdAt;
    if (this.expenseHead != null) {
      data['expenseHead'] = this.expenseHead!.toJson();
    }
    if (this.ep != null) {
      data['ep'] = this.ep!.toJson();
    }
    if (this.authorizationCriteriaMaster != null) {
      data['AuthorizationCriteriaMaster'] = this.authorizationCriteriaMaster!.toJson();
    }
    if (this.expenseAuthorizations != null) {
      data['expenseAuthorizations'] = this.expenseAuthorizations!.map((v) => v.toJson()).toList();
    }
    data['checkInDate'] = this.checkInDate;
    data['checkOutDate'] = this.checkOutDate;
    data['days'] = this.days;
    data['vehicleType'] = this.vehicleType;
    data['value'] = this.value;
    data['policyType'] = this.policyType;
    data['cityMasterID'] = this.cityMasterID;
    if (this.cityMaster != null) {
      data['cityMaster'] = this.cityMaster!.toJson();
    }
    return data;
  }
}

class ExpenseHead {
  int? expenseHeadId;
  String? expenseHead;
  int? expenseCategoryId;
  ExpenseCategory? expenseCategory;

  ExpenseHead({this.expenseHeadId, this.expenseHead, this.expenseCategoryId, this.expenseCategory});

  ExpenseHead.fromJson(Map<String, dynamic> json) {
    expenseHeadId = json['expenseHeadId'];
    expenseHead = json['expenseHead'];
    expenseCategoryId = json['expenseCategoryId'];
    expenseCategory = json['expenseCategory'] != null ? new ExpenseCategory.fromJson(json['expenseCategory']) : null;
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['expenseHeadId'] = this.expenseHeadId;
    data['expenseHead'] = this.expenseHead;
    data['expenseCategoryId'] = this.expenseCategoryId;
    if (this.expenseCategory != null) {
      data['expenseCategory'] = this.expenseCategory!.toJson();
    }
    return data;
  }
}

class ExpenseCategory {
  int? expenseCategoryId;
  String? expenseCategory;

  ExpenseCategory({this.expenseCategoryId, this.expenseCategory});

  ExpenseCategory.fromJson(Map<String, dynamic> json) {
    expenseCategoryId = json['expenseCategoryId'];
    expenseCategory = json['expenseCategory'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['expenseCategoryId'] = this.expenseCategoryId;
    data['expenseCategory'] = this.expenseCategory;
    return data;
  }
}

class Ep {
  int? expensePurposeID;
  String? name;

  Ep({this.expensePurposeID, this.name});

  Ep.fromJson(Map<String, dynamic> json) {
    expensePurposeID = json['expensePurposeID'];
    name = json['name'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['expensePurposeID'] = this.expensePurposeID;
    data['name'] = this.name;
    return data;
  }
}

class AuthorizationCriteriaMaster {
  String? authorizationCriteriaID;
  String? authorizationCriteria;

  AuthorizationCriteriaMaster({this.authorizationCriteriaID, this.authorizationCriteria});

  AuthorizationCriteriaMaster.fromJson(Map<String, dynamic> json) {
    authorizationCriteriaID = json['AuthorizationCriteriaID'];
    authorizationCriteria = json['AuthorizationCriteria'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['AuthorizationCriteriaID'] = this.authorizationCriteriaID;
    data['AuthorizationCriteria'] = this.authorizationCriteria;
    return data;
  }
}

class ExpenseAuthorizations {
  String? authorizationRequestId;
  String? referenceID;
  String? userMasterID;
  int? status;
  int? authstatus;
  String? remarks;
  String? createBy;
  String? updateBy;
  int? viewstatus;
  String? createdAt;
  String? updatedAt;
  AuthorizedPerson? authorizedPerson;

  ExpenseAuthorizations(
      {this.authorizationRequestId,
      this.referenceID,
      this.userMasterID,
      this.status,
      this.authstatus,
      this.remarks,
      this.createBy,
      this.updateBy,
      this.viewstatus,
      this.createdAt,
      this.updatedAt,
      this.authorizedPerson});

  ExpenseAuthorizations.fromJson(Map<String, dynamic> json) {
    authorizationRequestId = json['AuthorizationRequestId'];
    referenceID = json['ReferenceID'];
    userMasterID = json['userMasterID'];
    status = json['status'];
    authstatus = json['authstatus'];
    remarks = json['remarks'];
    createBy = json['createBy'];
    updateBy = json['updateBy'];
    viewstatus = json['viewstatus'];
    createdAt = json['createdAt'];
    updatedAt = json['updatedAt'];
    authorizedPerson =
        json['authorizedPerson'] != null ? new AuthorizedPerson.fromJson(json['authorizedPerson']) : null;
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['AuthorizationRequestId'] = this.authorizationRequestId;
    data['ReferenceID'] = this.referenceID;
    data['userMasterID'] = this.userMasterID;
    data['status'] = this.status;
    data['authstatus'] = this.authstatus;
    data['remarks'] = this.remarks;
    data['createBy'] = this.createBy;
    data['updateBy'] = this.updateBy;
    data['viewstatus'] = this.viewstatus;
    data['createdAt'] = this.createdAt;
    data['updatedAt'] = this.updatedAt;
    if (this.authorizedPerson != null) {
      data['authorizedPerson'] = this.authorizedPerson!.toJson();
    }
    return data;
  }
}

class AuthorizedPerson {
  int? userMasterID;
  String? displayName;
  String? companyMasterId;
  String? email;
  String? userNumber;
  String? photo;

  AuthorizedPerson(
      {this.userMasterID, this.displayName, this.companyMasterId, this.email, this.userNumber, this.photo});

  AuthorizedPerson.fromJson(Map<String, dynamic> json) {
    userMasterID = json['userMasterID'];
    displayName = json['displayName'];
    companyMasterId = json['companyMasterId'];
    email = json['email'];
    userNumber = json['userNumber'];
    photo = json['photo'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['userMasterID'] = this.userMasterID;
    data['displayName'] = this.displayName;
    data['companyMasterId'] = this.companyMasterId;
    data['email'] = this.email;
    data['userNumber'] = this.userNumber;
    data['photo'] = this.photo;
    return data;
  }
}

class CityMasterVersion {
  String? cityName;

  CityMasterVersion({this.cityName});

  CityMasterVersion.fromJson(Map<String, dynamic> json) {
    cityName = json['cityName'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['cityName'] = this.cityName;
    return data;
  }
}
