class GatePassAuthorizationModel {
  int? status;
  List<Data>? data;
  int? totalcount;

  GatePassAuthorizationModel({this.status, this.data, this.totalcount});

  GatePassAuthorizationModel.fromJson(Map<String, dynamic> json) {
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
  String? authorizationRequestId;
  String? tableName;
  String? referenceID;
  String? userMasterID;
  int? status;
  int? authstatus;
  dynamic remarks;
  String? createBy;
  dynamic updateBy;
  String? createByIp;
  dynamic updateByIp;
  int? viewstatus;
  String? createdAt;
  String? updatedAt;
  EmployeeGatepass? employeeGatepass;

  Data(
      {this.authorizationRequestId,
        this.tableName,
        this.referenceID,
        this.userMasterID,
        this.status,
        this.authstatus,
        this.remarks,
        this.createBy,
        this.updateBy,
        this.createByIp,
        this.updateByIp,
        this.viewstatus,
        this.createdAt,
        this.updatedAt,
        this.employeeGatepass});

  Data.fromJson(Map<String, dynamic> json) {
    authorizationRequestId = json['AuthorizationRequestId'];
    tableName = json['TableName'];
    referenceID = json['ReferenceID'];
    userMasterID = json['userMasterID'];
    status = json['status'];
    authstatus = json['authstatus'];
    remarks = json['remarks'];
    createBy = json['createBy'];
    updateBy = json['updateBy'];
    createByIp = json['createByIp'];
    updateByIp = json['updateByIp'];
    viewstatus = json['viewstatus'];
    createdAt = json['createdAt'];
    updatedAt = json['updatedAt'];
    employeeGatepass = json['employeeGatepass'] != null
        ? new EmployeeGatepass.fromJson(json['employeeGatepass'])
        : null;
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['AuthorizationRequestId'] = this.authorizationRequestId;
    data['TableName'] = this.tableName;
    data['ReferenceID'] = this.referenceID;
    data['userMasterID'] = this.userMasterID;
    data['status'] = this.status;
    data['authstatus'] = this.authstatus;
    data['remarks'] = this.remarks;
    data['createBy'] = this.createBy;
    data['updateBy'] = this.updateBy;
    data['createByIp'] = this.createByIp;
    data['updateByIp'] = this.updateByIp;
    data['viewstatus'] = this.viewstatus;
    data['createdAt'] = this.createdAt;
    data['updatedAt'] = this.updatedAt;
    if (this.employeeGatepass != null) {
      data['employeeGatepass'] = this.employeeGatepass!.toJson();
    }
    return data;
  }
}

class EmployeeGatepass {
  String? id;
  String? description;
  String? date;
  String? fromTime;
  String? toTime;
  String? status;
  String? purposeFor;
  int? authorizationStatus;
  dynamic createByIp;
  dynamic updateByIp;
  dynamic deleteByIp;
  dynamic rejectionRemarks;
  String? createdAt;
  String? updatedAt;
  dynamic deletedAt;
  int? createBy;
  int? updateBy;
  dynamic deleteBy;
  int? userMasterId;
  int? companyMasterId;
  Employee? employee;

  EmployeeGatepass(
      {this.id,
        this.description,
        this.date,
        this.fromTime,
        this.toTime,
        this.status,
        this.purposeFor,
        this.authorizationStatus,
        this.createByIp,
        this.updateByIp,
        this.deleteByIp,
        this.rejectionRemarks,
        this.createdAt,
        this.updatedAt,
        this.deletedAt,
        this.createBy,
        this.updateBy,
        this.deleteBy,
        this.userMasterId,
        this.companyMasterId,
        this.employee});

  EmployeeGatepass.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    description = json['description'];
    date = json['date'];
    fromTime = json['fromTime'];
    toTime = json['toTime'];
    status = json['status'];
    purposeFor = json['purposeFor'];
    authorizationStatus = json['authorizationStatus'];
    createByIp = json['createByIp'];
    updateByIp = json['updateByIp'];
    deleteByIp = json['deleteByIp'];
    rejectionRemarks = json['rejectionRemarks'];
    createdAt = json['createdAt'];
    updatedAt = json['updatedAt'];
    deletedAt = json['deletedAt'];
    createBy = json['createBy'];
    updateBy = json['updateBy'];
    deleteBy = json['deleteBy'];
    userMasterId = json['userMasterId'];
    companyMasterId = json['companyMasterId'];
    employee = json['employee'] != null
        ? new Employee.fromJson(json['employee'])
        : null;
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
    data['createByIp'] = this.createByIp;
    data['updateByIp'] = this.updateByIp;
    data['deleteByIp'] = this.deleteByIp;
    data['rejectionRemarks'] = this.rejectionRemarks;
    data['createdAt'] = this.createdAt;
    data['updatedAt'] = this.updatedAt;
    data['deletedAt'] = this.deletedAt;
    data['createBy'] = this.createBy;
    data['updateBy'] = this.updateBy;
    data['deleteBy'] = this.deleteBy;
    data['userMasterId'] = this.userMasterId;
    data['companyMasterId'] = this.companyMasterId;
    if (this.employee != null) {
      data['employee'] = this.employee!.toJson();
    }
    return data;
  }
}

class Employee {
  int? userMasterID;
  String? displayName;
  String? userNumber;
    String? photo;
  List<EmployeeDesignations>? employeeDesignations;
  List<EmployeeDepartments>? employeeDepartments;
  List<EmployeeJoiningDetails>? employeeJoiningDetails;
  List<EmployeeDivisions>? employeeDivisions;
  List<EmployeeWorkingAreas>? employeeWorkingAreas;
  List<EmployeeBranches>? employeeBranches;

  Employee(
      {this.userMasterID,
      this.displayName,
      this.userNumber,
      this.photo,

      this.employeeDesignations,
      this.employeeDepartments,
      this.employeeJoiningDetails,
      this.employeeDivisions,
      this.employeeWorkingAreas,
      this.employeeBranches});

  Employee.fromJson(Map<String, dynamic> json) {
    userMasterID = json['userMasterID'];
    displayName = json['displayName'];
    userNumber = json['userNumber'];
    photo = json['photo'];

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
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['userMasterID'] = this.userMasterID;
    data['displayName'] = this.displayName;
    data['userNumber'] = this.userNumber;
    data['photo'] = this.photo;

    if (this.employeeDesignations != null) {
      data['employeeDesignations'] =
          this.employeeDesignations!.map((v) => v.toJson()).toList();
    }
    if (this.employeeDepartments != null) {
      data['employeeDepartments'] =
          this.employeeDepartments!.map((v) => v.toJson()).toList();
    }
    if (this.employeeJoiningDetails != null) {
      data['employeeJoiningDetails'] =
          this.employeeJoiningDetails!.map((v) => v.toJson()).toList();
    }
    if (this.employeeDivisions != null) {
      data['employeeDivisions'] =
          this.employeeDivisions!.map((v) => v.toJson()).toList();
    }
    if (this.employeeWorkingAreas != null) {
      data['employeeWorkingAreas'] =
          this.employeeWorkingAreas!.map((v) => v.toJson()).toList();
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
