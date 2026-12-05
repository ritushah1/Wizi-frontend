import 'package:hrms/models/city_model.dart';

class ExpenseDataModel {
  Data? data;
  int? status;

  ExpenseDataModel({this.data, this.status});

  ExpenseDataModel.fromJson(Map<String, dynamic> json) {
    data = json['data'] != null ? new Data.fromJson(json['data']) : null;
    status = json['status'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    if (this.data != null) {
      data['data'] = this.data!.toJson();
    }
    data['status'] = this.status;
    return data;
  }
}

class Data {
  int? userExpenseID;
  int? visitID;
  int? userMasterID;
  int? toursMasterID;
  String? expenseDate;
  int? status;
  int? projectID;
  String? createBy;
  String? serviceNumber;
  String? serviceDate;
  String? createdAt;
  String? updatedAt;
  UserMaster? userMaster;
  List<UserExpenseTransactions>? userExpenseTransactions;

  Data(
      {this.userExpenseID,
      this.visitID,
      this.userMasterID,
      this.toursMasterID,
      this.expenseDate,
      this.status,
      this.projectID,
      this.createBy,
      this.serviceNumber,
      this.serviceDate,
      this.createdAt,
      this.updatedAt,
      this.userMaster,
      this.userExpenseTransactions});

  Data.fromJson(Map<String, dynamic> json) {
    userExpenseID = json['userExpenseID'];
    visitID = json['visitID'];
    userMasterID = json['userMasterID'];
    toursMasterID = json['ToursMasterID'];
    expenseDate = json['expense_date'];
    status = json['status'];
    projectID = json['projectID'];
    createBy = json['createBy'];
    serviceNumber = json['serviceNumber'];
    serviceDate = json['serviceDate'];
    createdAt = json['createdAt'];
    updatedAt = json['updatedAt'];
    userMaster = json['userMaster'] != null ? new UserMaster.fromJson(json['userMaster']) : null;
    if (json['userExpenseTransactions'] != null) {
      userExpenseTransactions = <UserExpenseTransactions>[];
      json['userExpenseTransactions'].forEach((v) {
        userExpenseTransactions!.add(new UserExpenseTransactions.fromJson(v));
      });
    }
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
    data['serviceNumber'] = this.serviceNumber;
    data['serviceDate'] = this.serviceDate;
    data['createdAt'] = this.createdAt;
    data['updatedAt'] = this.updatedAt;
    if (this.userMaster != null) {
      data['userMaster'] = this.userMaster!.toJson();
    }
    if (this.userExpenseTransactions != null) {
      data['userExpenseTransactions'] = this.userExpenseTransactions!.map((v) => v.toJson()).toList();
    }
    return data;
  }
}

class UserMaster {
  int? userMasterID;
  String? displayName;
  String? companyMasterId;
  String? email;
  String? userNumber;
  String? photo;
  String? firebaseToken;
  String? deviceType;
  CompanyMaster? companyMaster;
  List<EmployeeJoiningDetails>? employeeJoiningDetails;
  List<EmployeeDivisions>? employeeDivisions;
  List<EmployeeDesignations>? employeeDesignations;
  List<EmployeeWorkingAreas>? employeeWorkingAreas;
  List<EmployeeBranches>? employeeBranches;
  List<EmployeeDepartments>? employeeDepartments;

  UserMaster(
      {this.userMasterID,
      this.displayName,
      this.companyMasterId,
      this.email,
      this.userNumber,
      this.photo,
      this.firebaseToken,
      this.deviceType,
      this.companyMaster,
      this.employeeJoiningDetails,
      this.employeeDivisions,
      this.employeeDesignations,
      this.employeeWorkingAreas,
      this.employeeBranches,
      this.employeeDepartments});

