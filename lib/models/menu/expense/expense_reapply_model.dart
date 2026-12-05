class ExpenseReapplyModel {
  int? status;
  Data? data;

  ExpenseReapplyModel({this.status, this.data});

  ExpenseReapplyModel.fromJson(Map<String, dynamic> json) {
    status = json['status'];
    data = json['data'] != null ? new Data.fromJson(json['data']) : null;
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['status'] = this.status;
    if (this.data != null) {
      data['data'] = this.data!.toJson();
    }
    return data;
  }
}

class Data {
  int? userExpenseTransactionID;
  int? oldExpenseTransID;
  int? userExpenseID;
  int? expenseHeadId;
  int? expensePriceRuleID;
  int? expenseAmount;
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
  int? version;
  String? authorizationStatus;
  int? status;
  String? createBy;
  String? updateBy;
  String? authorizationCriteriaID;
  String? createdAt;
  String? updatedAt;
  UserExpense? userExpense;
  ExpenseHead? expenseHead;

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
        this.createBy,
        this.updateBy,
        this.authorizationCriteriaID,
        this.createdAt,
        this.updatedAt,
        this.userExpense,
        this.expenseHead});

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
    createBy = json['createBy'];
    updateBy = json['updateBy'];
    authorizationCriteriaID = json['AuthorizationCriteriaID'];
    createdAt = json['createdAt'];
    updatedAt = json['updatedAt'];
    userExpense = json['userExpense'] != null
        ? new UserExpense.fromJson(json['userExpense'])
        : null;
    expenseHead = json['expenseHead'] != null
        ? new ExpenseHead.fromJson(json['expenseHead'])
        : null;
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
    data['description'] = this.description;
    data['version'] = this.version;
    data['authorizationStatus'] = this.authorizationStatus;
    data['status'] = this.status;
    data['createBy'] = this.createBy;
    data['updateBy'] = this.updateBy;
    data['AuthorizationCriteriaID'] = this.authorizationCriteriaID;
    data['createdAt'] = this.createdAt;
    data['updatedAt'] = this.updatedAt;
    if (this.userExpense != null) {
      data['userExpense'] = this.userExpense!.toJson();
    }
    if (this.expenseHead != null) {
      data['expenseHead'] = this.expenseHead!.toJson();
    }
    return data;
  }
}

class UserExpense {
  int? userExpenseID;
  int? visitID;
  int? userMasterID;
  int? toursMasterID;
  String? expenseDate;
  int? status;
  int? projectID;
  String? createBy;
  String? createdAt;
  String? updatedAt;

  UserExpense(
      {this.userExpenseID,
        this.visitID,
        this.userMasterID,
        this.toursMasterID,
        this.expenseDate,
        this.status,
        this.projectID,
        this.createBy,
        this.createdAt,
        this.updatedAt});

  UserExpense.fromJson(Map<String, dynamic> json) {
    userExpenseID = json['userExpenseID'];
    visitID = json['visitID'];
    userMasterID = json['userMasterID'];
    toursMasterID = json['ToursMasterID'];
    expenseDate = json['expense_date'];
    status = json['status'];
    projectID = json['projectID'];
    createBy = json['createBy'];
    createdAt = json['createdAt'];
    updatedAt = json['updatedAt'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['userExpenseID'] = this.userExpenseID;
    data['visitID'] = this.visitID;
    data['userMasterID'] = this.userMasterID;
    data['ToursMasterID'] = this.toursMasterID;
    data['expense_date'] = this.expenseDate;
    data['status'] = this.status;
    data['projectID'] = this.projectID;
    data['createBy'] = this.createBy;
    data['createdAt'] = this.createdAt;
    data['updatedAt'] = this.updatedAt;
    return data;
  }
}

class ExpenseHead {
  int? expenseHeadId;
  String? expenseHead;
  int? expenseCategoryId;
  int? companyMasterID;
  String? status;
  String? createBy;
  String? createByIp;
  String? createdAt;
  String? updatedAt;

  ExpenseHead(
      {this.expenseHeadId,
        this.expenseHead,
        this.expenseCategoryId,
        this.companyMasterID,
        this.status,
        this.createBy,
        this.createByIp,
        this.createdAt,
        this.updatedAt});

  ExpenseHead.fromJson(Map<String, dynamic> json) {
    expenseHeadId = json['expenseHeadId'];
    expenseHead = json['expenseHead'];
    expenseCategoryId = json['expenseCategoryId'];
    companyMasterID = json['companyMasterID'];
    status = json['status'];
    createBy = json['createBy'];
    createByIp = json['createByIp'];
    createdAt = json['createdAt'];
    updatedAt = json['updatedAt'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['expenseHeadId'] = this.expenseHeadId;
    data['expenseHead'] = this.expenseHead;
    data['expenseCategoryId'] = this.expenseCategoryId;
    data['companyMasterID'] = this.companyMasterID;
    data['status'] = this.status;
    data['createBy'] = this.createBy;
    data['createByIp'] = this.createByIp;
    data['createdAt'] = this.createdAt;
    data['updatedAt'] = this.updatedAt;
    return data;
  }
}
