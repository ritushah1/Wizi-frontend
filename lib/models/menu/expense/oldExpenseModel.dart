class OldExpenseModel {
  List<Data>? data;
  int? status;
  int? totalcount;
  UserExpenseCalculations? userExpenseCalculations;

  OldExpenseModel(
      {this.data, this.status, this.totalcount, this.userExpenseCalculations});

  OldExpenseModel.fromJson(Map<String, dynamic> json) {
    if (json['data'] != null) {
      data = <Data>[];
      json['data'].forEach((v) {
        data!.add(new Data.fromJson(v));
      });
    }
    status = json['status'];
    totalcount = json['totalcount'];
    userExpenseCalculations = json['userExpenseCalculations'] != null
        ? new UserExpenseCalculations.fromJson(json['userExpenseCalculations'])
        : null;
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    if (this.data != null) {
      data['data'] = this.data!.map((v) => v.toJson()).toList();
    }
    data['status'] = this.status;
    data['totalcount'] = this.totalcount;
    if (this.userExpenseCalculations != null) {
      data['userExpenseCalculations'] = this.userExpenseCalculations!.toJson();
    }
    return data;
  }
}

class Data {
  int? userExpenseTransactionID;
  int? userExpenseID;
  int? expenseHeadId;
  dynamic expenseAmount;
  String? attachFile;
  String? attachFile2;
  String? attachFile3;
  String? attachFile4;
  String? description;
  String? authorizationStatus;
  int? status;
  String? authorizationCriteriaID;
  String? erpJvid;
  int? paymentId;
  Eh? eh;
  AuthorizationCriteriaMaster? authorizationCriteriaMaster;
  UserExpense? userExpense;
  List<Auth>? auth;

  Data(
      {this.userExpenseTransactionID,
        this.userExpenseID,
        this.expenseHeadId,
        this.expenseAmount,
        this.attachFile,
        this.attachFile2,
        this.attachFile3,
        this.attachFile4,
        this.description,
        this.authorizationStatus,
        this.status,
        this.authorizationCriteriaID,
      this.erpJvid,
      this.paymentId,
        this.eh,
        this.authorizationCriteriaMaster,
        this.userExpense,
        this.auth});

  Data.fromJson(Map<String, dynamic> json) {
    userExpenseTransactionID = json['userExpenseTransactionID'];
    userExpenseID = json['userExpenseID'];
    expenseHeadId = json['expenseHeadId'];
    expenseAmount = json['expenseAmount'];
    attachFile = json['attachFile'];
    attachFile2 = json['attachFile2'];
    attachFile3 = json['attachFile3'];
    attachFile4 = json['attachFile4'];
    description = json['description'];
    authorizationStatus = json['authorizationStatus'];
    status = json['status'];
    authorizationCriteriaID = json['AuthorizationCriteriaID'];
    erpJvid = json['erpJvid'];
    paymentId = json['payment_Id'];
    eh = json['eh'] != null ? new Eh.fromJson(json['eh']) : null;
    authorizationCriteriaMaster = json['AuthorizationCriteriaMaster'] != null
        ? new AuthorizationCriteriaMaster.fromJson(
        json['AuthorizationCriteriaMaster'])
        : null;
    userExpense = json['userExpense'] != null
        ? new UserExpense.fromJson(json['userExpense'])
        : null;
    if (json['Auth'] != null) {
      auth = <Auth>[];
      json['Auth'].forEach((v) {
        auth!.add(new Auth.fromJson(v));
      });
    }
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['userExpenseTransactionID'] = this.userExpenseTransactionID;
    data['userExpenseID'] = this.userExpenseID;
    data['expenseHeadId'] = this.expenseHeadId;
    data['expenseAmount'] = this.expenseAmount;
    data['attachFile'] = this.attachFile;
    data['attachFile2'] = this.attachFile2;
    data['attachFile3'] = this.attachFile3;
    data['attachFile4'] = this.attachFile4;
    data['description'] = this.description;
    data['authorizationStatus'] = this.authorizationStatus;
    data['status'] = this.status;
    data['AuthorizationCriteriaID'] = this.authorizationCriteriaID;
    data['erpJvid'] = this.erpJvid;
    data['payment_Id'] = this.paymentId;
    if (this.eh != null) {
      data['eh'] = this.eh!.toJson();
    }
    if (this.authorizationCriteriaMaster != null) {
      data['AuthorizationCriteriaMaster'] =
          this.authorizationCriteriaMaster!.toJson();
    }
    if (this.userExpense != null) {
      data['userExpense'] = this.userExpense!.toJson();
    }
    if (this.auth != null) {
      data['Auth'] = this.auth!.map((v) => v.toJson()).toList();
    }
    return data;
  }
}

class Eh {
  int? expenseHeadId;
  String? expenseHead;
  Ec? ec;

  Eh({this.expenseHeadId, this.expenseHead, this.ec});

  Eh.fromJson(Map<String, dynamic> json) {
    expenseHeadId = json['expenseHeadId'];
    expenseHead = json['expenseHead'];
    ec = json['ec'] != null ? new Ec.fromJson(json['ec']) : null;
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['expenseHeadId'] = this.expenseHeadId;
    data['expenseHead'] = this.expenseHead;
    if (this.ec != null) {
      data['ec'] = this.ec!.toJson();
    }
    return data;
  }
}

