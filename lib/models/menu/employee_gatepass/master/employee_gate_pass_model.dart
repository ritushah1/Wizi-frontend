class EmployeeGatePassModel {
  String? message;
  List<Data>? data;
  int? totalcount;
  int? page;
  int? pageSize;

  EmployeeGatePassModel({this.message, this.data, this.totalcount, this.page, this.pageSize});

  EmployeeGatePassModel.fromJson(Map<String, dynamic> json) {
    message = json['message'];
    if (json['data'] != null) {
      data = <Data>[];
      json['data'].forEach((v) {
        data!.add(new Data.fromJson(v));
      });
    }
    totalcount = json['totalcount'];
    page = json['page'];
    pageSize = json['pageSize'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['message'] = this.message;
    if (this.data != null) {
      data['data'] = this.data!.map((v) => v.toJson()).toList();
    }
    data['totalcount'] = this.totalcount;
    data['page'] = this.page;
    data['pageSize'] = this.pageSize;
    return data;
  }
}

class Data {
  String? id;
  String? description;
  String? date;
  String? fromTime;
  String? toTime;
  String? status;
  String? purposeFor;
  dynamic authorizationStatus;
  dynamic rejectionRemarks;
  String? createdAt;
  String? updatedAt;
  dynamic deletedAt;
  int? createBy;
  int? updateBy;
  dynamic deleteBy;
  int? userMasterId;
  int? companyMasterId;
  CompanyMaster? companyMaster;
  CreatedByUser? createdByUser;
  Employee? employee;
  List<LastCheck>? lastCheck;
  String? designation;
  String? department;
  String? branch;

  Data(
      {this.id,
      this.description,
      this.date,
      this.fromTime,
      this.toTime,
      this.status,
      this.purposeFor,
      this.authorizationStatus,
      this.rejectionRemarks,
      this.createdAt,
      this.updatedAt,
      this.deletedAt,
      this.createBy,
      this.updateBy,
      this.deleteBy,
      this.userMasterId,
      this.companyMasterId,
      this.companyMaster,
      this.createdByUser,
      this.employee,
      this.lastCheck,
      this.designation,
      this.department,
      this.branch});

  Data.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    description = json['description'];
    date = json['date'];
    fromTime = json['fromTime'];
    toTime = json['toTime'];
    status = json['status'];
    purposeFor = json['purposeFor'];
    authorizationStatus = json['authorizationStatus'];
    rejectionRemarks = json['rejectionRemarks'];
    createdAt = json['createdAt'];
    updatedAt = json['updatedAt'];
    deletedAt = json['deletedAt'];
    createBy = json['createBy'];
    updateBy = json['updateBy'];
    deleteBy = json['deleteBy'];
    userMasterId = json['userMasterId'];
    companyMasterId = json['companyMasterId'];
    companyMaster =
        json['companyMaster'] != null ? new CompanyMaster.fromJson(json['companyMaster']) : null;
    createdByUser =
        json['createdByUser'] != null ? new CreatedByUser.fromJson(json['createdByUser']) : null;
    employee = json['employee'] != null
        ? new Employee.fromJson(json['employee'])
        : null;
    if (json['lastCheck'] != null) {
      lastCheck = <LastCheck>[];
      json['lastCheck'].forEach((v) {
        lastCheck!.add(new LastCheck.fromJson(v));
      });
    }
    designation = json['designation'];
    department = json['department'];
    branch = json['branch'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['id'] = this.id;
    data['description'] = this.description;
    data['date'] = this.date;
    data['fromTime'] = this.fromTime;
    data['toTime'] = this.toTime;
    data['status'] = this.status;
    data['purposeFor'] = this.purposeFor;
    data['authorizationStatus'] = this.authorizationStatus;
    data['rejectionRemarks'] = this.rejectionRemarks;
    data['createdAt'] = this.createdAt;
    data['updatedAt'] = this.updatedAt;
    data['deletedAt'] = this.deletedAt;
    data['createBy'] = this.createBy;
    data['updateBy'] = this.updateBy;
    data['deleteBy'] = this.deleteBy;
    data['userMasterId'] = this.userMasterId;
    data['companyMasterId'] = this.companyMasterId;
    if (this.companyMaster != null) {
      data['companyMaster'] = this.companyMaster!.toJson();
    }
    if (this.createdByUser != null) {
      data['createdByUser'] = this.createdByUser!.toJson();
    }
    if (this.employee != null) {
      data['employee'] = this.employee!.toJson();
    }
    if (this.lastCheck != null) {
      data['lastCheck'] = this.lastCheck!.map((v) => v.toJson()).toList();
    }
    data['designation'] = this.designation;
    data['department'] = this.department;
    data['branch'] = this.branch;
    return data;
  }
}

class CompanyMaster {
  int? companyMasterID;
  String? companyName;
  String? companyLogo;
  String? companyWebsite;

  CompanyMaster({this.companyMasterID, this.companyName, this.companyLogo, this.companyWebsite});

  CompanyMaster.fromJson(Map<String, dynamic> json) {
    companyMasterID = json['companyMasterID'];
    companyName = json['companyName'];
    companyLogo = json['companyLogo'];
    companyWebsite = json['companyWebsite'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['companyMasterID'] = this.companyMasterID;
    data['companyName'] = this.companyName;
    data['companyLogo'] = this.companyLogo;
    data['companyWebsite'] = this.companyWebsite;
    return data;
  }
}

class CreatedByUser {
  int? userMasterID;
  String? firstName;
  String? middleName;
  String? lastName;
  String? displayName;
  String? companyMasterId;
  String? email;
  String? userNumber;
  String? photo;

  CreatedByUser(
      {this.userMasterID,
      this.firstName,
      this.middleName,
      this.lastName,
      this.displayName,
      this.companyMasterId,
      this.email,
      this.userNumber,
      this.photo});

  CreatedByUser.fromJson(Map<String, dynamic> json) {
    userMasterID = json['userMasterID'];
    firstName = json['firstName'];
    middleName = json['middleName'];
    lastName = json['lastName'];
    displayName = json['displayName'];
    companyMasterId = json['companyMasterId'];
    email = json['email'];
    userNumber = json['userNumber'];
    photo = json['photo'];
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
    return data;
  }
}

class Employee {
  int? userMasterID;
  String? displayName;
  String? companyMasterId;
  String? email;
  String? userNumber;
  String? photo;
  List<EmployeeDesignations>? employeeDesignations;
  List<EmployeeJoiningDetails>? employeeJoiningDetails;
  List<EmployeeWorkingAreas>? employeeWorkingAreas;
  List<EmployeeDepartments>? employeeDepartments;
  List<EmployeeDivisions>? employeeDivisions;
  List<EmployeeBranches>? employeeBranches;

  Employee(
      {this.userMasterID,
      this.displayName,
      this.companyMasterId,
      this.email,
      this.userNumber,
      this.photo,
      this.employeeDesignations,
      this.employeeJoiningDetails,
      this.employeeWorkingAreas,
      this.employeeDepartments,
      this.employeeDivisions,
      this.employeeBranches});

  Employee.fromJson(Map<String, dynamic> json) {
    userMasterID = json['userMasterID'];
    displayName = json['displayName'];
    companyMasterId = json['companyMasterId'];
    email = json['email'];
    userNumber = json['userNumber'];
    photo = json['photo'];
    if (json['employeeDesignations'] != null) {
      employeeDesignations = <EmployeeDesignations>[];
      json['employeeDesignations'].forEach((v) {
        employeeDesignations!.add(new EmployeeDesignations.fromJson(v));
      });
    }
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
    if (json['employeeDepartments'] != null) {
      employeeDepartments = <EmployeeDepartments>[];
      json['employeeDepartments'].forEach((v) {
        employeeDepartments!.add(new EmployeeDepartments.fromJson(v));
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
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['userMasterID'] = this.userMasterID;
    data['displayName'] = this.displayName;
    data['companyMasterId'] = this.companyMasterId;
    data['email'] = this.email;
    data['userNumber'] = this.userNumber;
    data['photo'] = this.photo;
    if (this.employeeDesignations != null) {
      data['employeeDesignations'] =
          this.employeeDesignations!.map((v) => v.toJson()).toList();
    }
    if (this.employeeJoiningDetails != null) {
      data['employeeJoiningDetails'] =
          this.employeeJoiningDetails!.map((v) => v.toJson()).toList();
    }
    if (this.employeeWorkingAreas != null) {
      data['employeeWorkingAreas'] =
          this.employeeWorkingAreas!.map((v) => v.toJson()).toList();
    }
    if (this.employeeDepartments != null) {
      data['employeeDepartments'] =
          this.employeeDepartments!.map((v) => v.toJson()).toList();
    }
    if (this.employeeDivisions != null) {
      data['employeeDivisions'] =
          this.employeeDivisions!.map((v) => v.toJson()).toList();
    }
    if (this.employeeBranches != null) {
      data['employeeBranches'] =
          this.employeeBranches!.map((v) => v.toJson()).toList();
    }
    return data;
  }
}

class EmployeeDesignations {
  int? designationID;
  Designation? designation;

  EmployeeDesignations({this.designationID, this.designation});

  EmployeeDesignations.fromJson(Map<String, dynamic> json) {
    designationID = json['designationID'];
    designation = json['designation'] != null
        ? new Designation.fromJson(json['designation'])
        : null;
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
    workingArea = json['workingArea'] != null
        ? new WorkingArea.fromJson(json['workingArea'])
        : null;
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

class EmployeeDepartments {
  int? departmentID;
  Department? department;

  EmployeeDepartments({this.departmentID, this.department});

  EmployeeDepartments.fromJson(Map<String, dynamic> json) {
    departmentID = json['departmentID'];
    department = json['department'] != null
        ? new Department.fromJson(json['department'])
        : null;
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

class EmployeeDivisions {
  int? divisionId;
  String? startDate;
  Division? division;

  EmployeeDivisions({this.divisionId, this.startDate, this.division});

  EmployeeDivisions.fromJson(Map<String, dynamic> json) {
    divisionId = json['divisionId'];
    startDate = json['startDate'];
    division = json['division'] != null
        ? new Division.fromJson(json['division'])
        : null;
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
    branchMaster = json['branchMaster'] != null
        ? new BranchMaster.fromJson(json['branchMaster'])
        : null;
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

class LastCheck {
  String? id;
  String? attachment;
  String? date;
  String? time;
  String? address;
  String? type;
  String? createdAt;
  String? updatedAt;
  int? createBy;
  int? updateBy;
  String? employeeGatepassId;

  LastCheck(
      {this.id,
      this.attachment,
      this.date,
      this.time,
      this.address,
      this.type,
      this.createdAt,
      this.updatedAt,
      this.createBy,
      this.updateBy,
      this.employeeGatepassId});

  LastCheck.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    attachment = json['attachment'];
    date = json['date'];
    time = json['time'];
    address = json['address'];
    type = json['type'];
    createdAt = json['createdAt'];
    updatedAt = json['updatedAt'];
    createBy = json['createBy'];
    updateBy = json['updateBy'];
    employeeGatepassId = json['employeeGatepassId'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['id'] = this.id;
    data['attachment'] = this.attachment;
    data['date'] = this.date;
    data['time'] = this.time;
    data['address'] = this.address;
    data['type'] = this.type;
    data['createdAt'] = this.createdAt;
    data['updatedAt'] = this.updatedAt;
    data['createBy'] = this.createBy;
    data['updateBy'] = this.updateBy;
    data['employeeGatepassId'] = this.employeeGatepassId;
    return data;
  }
}