  UserMaster.fromJson(Map<String, dynamic> json) {
    userMasterID = json['userMasterID'];
    displayName = json['displayName'];
    companyMasterId = json['companyMasterId'];
    email = json['email'];
    userNumber = json['userNumber'];
    photo = json['photo'];
    firebaseToken = json['firebaseToken'];
    deviceType = json['deviceType'];
    companyMaster = json['companyMaster'] != null ? new CompanyMaster.fromJson(json['companyMaster']) : null;
    if (json['employeeJoiningDetails'] != null) {
      employeeJoiningDetails = <EmployeeJoiningDetails>[];
      json['employeeJoiningDetails'].forEach((v) {
        employeeJoiningDetails!.add(new EmployeeJoiningDetails.fromJson(v));
      });
    }
    if (json['employeeDivisions'] != null) {
      employeeDivisions = <EmployeeDivisions>[];
      json['employeeDivisions'].forEach((v) {
        employeeDivisions!.add(new EmployeeDivisions.fromJson(v));
      });
    }
    if (json['employeeDesignations'] != null) {
      employeeDesignations = <EmployeeDesignations>[];
      json['employeeDesignations'].forEach((v) {
        employeeDesignations!.add(new EmployeeDesignations.fromJson(v));
      });
    }
    if (json['employeeWorkingAreas'] != null) {
      employeeWorkingAreas = <EmployeeWorkingAreas>[];
      json['employeeWorkingAreas'].forEach((v) {
        employeeWorkingAreas!.add(new EmployeeWorkingAreas.fromJson(v));
      });
    }
    if (json['employeeBranches'] != null) {
      employeeBranches = <EmployeeBranches>[];
      json['employeeBranches'].forEach((v) {
        employeeBranches!.add(new EmployeeBranches.fromJson(v));
      });
    }
    if (json['employeeDepartments'] != null) {
      employeeDepartments = <EmployeeDepartments>[];
      json['employeeDepartments'].forEach((v) {
        employeeDepartments!.add(new EmployeeDepartments.fromJson(v));
      });
    }
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['userMasterID'] = this.userMasterID;
    data['displayName'] = this.displayName;
    data['companyMasterId'] = this.companyMasterId;
    data['email'] = this.email;
    data['userNumber'] = this.userNumber;
    data['photo'] = this.photo;
    data['firebaseToken'] = this.firebaseToken;
    data['deviceType'] = this.deviceType;
    if (this.companyMaster != null) {
      data['companyMaster'] = this.companyMaster!.toJson();
    }
    if (this.employeeJoiningDetails != null) {
      data['employeeJoiningDetails'] = this.employeeJoiningDetails!.map((v) => v.toJson()).toList();
    }
    if (this.employeeDivisions != null) {
      data['employeeDivisions'] = this.employeeDivisions!.map((v) => v.toJson()).toList();
    }
    if (this.employeeDesignations != null) {
      data['employeeDesignations'] = this.employeeDesignations!.map((v) => v.toJson()).toList();
    }
    if (this.employeeWorkingAreas != null) {
      data['employeeWorkingAreas'] = this.employeeWorkingAreas!.map((v) => v.toJson()).toList();
    }
    if (this.employeeBranches != null) {
      data['employeeBranches'] = this.employeeBranches!.map((v) => v.toJson()).toList();
    }
    if (this.employeeDepartments != null) {
      data['employeeDepartments'] = this.employeeDepartments!.map((v) => v.toJson()).toList();
    }
    return data;
  }
}

class CompanyMaster {
  int? companyMasterID;

  CompanyMaster({this.companyMasterID});

  CompanyMaster.fromJson(Map<String, dynamic> json) {
    companyMasterID = json['companyMasterID'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['companyMasterID'] = this.companyMasterID;
    return data;
  }
}

class EmployeeJoiningDetails {
  String? employeeCode;

  EmployeeJoiningDetails({this.employeeCode});

  EmployeeJoiningDetails.fromJson(Map<String, dynamic> json) {
    employeeCode = json['employeeCode'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['employeeCode'] = this.employeeCode;
    return data;
  }
}

class EmployeeDivisions {
  int? divisionId;
  String? startDate;
  Division? division;

  EmployeeDivisions({this.divisionId, this.startDate, this.division});

