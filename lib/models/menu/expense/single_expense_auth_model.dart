import 'package:hrms/models/city_model.dart';

class SingleExpenseAuthModel {
  int? status;
  List<Data>? data;
  int? totalcount;

  SingleExpenseAuthModel({this.status, this.data, this.totalcount});

  SingleExpenseAuthModel.fromJson(Map<String, dynamic> json) {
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
  bool isSelected = false;
  String? authorizationRequestId;
  String? referenceID;
  String? userMasterID;
  int? status;
  int? authstatus;
  String? remarks;
  String? createBy;
  int? viewstatus;
  String? createdAt;
  String? updatedAt;
  UserExpenseTransaction? userExpenseTransaction;
  AuthorizedPerson? authorizedPerson;

  Data(
      {this.authorizationRequestId,
      this.referenceID,
      this.userMasterID,
      this.status,
      this.authstatus,
      this.remarks,
      this.createBy,
      this.viewstatus,
      this.createdAt,
      this.updatedAt,
      this.userExpenseTransaction,
      this.authorizedPerson});

  Data.fromJson(Map<String, dynamic> json) {
    authorizationRequestId = json['AuthorizationRequestId'];
    referenceID = json['ReferenceID'];
    userMasterID = json['userMasterID'];
    status = json['status'];
    authstatus = json['authstatus'];
    remarks = json['remarks'];
    createBy = json['createBy'];
    viewstatus = json['viewstatus'];
    createdAt = json['createdAt'];
    updatedAt = json['updatedAt'];
    userExpenseTransaction = json['userExpenseTransaction'] != null
        ? new UserExpenseTransaction.fromJson(json['userExpenseTransaction'])
        : null;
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
    data['viewstatus'] = this.viewstatus;
    data['createdAt'] = this.createdAt;
    data['updatedAt'] = this.updatedAt;
    if (this.userExpenseTransaction != null) {
      data['userExpenseTransaction'] = this.userExpenseTransaction!.toJson();
    }
    if (this.authorizedPerson != null) {
      data['authorizedPerson'] = this.authorizedPerson!.toJson();
    }
    return data;
  }
}

class UserExpenseTransaction {
  int? userExpenseTransactionID;
  dynamic oldExpenseTransID;
  int? userExpenseID;
  int? expenseHeadId;
  dynamic expensePriceRuleID;
  dynamic expenseAmount;
  String? description;
  dynamic version;
  dynamic erpJvid;
  String? authorizationStatus;
  int? status;
  String? createBy;
  String? authorizationCriteriaID;
  String? expensePurposeID;
  dynamic paidAmount;
  ExpenseHead? expenseHead;
  UserExpense? userExpense;
  String? attachFile;
  String? attachFile2;
  String? attachFile3;
  String? attachFile4;
  String? checkInDate;
  String? checkOutDate;
  num? days;
  String? vehicleType;
  num? value;
  String? policyType;
  int? cityMasterID;
  CityMaster? cityMaster;

  UserExpenseTransaction(
      {this.userExpenseTransactionID,
      this.oldExpenseTransID,
      this.userExpenseID,
      this.expenseHeadId,
      this.expensePriceRuleID,
      this.expenseAmount,
      this.description,
      this.version,
      this.erpJvid,
      this.authorizationStatus,
      this.status,
      this.createBy,
      this.authorizationCriteriaID,
      this.expensePurposeID,
      this.paidAmount,
      this.expenseHead,
      this.userExpense,
      this.attachFile,
      this.attachFile2,
      this.attachFile3,
      this.attachFile4,
      this.checkInDate,
      this.checkOutDate,
      this.days,
      this.vehicleType,
      this.value,
      this.policyType,
      this.cityMasterID,
      this.cityMaster});