class Ec {
  int? expenseCategoryId;
  String? expenseCategory;

  Ec({this.expenseCategoryId, this.expenseCategory});

  Ec.fromJson(Map<String, dynamic> json) {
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

class AuthorizationCriteriaMaster {
  String? authorizationCriteriaID;
  String? authorizationCriteria;

  AuthorizationCriteriaMaster(
      {this.authorizationCriteriaID, this.authorizationCriteria});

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

class UserExpense {
  int? userExpenseID;
  int? userMasterID;
  String? expenseDate;
  String? createdAt;
  int? visitID;
  int? toursMasterID;
  int? projectID;
  UserMaster? userMaster;

  UserExpense(
      {this.userExpenseID,
        this.userMasterID,
        this.expenseDate,
        this.createdAt,
        this.visitID,
        this.toursMasterID,
        this.projectID,
        this.userMaster});

  UserExpense.fromJson(Map<String, dynamic> json) {
    userExpenseID = json['userExpenseID'];
    userMasterID = json['userMasterID'];
    expenseDate = json['expense_date'];
    createdAt = json['createdAt'];
    visitID = json['visitID'];
    toursMasterID = json['ToursMasterID'];
    projectID = json['projectID'];
    userMaster = json['userMaster'] != null
        ? new UserMaster.fromJson(json['userMaster'])
        : null;
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['userExpenseID'] = this.userExpenseID;
    data['userMasterID'] = this.userMasterID;
    data['expense_date'] = this.expenseDate;
    data['createdAt'] = this.createdAt;
    data['visitID'] = this.visitID;
    data['ToursMasterID'] = this.toursMasterID;
    data['projectID'] = this.projectID;
    if (this.userMaster != null) {
      data['userMaster'] = this.userMaster!.toJson();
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
  String? companyMasterId;
  String? email;
  String? userNumber;
  String? photo;
  String? firebaseToken;
  String? deviceType;

  UserMaster(
      {this.userMasterID,
        this.firstName,
        this.middleName,
        this.lastName,
        this.displayName,
        this.companyMasterId,
        this.email,
        this.userNumber,
        this.photo,
        this.firebaseToken,
        this.deviceType});

  UserMaster.fromJson(Map<String, dynamic> json) {
    userMasterID = json['userMasterID'];
    firstName = json['firstName'];
    middleName = json['middleName'];
    lastName = json['lastName'];
    displayName = json['displayName'];
    companyMasterId = json['companyMasterId'];
    email = json['email'];
    userNumber = json['userNumber'];
    photo = json['photo'];
    firebaseToken = json['firebaseToken'];
    deviceType = json['deviceType'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['userMasterID'] = this.userMasterID;
    data['firstName'] = this.firstName;
    data['middleName'] = this.middleName;
    data['lastName'] = this.lastName;
    data['displayName'] = this.displayName;
    data['companyMasterId'] = this.companyMasterId;
    data['email'] = this.email;
    data['userNumber'] = this.userNumber;
    data['photo'] = this.photo;
    data['firebaseToken'] = this.firebaseToken;
    data['deviceType'] = this.deviceType;
    return data;
  }
}

class Auth {
  String? authorizationRequestId;
  String? referenceID;
  String? userMasterID;
  int? authstatus;
  String? remarks;
  UserMaster? authorizedPerson;

  Auth(
      {this.authorizationRequestId,
        this.referenceID,
        this.userMasterID,
        this.authstatus,
        this.remarks,
        this.authorizedPerson});

  Auth.fromJson(Map<String, dynamic> json) {
    authorizationRequestId = json['AuthorizationRequestId'];
    referenceID = json['ReferenceID'];
    userMasterID = json['userMasterID'];
    authstatus = json['authstatus'];
    remarks = json['remarks'];
    authorizedPerson = json['authorizedPerson'] != null
        ? new UserMaster.fromJson(json['authorizedPerson'])
        : null;
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['AuthorizationRequestId'] = this.authorizationRequestId;
    data['ReferenceID'] = this.referenceID;
    data['userMasterID'] = this.userMasterID;
    data['authstatus'] = this.authstatus;
    data['remarks'] = this.remarks;
    if (this.authorizedPerson != null) {
      data['authorizedPerson'] = this.authorizedPerson!.toJson();
    }
    return data;
  }
}

class UserExpenseCalculations {
  dynamic accepted;
  dynamic pending;
  dynamic rejected;
  dynamic paid;

  UserExpenseCalculations(
      {this.accepted, this.pending, this.rejected, this.paid});

  UserExpenseCalculations.fromJson(Map<String, dynamic> json) {
    accepted = json['Accepted'];
    pending = json['Pending'];
    rejected = json['Rejected'];
    paid = json['Paid'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['Accepted'] = this.accepted;
    data['Pending'] = this.pending;
    data['Rejected'] = this.rejected;
    data['Paid'] = this.paid;
    return data;
  }
}