  EmployeeDivisions.fromJson(Map<String, dynamic> json) {
    divisionId = json['divisionId'];
    startDate = json['startDate'];
    division = json['division'] != null ? new Division.fromJson(json['division']) : null;
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['divisionId'] = this.divisionId;
    data['startDate'] = this.startDate;
    if (this.division != null) {
      data['division'] = this.division!.toJson();
    }
    return data;
  }
}

class Division {
  String? divisionName;

  Division({this.divisionName});

  Division.fromJson(Map<String, dynamic> json) {
    divisionName = json['divisionName'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['divisionName'] = this.divisionName;
    return data;
  }
}

class EmployeeDesignations {
  int? designationID;
  Designation? designation;

  EmployeeDesignations({this.designationID, this.designation});

  EmployeeDesignations.fromJson(Map<String, dynamic> json) {
    designationID = json['designationID'];
    designation = json['designation'] != null ? new Designation.fromJson(json['designation']) : null;
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['designationID'] = this.designationID;
    if (this.designation != null) {
      data['designation'] = this.designation!.toJson();
    }
    return data;
  }
}

class Designation {
  String? designationName;

  Designation({this.designationName});

  Designation.fromJson(Map<String, dynamic> json) {
    designationName = json['designationName'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['designationName'] = this.designationName;
    return data;
  }
}

class EmployeeWorkingAreas {
  int? workingAreaId;
  String? startDate;
  WorkingArea? workingArea;

  EmployeeWorkingAreas({this.workingAreaId, this.startDate, this.workingArea});

  EmployeeWorkingAreas.fromJson(Map<String, dynamic> json) {
    workingAreaId = json['workingAreaId'];
    startDate = json['startDate'];
    workingArea = json['workingArea'] != null ? new WorkingArea.fromJson(json['workingArea']) : null;
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['workingAreaId'] = this.workingAreaId;
    data['startDate'] = this.startDate;
    if (this.workingArea != null) {
      data['workingArea'] = this.workingArea!.toJson();
    }
    return data;
  }
}

class WorkingArea {
  String? workingAreaName;

  WorkingArea({this.workingAreaName});

  WorkingArea.fromJson(Map<String, dynamic> json) {
    workingAreaName = json['workingAreaName'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['workingAreaName'] = this.workingAreaName;
    return data;
  }
}

class EmployeeBranches {
  int? branchID;
  BranchMaster? branchMaster;

  EmployeeBranches({this.branchID, this.branchMaster});

  EmployeeBranches.fromJson(Map<String, dynamic> json) {
    branchID = json['branchID'];
    branchMaster = json['branchMaster'] != null ? new BranchMaster.fromJson(json['branchMaster']) : null;
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['branchID'] = this.branchID;
    if (this.branchMaster != null) {
      data['branchMaster'] = this.branchMaster!.toJson();
    }
    return data;
  }
}

class BranchMaster {
  String? branchName;

  BranchMaster({this.branchName});

  BranchMaster.fromJson(Map<String, dynamic> json) {
    branchName = json['branchName'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['branchName'] = this.branchName;
    return data;
  }
}

class EmployeeDepartments {
  int? departmentID;
  Department? department;

  EmployeeDepartments({this.departmentID, this.department});

  EmployeeDepartments.fromJson(Map<String, dynamic> json) {
    departmentID = json['departmentID'];
    department = json['department'] != null ? new Department.fromJson(json['department']) : null;
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['departmentID'] = this.departmentID;
    if (this.department != null) {
      data['department'] = this.department!.toJson();
    }
    return data;
  }
}

class Department {
  String? departmentName;

  Department({this.departmentName});