  UserExpenseTransaction.fromJson(Map<String, dynamic> json) {
    userExpenseTransactionID = json['userExpenseTransactionID'];
    oldExpenseTransID = json['oldExpenseTransID'];
    userExpenseID = json['userExpenseID'];
    expenseHeadId = json['expenseHeadId'];
    expensePriceRuleID = json['expensePriceRuleID'];
    expenseAmount = json['expenseAmount'];
    description = json['description'];
    version = json['version'];
    erpJvid = json['erpJvid'];
    authorizationStatus = json['authorizationStatus'];
    status = json['status'];
    createBy = json['createBy'];
    authorizationCriteriaID = json['AuthorizationCriteriaID'];
    expensePurposeID = json['expensePurposeID'];
    paidAmount = json['paidAmount'];
    expenseHead = json['expenseHead'] != null ? new ExpenseHead.fromJson(json['expenseHead']) : null;
    userExpense = json['userExpense'] != null ? new UserExpense.fromJson(json['userExpense']) : null;
    attachFile = json['attachFile'];
    attachFile2 = json['attachFile2'];
    attachFile3 = json['attachFile3'];
    attachFile4 = json['attachFile4'];
    checkInDate = json['checkInDate'];
    checkOutDate = json['checkOutDate'];
    days = json['days'];
    vehicleType = json['vehicleType'];
    value = json['value'];
    policyType = json['policyType'];
    cityMasterID = json['cityMasterID'];
    cityMaster = json['cityMaster'] != null ? new CityMaster.fromJson(json['cityMaster']) : null;
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['userExpenseTransactionID'] = this.userExpenseTransactionID;
    data['oldExpenseTransID'] = this.oldExpenseTransID;
    data['userExpenseID'] = this.userExpenseID;
    data['expenseHeadId'] = this.expenseHeadId;
    data['expensePriceRuleID'] = this.expensePriceRuleID;
    data['expenseAmount'] = this.expenseAmount;
    data['description'] = this.description;
    data['version'] = this.version;
    data['erpJvid'] = this.erpJvid;
    data['authorizationStatus'] = this.authorizationStatus;
    data['status'] = this.status;
    data['createBy'] = this.createBy;
    data['AuthorizationCriteriaID'] = this.authorizationCriteriaID;
    data['expensePurposeID'] = this.expensePurposeID;
    data['paidAmount'] = this.paidAmount;
    if (this.expenseHead != null) {
      data['expenseHead'] = this.expenseHead!.toJson();
    }
    if (this.userExpense != null) {
      data['userExpense'] = this.userExpense!.toJson();
    }
    data['attachFile'] = this.attachFile;
    data['attachFile2'] = this.attachFile2;
    data['attachFile3'] = this.attachFile3;
    data['attachFile4'] = this.attachFile4;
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
  dynamic accountHeadID;
  int? expenseCategoryId;

  ExpenseHead({this.expenseHeadId, this.expenseHead, this.accountHeadID, this.expenseCategoryId});

  ExpenseHead.fromJson(Map<String, dynamic> json) {
    expenseHeadId = json['expenseHeadId'];
    expenseHead = json['expenseHead'];
    accountHeadID = json['accountHeadID'];
    expenseCategoryId = json['expenseCategoryId'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['expenseHeadId'] = this.expenseHeadId;
    data['expenseHead'] = this.expenseHead;
    data['accountHeadID'] = this.accountHeadID;
    data['expenseCategoryId'] = this.expenseCategoryId;
    return data;
  }
}

class UserExpense {
  int? userExpenseID;
  int? visitID;
  int? userMasterID;
  int? toursMasterID;
  String? expenseDate;
  int? projectID;
  String? serviceNumber;
  String? serviceDate;
  UserMaster? userMaster;
  UserExpense(
      {this.userExpenseID,
      this.visitID,
      this.userMasterID,
      this.toursMasterID,
      this.expenseDate,
      this.projectID,
      this.serviceNumber,
      this.serviceDate,
      this.userMaster});

  UserExpense.fromJson(Map<String, dynamic> json) {
    userExpenseID = json['userExpenseID'];
    visitID = json['visitID'];
    userMasterID = json['userMasterID'];
    toursMasterID = json['ToursMasterID'];
    expenseDate = json['expense_date'];
    projectID = json['projectID'];
    serviceNumber = json['serviceNumber'];
    serviceDate = json['serviceDate'];
    userMaster = json['userMaster'] != null ? new UserMaster.fromJson(json['userMaster']) : null;
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['userExpenseID'] = this.userExpenseID;
    data['visitID'] = this.visitID;
    data['userMasterID'] = this.userMasterID;
    data['ToursMasterID'] = this.toursMasterID;
    data['expense_date'] = this.expenseDate;
    data['projectID'] = this.projectID;
    data['serviceNumber'] = this.serviceNumber;
    data['serviceDate'] = this.serviceDate;
    if (this.userMaster != null) {
      data['userMaster'] = this.userMaster!.toJson();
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
  List<EmployeeJoiningDetails>? employeeJoiningDetails;
  List<EmployeeWorkingAreas>? employeeWorkingAreas;
  List<EmployeeDivisions>? employeeDivisions;
  List<EmployeeBranches>? employeeBranches;
  List<EmployeeDesignations>? employeeDesignations;
  List<EmployeeDepartments>? employeeDepartments;

  UserMaster(
      {this.userMasterID,
      this.displayName,
      this.companyMasterId,
      this.email,
      this.userNumber,
      this.photo,
      this.employeeJoiningDetails,
      this.employeeWorkingAreas,
      this.employeeDivisions,
      this.employeeBranches,
      this.employeeDesignations,
      this.employeeDepartments});

  UserMaster.fromJson(Map<String, dynamic> json) {
    userMasterID = json['userMasterID'];
    displayName = json['displayName'];
    companyMasterId = json['companyMasterId'];
    email = json['email'];
    userNumber = json['userNumber'];
    photo = json['photo'];
    if (json['employeeJoiningDetails'] != null) {
      employeeJoiningDetails = <EmployeeJoiningDetails>[];
      json['employeeJoiningDetails'].forEach((v) {
        employeeJoiningDetails!.add(new EmployeeJoiningDetails.fromJson(v));
      });
    }
    if (json['employeeWorkingAreas'] != null) {
      employeeWorkingAreas = <EmployeeWorkingAreas>[];
      json['employeeWorkingAreas'].forEach((v) {
        employeeWorkingAreas!.add(new EmployeeWorkingAreas.fromJson(v));
      });
    }
    if (json['employeeDivisions'] != null) {
      employeeDivisions = <EmployeeDivisions>[];
      json['employeeDivisions'].forEach((v) {
        employeeDivisions!.add(new EmployeeDivisions.fromJson(v));
      });
    }
    if (json['employeeBranches'] != null) {
      employeeBranches = <EmployeeBranches>[];
      json['employeeBranches'].forEach((v) {
        employeeBranches!.add(new EmployeeBranches.fromJson(v));
      });
    }
    if (json['employeeDesignations'] != null) {
      employeeDesignations = <EmployeeDesignations>[];
      json['employeeDesignations'].forEach((v) {
        employeeDesignations!.add(new EmployeeDesignations.fromJson(v));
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
    if (this.employeeJoiningDetails != null) {
      data['employeeJoiningDetails'] = this.employeeJoiningDetails!.map((v) => v.toJson()).toList();
    }
    if (this.employeeWorkingAreas != null) {
      data['employeeWorkingAreas'] = this.employeeWorkingAreas!.map((v) => v.toJson()).toList();
    }
    if (this.employeeDivisions != null) {
      data['employeeDivisions'] = this.employeeDivisions!.map((v) => v.toJson()).toList();
    }
    if (this.employeeBranches != null) {
      data['employeeBranches'] = this.employeeBranches!.map((v) => v.toJson()).toList();
    }
    if (this.employeeDesignations != null) {
      data['employeeDesignations'] = this.employeeDesignations!.map((v) => v.toJson()).toList();
    }
    if (this.employeeDepartments != null) {
      data['employeeDepartments'] = this.employeeDepartments!.map((v) => v.toJson()).toList();
    }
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

class AuthorizedPerson {
  int? userMasterID;
  String? displayName;
  CompanyMaster? companyMaster;

  AuthorizedPerson({this.userMasterID, this.displayName, this.companyMaster});

  AuthorizedPerson.fromJson(Map<String, dynamic> json) {
    userMasterID = json['userMasterID'];
    displayName = json['displayName'];
    companyMaster = json['companyMaster'] != null ? new CompanyMaster.fromJson(json['companyMaster']) : null;
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['userMasterID'] = this.userMasterID;
    data['displayName'] = this.displayName;
    if (this.companyMaster != null) {
      data['companyMaster'] = this.companyMaster!.toJson();
    }
    return data;
  }
}

class CompanyMaster {
  String? companyName;

  CompanyMaster({this.companyName});

  CompanyMaster.fromJson(Map<String, dynamic> json) {
    companyName = json['companyName'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['companyName'] = this.companyName;
    return data;
  }
}
