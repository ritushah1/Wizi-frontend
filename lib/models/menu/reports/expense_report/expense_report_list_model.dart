import 'package:hrms/models/city_model.dart';

class ExpenseReportListModel {
  List<Data>? data;
  int? totalcount;

  ExpenseReportListModel({this.data, this.totalcount});

  ExpenseReportListModel.fromJson(Map<String, dynamic> json) {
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
  String? description;
  int? version;
  dynamic erpJvid;
  String? authorizationStatus;
  int? status;
  String? createBy;
  String? updateBy;
  dynamic paymentId;
  String? authorizationCriteriaID;
  String? createdAt;
  String? updatedAt;
  List<Auth>? auth;
  AuthorizationCriteriaMaster? authorizationCriteriaMaster;
  ExpenseHead? expenseHead;
  Ep? ep;
  UserExpense? userExpense;
  String? authorization;
  String? authorizationCriteria;
  String? checkInDate;
  String? checkOutDate;
  num? days;
  String? vehicleType;
  num? value;
  String? policyType;
  int? cityMasterID;
  CityMaster? cityMaster;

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
      this.description,
      this.version,
      this.erpJvid,
      this.authorizationStatus,
      this.status,
      this.createBy,
      this.updateBy,
      this.paymentId,
      this.authorizationCriteriaID,
      this.createdAt,
      this.updatedAt,
      this.auth,
      this.authorizationCriteriaMaster,
      this.expenseHead,
      this.ep,
      this.userExpense,
      this.authorization,
      this.authorizationCriteria,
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
    description = json['description'];
    version = json['version'];
    erpJvid = json['erpJvid'];
    authorizationStatus = json['authorizationStatus'];
    status = json['status'];
    createBy = json['createBy'];
    updateBy = json['updateBy'];
    paymentId = json['payment_Id'];
    authorizationCriteriaID = json['AuthorizationCriteriaID'];
    createdAt = json['createdAt'];
    updatedAt = json['updatedAt'];
    if (json['Auth'] != null) {
      auth = <Auth>[];
      json['Auth'].forEach((v) {
        auth!.add(new Auth.fromJson(v));
      });
    }
    authorizationCriteriaMaster = json['AuthorizationCriteriaMaster'] != null
        ? new AuthorizationCriteriaMaster.fromJson(json['AuthorizationCriteriaMaster'])
        : null;
    expenseHead = json['expenseHead'] != null ? new ExpenseHead.fromJson(json['expenseHead']) : null;
    ep = json['ep'] != null ? new Ep.fromJson(json['ep']) : null;
    userExpense = json['userExpense'] != null ? new UserExpense.fromJson(json['userExpense']) : null;
    authorization = json['Authorization'];
    authorizationCriteria = json['Authorization Criteria'];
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
    data['createdAt'] = this.createdAt;
    data['updatedAt'] = this.updatedAt;
    if (this.auth != null) {
      data['Auth'] = this.auth!.map((v) => v.toJson()).toList();
    }
    if (this.authorizationCriteriaMaster != null) {
      data['AuthorizationCriteriaMaster'] = this.authorizationCriteriaMaster!.toJson();
    }
    if (this.expenseHead != null) {
      data['expenseHead'] = this.expenseHead!.toJson();
    }
    if (this.ep != null) {
      data['ep'] = this.ep!.toJson();
    }
    if (this.userExpense != null) {
      data['userExpense'] = this.userExpense!.toJson();
    }
    data['Authorization'] = this.authorization;
    data['Authorization Criteria'] = this.authorizationCriteria;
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

class Auth {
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

  Auth(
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

  Auth.fromJson(Map<String, dynamic> json) {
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
  String? displayName;
  int? userMasterID;
  String? userNumber;

  AuthorizedPerson({this.displayName, this.userMasterID, this.userNumber});

  AuthorizedPerson.fromJson(Map<String, dynamic> json) {
    displayName = json['displayName'];
    userMasterID = json['userMasterID'];
    userNumber = json['userNumber'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['displayName'] = this.displayName;
    data['userMasterID'] = this.userMasterID;
    data['userNumber'] = this.userNumber;
    return data;
  }
}

class AuthorizationCriteriaMaster {
  String? authorizationCriteria;

  AuthorizationCriteriaMaster({this.authorizationCriteria});

  AuthorizationCriteriaMaster.fromJson(Map<String, dynamic> json) {
    authorizationCriteria = json['AuthorizationCriteria'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['AuthorizationCriteria'] = this.authorizationCriteria;
    return data;
  }
}

class ExpenseHead {
  int? expenseHeadId;
  String? expenseHead;
  String? accountHeadID;
  int? expenseCategoryId;
  ExpenseCategory? expenseCategory;

  ExpenseHead({this.expenseHeadId, this.expenseHead, this.accountHeadID, this.expenseCategoryId, this.expenseCategory});

  ExpenseHead.fromJson(Map<String, dynamic> json) {
    expenseHeadId = json['expenseHeadId'];
    expenseHead = json['expenseHead'];
    accountHeadID = json['accountHeadID'];
    expenseCategoryId = json['expenseCategoryId'];
    expenseCategory = json['expenseCategory'] != null ? new ExpenseCategory.fromJson(json['expenseCategory']) : null;
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['expenseHeadId'] = this.expenseHeadId;
    data['expenseHead'] = this.expenseHead;
    data['accountHeadID'] = this.accountHeadID;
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

class UserExpense {
  int? userExpenseID;
  int? visitID;
  int? userMasterID;
  int? toursMasterID;
  String? expenseDate;
  int? projectID;
  UserMaster? userMaster;
  Visit? visit;
  ToursMaster? toursMaster;
  Project? project;

  UserExpense(
      {this.userExpenseID,
      this.visitID,
      this.userMasterID,
      this.toursMasterID,
      this.expenseDate,
      this.projectID,
      this.userMaster,
      this.visit,
      this.toursMaster,
      this.project});

  UserExpense.fromJson(Map<String, dynamic> json) {
    userExpenseID = json['userExpenseID'];
    visitID = json['visitID'];
    userMasterID = json['userMasterID'];
    toursMasterID = json['ToursMasterID'];
    expenseDate = json['expense_date'];
    projectID = json['projectID'];
    userMaster = json['userMaster'] != null ? new UserMaster.fromJson(json['userMaster']) : null;
    visit = json['visit'];
    toursMaster = json['ToursMaster'] != null ? new ToursMaster.fromJson(json['ToursMaster']) : null;
    project = json['project'] != null ? new Project.fromJson(json['project']) : null;
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['userExpenseID'] = this.userExpenseID;
    data['visitID'] = this.visitID;
    data['userMasterID'] = this.userMasterID;
    data['ToursMasterID'] = this.toursMasterID;
    data['expense_date'] = this.expenseDate;
    data['projectID'] = this.projectID;
    if (this.userMaster != null) {
      data['userMaster'] = this.userMaster!.toJson();
    }
    if (this.visit != null) {
      data['visit'] = this.visit!.toJson();
    }
    if (this.toursMaster != null) {
      data['ToursMaster'] = this.toursMaster!.toJson();
    }
    if (this.project != null) {
      data['project'] = this.project!.toJson();
    }
    return data;
  }
}

class Visit {
  int? visitID;
  int? customerID;
  int? assignID;
  String? visitDate;
  String? visitTime;
  Customer? customer;

  Visit({this.visitID, this.customerID, this.assignID, this.visitDate, this.visitTime, this.customer});

  Visit.fromJson(Map<String, dynamic> json) {
    visitID = json['visitID'];
    customerID = json['customerID'];
    assignID = json['assignID'];
    visitDate = json['visitDate'];
    visitTime = json['visitTime'];
    customer = json['customer'] != null ? new Customer.fromJson(json['customer']) : null;
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['visitID'] = this.visitID;
    data['customerID'] = this.customerID;
    data['assignID'] = this.assignID;
    data['visitDate'] = this.visitDate;
    data['visitTime'] = this.visitTime;
    if (this.customer != null) {
      data['customer'] = this.customer!.toJson();
    }
    return data;
  }
}

class Customer {
  int? customerID;
  String? companyName;
  String? customerName;

  Customer({this.customerID, this.companyName, this.customerName});

  Customer.fromJson(Map<String, dynamic> json) {
    customerID = json['customerID'];
    companyName = json['companyName'];
    customerName = json['customerName'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['customerID'] = this.customerID;
    data['companyName'] = this.companyName;
    data['customerName'] = this.customerName;
    return data;
  }
}

class UserMaster {
  String? displayName;
  int? userMasterID;
  String? userNumber;
  List<EmpJoin>? empJoin;
  List<EmpBranch>? empBranch;
  List<EmpDept>? empDept;
  List<EmpDesig>? empDesig;
  List<EmpDiv>? empDiv;
  List<EmpArea>? empArea;
  String? accountNo;
  String? ifscCode;
  String? bankName;

  UserMaster(
      {this.displayName,
      this.userMasterID,
      this.userNumber,
      this.empJoin,
      this.empBranch,
      this.empDept,
      this.empDesig,
      this.empDiv,
      this.empArea,
      this.accountNo,
      this.ifscCode,
      this.bankName});

  UserMaster.fromJson(Map<String, dynamic> json) {
    displayName = json['displayName'];
    userMasterID = json['userMasterID'];
    userNumber = json['userNumber'];
    if (json['emp_join'] != null) {
      empJoin = <EmpJoin>[];
      json['emp_join'].forEach((v) {
        empJoin!.add(new EmpJoin.fromJson(v));
      });
    }
    if (json['emp_branch'] != null) {
      empBranch = <EmpBranch>[];
      json['emp_branch'].forEach((v) {
        empBranch!.add(new EmpBranch.fromJson(v));
      });
    }
    if (json['emp_dept'] != null) {
      empDept = <EmpDept>[];
      json['emp_dept'].forEach((v) {
        empDept!.add(new EmpDept.fromJson(v));
      });
    }
    if (json['emp_desig'] != null) {
      empDesig = <EmpDesig>[];
      json['emp_desig'].forEach((v) {
        empDesig!.add(new EmpDesig.fromJson(v));
      });
    }
    if (json['emp_div'] != null) {
      empDiv = <EmpDiv>[];
      json['emp_div'].forEach((v) {
        empDiv!.add(new EmpDiv.fromJson(v));
      });
    }
    if (json['emp_area'] != null) {
      empArea = <EmpArea>[];
      json['emp_area'].forEach((v) {
        empArea!.add(new EmpArea.fromJson(v));
      });
    }
    accountNo = json['accountNo'];
    ifscCode = json['ifscCode'];
    bankName = json['bankName'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['displayName'] = this.displayName;
    data['userMasterID'] = this.userMasterID;
    data['userNumber'] = this.userNumber;
    if (this.empJoin != null) {
      data['emp_join'] = this.empJoin!.map((v) => v.toJson()).toList();
    }
    if (this.empBranch != null) {
      data['emp_branch'] = this.empBranch!.map((v) => v.toJson()).toList();
    }
    if (this.empDept != null) {
      data['emp_dept'] = this.empDept!.map((v) => v.toJson()).toList();
    }
    if (this.empDesig != null) {
      data['emp_desig'] = this.empDesig!.map((v) => v.toJson()).toList();
    }
    if (this.empDiv != null) {
      data['emp_div'] = this.empDiv!.map((v) => v.toJson()).toList();
    }
    if (this.empArea != null) {
      data['emp_area'] = this.empArea!.map((v) => v.toJson()).toList();
    }
    data['accountNo'] = this.accountNo;
    data['ifscCode'] = this.ifscCode;
    data['bankName'] = this.bankName;
    return data;
  }
}

class EmpJoin {
  int? userMasterID;
  String? bankAccountNo;
  String? bankIFSC;
  int? bankMasterID;
  String? employeeCode;
  int? bankAccountStatus;
  BankMaster? bankMaster;

  EmpJoin(
      {this.userMasterID,
      this.bankAccountNo,
      this.bankIFSC,
      this.bankMasterID,
      this.employeeCode,
      this.bankAccountStatus,
      this.bankMaster});

  EmpJoin.fromJson(Map<String, dynamic> json) {
    userMasterID = json['userMasterID'];
    bankAccountNo = json['bankAccountNo'];
    bankIFSC = json['bankIFSC'];
    bankMasterID = json['bankMasterID'];
    employeeCode = json['employeeCode'];
    bankAccountStatus = json['bankAccountStatus'];
    bankMaster = json['bankMaster'] != null ? new BankMaster.fromJson(json['bankMaster']) : null;
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['userMasterID'] = this.userMasterID;
    data['bankAccountNo'] = this.bankAccountNo;
    data['bankIFSC'] = this.bankIFSC;
    data['bankMasterID'] = this.bankMasterID;
    data['employeeCode'] = this.employeeCode;
    data['bankAccountStatus'] = this.bankAccountStatus;
    if (this.bankMaster != null) {
      data['bankMaster'] = this.bankMaster!.toJson();
    }
    return data;
  }
}

class BankMaster {
  String? bankName;

  BankMaster({this.bankName});

  BankMaster.fromJson(Map<String, dynamic> json) {
    bankName = json['bankName'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['bankName'] = this.bankName;
    return data;
  }
}

class EmpBranch {
  int? branchID;
  BranchMaster? branchMaster;

  EmpBranch({this.branchID, this.branchMaster});

  EmpBranch.fromJson(Map<String, dynamic> json) {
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
  String? branchAddress;

  BranchMaster({this.branchName, this.branchAddress});

  BranchMaster.fromJson(Map<String, dynamic> json) {
    branchName = json['branchName'];
    branchAddress = json['branchAddress'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['branchName'] = this.branchName;
    data['branchAddress'] = this.branchAddress;
    return data;
  }
}

class EmpDept {
  int? departmentID;
  Department? department;

  EmpDept({this.departmentID, this.department});

  EmpDept.fromJson(Map<String, dynamic> json) {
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

class EmpDesig {
  int? designationID;
  Designation? designation;

  EmpDesig({this.designationID, this.designation});

  EmpDesig.fromJson(Map<String, dynamic> json) {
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

class EmpDiv {
  int? divisionId;
  String? startDate;
  Division? division;

  EmpDiv({this.divisionId, this.startDate, this.division});

  EmpDiv.fromJson(Map<String, dynamic> json) {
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

class EmpArea {
  int? workingAreaId;
  String? startDate;
  WorkingArea? workingArea;

  EmpArea({this.workingAreaId, this.startDate, this.workingArea});

  EmpArea.fromJson(Map<String, dynamic> json) {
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

class ToursMaster {
  String? toursMasterID;
  String? toursName;

  ToursMaster({this.toursMasterID, this.toursName});

  ToursMaster.fromJson(Map<String, dynamic> json) {
    toursMasterID = json['ToursMasterID'];
    toursName = json['ToursName'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['ToursMasterID'] = this.toursMasterID;
    data['ToursName'] = this.toursName;
    return data;
  }
}

class Project {
  String? projectID;
  String? projectName;

  Project({this.projectID, this.projectName});

  Project.fromJson(Map<String, dynamic> json) {
    projectID = json['projectID'];
    projectName = json['projectName'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['projectID'] = this.projectID;
    data['projectName'] = this.projectName;
    return data;
  }
}