  Department.fromJson(Map<String, dynamic> json) {
    departmentName = json['departmentName'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['departmentName'] = this.departmentName;
    return data;
  }
}

class UserExpenseTransactions {
  int? userExpenseTransactionID;
  String? expenseAmount;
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
  String? erpJvid;
  String? authorizationStatus;
  int? status;
  String? createBy;
  String? updateBy;
  int? paymentId;
  String? authorizationCriteriaID;
  String? expensePurposeID;
  String? createdAt;
  String? updatedAt;
  ExpenseHead? expenseHead;
  Ep? ep;
  AuthorizationCriteriaMaster? authorizationCriteriaMaster;
  List<ExpenseAuthorizations>? expenseAuthorizations;
  List<Auth>? auth;
  String? expenseType;
  String? checkInDate;
  String? checkOutDate;
  num? days;
  String? vehicleType;
  num? value;
  String? policyType;
  int? cityMasterID;
  CityMaster? cityMaster;

  UserExpenseTransactions(
      {this.userExpenseTransactionID,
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
      this.erpJvid,
      this.authorizationStatus,
      this.status,
      this.createBy,
      this.updateBy,
      this.paymentId,
      this.authorizationCriteriaID,
      this.expensePurposeID,
      this.createdAt,
      this.updatedAt,
      this.expenseHead,
      this.ep,
      this.authorizationCriteriaMaster,
      this.expenseAuthorizations,
      this.auth,
      this.expenseType,
      this.checkInDate,
      this.checkOutDate,
      this.days,
      this.vehicleType,
      this.value,
      this.policyType,
      this.cityMasterID,
      this.cityMaster});

  UserExpenseTransactions.fromJson(Map<String, dynamic> json) {
    userExpenseTransactionID = json['userExpenseTransactionID'];
    expenseAmount = json['expenseAmount'].toString();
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
    erpJvid = json['erpJvid'];
    authorizationStatus = json['authorizationStatus'];
    status = json['status'];
    createBy = json['createBy'];
    updateBy = json['updateBy'];
    paymentId = json['payment_Id'];
    authorizationCriteriaID = json['AuthorizationCriteriaID'];
    expensePurposeID = json['expensePurposeID']?.toString();
    createdAt = json['createdAt'];
    updatedAt = json['updatedAt'];
    expenseType = json['expenseType'];
    checkInDate = json['checkInDate'];
    checkOutDate = json['checkOutDate'];
    days = json['days'];
    vehicleType = json['vehicleType'];
    value = json['value'];
    policyType = json['policyType'];
    cityMasterID = json['cityMasterID'];
    cityMaster = json['cityMaster'] != null ? new CityMaster.fromJson(json['cityMaster']) : null;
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
    data['expenseAmount'] = this.expenseAmount;
    data['attachFile'] = this.attachFile;
    data['attachFile2'] = this.attachFile2;
    data['attachFile3'] = this.attachFile3;
    data['attachFile4'] = this.attachFile4;
    data['description'] = this.description;
    data['version'] = this.version;
    data['erpJvid'] = this.erpJvid;
    data['authorizationStatus'] = this.authorizationStatus;
    data['status'] = this.status;
    data['createBy'] = this.createBy;
    data['updateBy'] = this.updateBy;
    data['payment_Id'] = this.paymentId;
    data['AuthorizationCriteriaID'] = this.authorizationCriteriaID;
    data['expensePurposeID'] = this.expensePurposeID;
    data['createdAt'] = this.createdAt;
    data['updatedAt'] = this.updatedAt;
    data['expenseType'] = this.expenseType;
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
    if (this.auth != null) {
      data['Auth'] = this.auth!.map((v) => v.toJson()).toList();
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

  AuthorizedPerson({this.userMasterID, this.displayName});

  AuthorizedPerson.fromJson(Map<String, dynamic> json) {
    userMasterID = json['userMasterID'];
    displayName = json['displayName'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['userMasterID'] = this.userMasterID;
    data['displayName'] = this.displayName;
    return data;
  }
}

class Auth {
  String? authorizationRequestId;
  int? authstatus;

  Auth({this.authorizationRequestId, this.authstatus});

  Auth.fromJson(Map<String, dynamic> json) {
    authorizationRequestId = json['AuthorizationRequestId'];
    authstatus = json['authstatus'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['AuthorizationRequestId'] = this.authorizationRequestId;
    data['authstatus'] = this.authstatus;
    return data;
  }
}
