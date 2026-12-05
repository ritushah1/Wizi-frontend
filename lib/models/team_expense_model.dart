import 'package:hrms/models/city_model.dart';

class TeamExpenseRequest {
  int? status;
  List<Data>? data;
  int? totalcount;

  TeamExpenseRequest({this.status, this.data, this.totalcount});

  TeamExpenseRequest.fromJson(Map<String, dynamic> json) {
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
  ExpenseSummary? expenseSummary;
  List<UserExpenseTransactions>? userExpenseTransactions;
  UserMaster? userMaster;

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
      this.expenseSummary,
      this.userExpenseTransactions,
      this.userMaster});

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
    expenseSummary = json['expenseSummary'] != null ? new ExpenseSummary.fromJson(json['expenseSummary']) : null;
    if (json['userExpenseTransactions'] != null) {
      userExpenseTransactions = <UserExpenseTransactions>[];
      json['userExpenseTransactions'].forEach((v) {
        userExpenseTransactions!.add(new UserExpenseTransactions.fromJson(v));
      });
    }
    userMaster = json['userMaster'] != null ? new UserMaster.fromJson(json['userMaster']) : null;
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
    if (this.expenseSummary != null) {
      data['expenseSummary'] = this.expenseSummary!.toJson();
    }
    if (this.userExpenseTransactions != null) {
      data['userExpenseTransactions'] = this.userExpenseTransactions!.map((v) => v.toJson()).toList();
    }
    if (this.userMaster != null) {
      data['userMaster'] = this.userMaster!.toJson();
    }
    return data;
  }
}

class ExpenseSummary {
  dynamic pending;
  dynamic approved;
  dynamic rejected;
  dynamic total;
  dynamic pendingAmount;
  dynamic approvedAmount;
  dynamic rejectedAmount;
  dynamic totalExpenseAmount;

  ExpenseSummary(
      {this.pending,
      this.approved,
      this.rejected,
      this.total,
      this.pendingAmount,
      this.approvedAmount,
      this.rejectedAmount,
      this.totalExpenseAmount});

  ExpenseSummary.fromJson(Map<String, dynamic> json) {
    pending = json['pending'];
    approved = json['approved'];
    rejected = json['rejected'];
    total = json['total'];
    pendingAmount = json['pendingAmount'];
    approvedAmount = json['approvedAmount'];
    rejectedAmount = json['rejectedAmount'];
    totalExpenseAmount = json['totalExpenseAmount'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['pending'] = this.pending;
    data['approved'] = this.approved;
    data['rejected'] = this.rejected;
    data['total'] = this.total;
    data['pendingAmount'] = this.pendingAmount;
    data['approvedAmount'] = this.approvedAmount;
    data['rejectedAmount'] = this.rejectedAmount;
    data['totalExpenseAmount'] = this.totalExpenseAmount;
    return data;
  }
}

class UserExpenseTransactions {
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
  String? description;
  dynamic version;
  String? authorizationStatus;
  int? status;
  String? createBy;
  String? updateBy;
  String? authorizationCriteriaID;
  String? createdAt;
  String? updatedAt;
  List<ExpenseAuthorizations>? expenseAuthorizations;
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
      this.oldExpenseTransID,
      this.userExpenseID,
      this.expenseHeadId,
      this.expensePriceRuleID,
      this.expenseAmount,
      this.attachFile,
      this.attachFile2,
      this.attachFile3,
      this.attachFile4,
      this.description,
      this.version,
      this.authorizationStatus,
      this.status,
      this.createBy,
      this.updateBy,
      this.authorizationCriteriaID,
      this.createdAt,
      this.updatedAt,
      this.expenseAuthorizations,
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
    oldExpenseTransID = json['oldExpenseTransID'];
    userExpenseID = json['userExpenseID'];
    expenseHeadId = json['expenseHeadId'];
    expensePriceRuleID = json['expensePriceRuleID'];
    expenseAmount = json['expenseAmount'];
    attachFile = json['attachFile'];
    attachFile2 = json['attachFile2'];
    attachFile3 = json['attachFile3'];
    attachFile4 = json['attachFile4'];
    description = json['description'];
    version = json['version'];
    authorizationStatus = json['authorizationStatus'];
    status = json['status'];
    createBy = json['createBy'];
    updateBy = json['updateBy'];
    authorizationCriteriaID = json['AuthorizationCriteriaID'];
    createdAt = json['createdAt'];
    updatedAt = json['updatedAt'];
    checkInDate = json['checkInDate'];
    checkOutDate = json['checkOutDate'];
    days = json['days'];
    vehicleType = json['vehicleType'];
    value = json['value'];
    policyType = json['policyType'];
    cityMasterID = json['cityMasterID'];
    cityMaster = json['cityMaster'] != null ? new CityMaster.fromJson(json['cityMaster']) : null;
    if (json['expenseAuthorizations'] != null) {
      expenseAuthorizations = <ExpenseAuthorizations>[];
      json['expenseAuthorizations'].forEach((v) {
        expenseAuthorizations!.add(new ExpenseAuthorizations.fromJson(v));
      });
    }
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
    if (this.expenseAuthorizations != null) {
      data['expenseAuthorizations'] = this.expenseAuthorizations!.map((v) => v.toJson()).toList();
    }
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
  int? viewstatus;
  String? createdAt;
  String? updatedAt;

  ExpenseAuthorizations(
      {this.authorizationRequestId,
      this.referenceID,
      this.userMasterID,
      this.status,
      this.authstatus,
      this.remarks,
      this.createBy,
      this.viewstatus,
      this.createdAt,
      this.updatedAt});

  ExpenseAuthorizations.fromJson(Map<String, dynamic> json) {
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
