class TourAuthorizationModel {
  int? status;
  List<TourAuthData>? data;
  int? totalcount;

  TourAuthorizationModel({this.status, this.data, this.totalcount});

  TourAuthorizationModel.fromJson(Map<String, dynamic> json) {
    status = json['status'];
    if (json['data'] != null) {
      data = <TourAuthData>[];
      json['data'].forEach((v) {
        data!.add(TourAuthData.fromJson(v));
      });
    }
    totalcount = json['totalcount'];
  }
}

class TourAuthData {
  String? tourAuthorizationID;
  String? tourMasterID;
  String? userMasterID;
  int? status;
  int? authStatus;
  String? remarks;
  String? createBy;
  String? updateBy;
  dynamic deleteBy;
  String? createdAt;
  String? updatedAt;
  dynamic deletedAt;
  ToursMaster? toursMaster;

  TourAuthData({
    this.tourAuthorizationID,
    this.tourMasterID,
    this.userMasterID,
    this.status,
    this.authStatus,
    this.remarks,
    this.createBy,
    this.updateBy,
    this.deleteBy,
    this.createdAt,
    this.updatedAt,
    this.deletedAt,
    this.toursMaster,
  });

  TourAuthData.fromJson(Map<String, dynamic> json) {
    tourAuthorizationID = json['tourAuthorizationID']?.toString();
    tourMasterID = json['tourMasterID']?.toString();
    userMasterID = json['userMasterID']?.toString();
    status = json['status'];
    authStatus = json['authStatus'];
    remarks = json['remarks'];
    createBy = json['createBy']?.toString();
    updateBy = json['updateBy']?.toString();
    deleteBy = json['deleteBy'];
    createdAt = json['createdAt'];
    updatedAt = json['updatedAt'];
    deletedAt = json['deletedAt'];
    toursMaster = json['toursMaster'] != null ? ToursMaster.fromJson(json['toursMaster']) : null;
  }
}

class ToursMaster {
  String? toursMasterID;
  String? toursName;
  String? fromDate;
  String? toDate;
  String? totalDays;
  List<String>? coPersonId;
  String? description;
  String? userMasterID;
  String? authorizationStatus;
  int? status;
  String? createBy;
  String? updateBy;
  String? authorizedBy;
  String? authorizedAt;
  bool? isAuthorizedBy;
  String? authorizerRemark;
  dynamic rejectionremarks;
  String? authorizationCriteriaID;
  String? createdAt;
  String? updatedAt;
  Assign? assign;
  List<TourAuth>? tourAuth;
  AuthorizationCriteriaMaster? authorizationCriteriaMaster;
  AuthorizedPerson? createByUser;
  AuthorizedPerson? updateByUser;

  ToursMaster({
    this.toursMasterID,
    this.toursName,
    this.fromDate,
    this.toDate,
    this.totalDays,
    this.coPersonId,
    this.description,
    this.userMasterID,
    this.authorizationStatus,
    this.status,
    this.createBy,
    this.updateBy,
    this.authorizedBy,
    this.authorizedAt,
    this.isAuthorizedBy,
    this.authorizerRemark,
    this.rejectionremarks,
    this.authorizationCriteriaID,
    this.createdAt,
    this.updatedAt,
    this.assign,
    this.tourAuth,
    this.authorizationCriteriaMaster,
    this.createByUser,
    this.updateByUser,
  });

  ToursMaster.fromJson(Map<String, dynamic> json) {
    toursMasterID = json['ToursMasterID']?.toString();
    toursName = json['ToursName'];
    fromDate = json['FromDate'];
    toDate = json['ToDate'];
    totalDays = json['TotalDays']?.toString();
    if (json['CoPersonId'] != null) {
      coPersonId = [];
      json['CoPersonId'].forEach((v) {
        coPersonId!.add(v);
      });
    }
    description = json['Description'];
    userMasterID = json['UserMasterID']?.toString();
    authorizationStatus = json['authorizationStatus'];
    status = json['status'];
    createBy = json['createBy']?.toString();
    updateBy = json['updateBy']?.toString();
    authorizedBy = json['authorizedBy']?.toString();
    authorizedAt = json['authorizedAt'];
    isAuthorizedBy = json['isAuthorizedBy'];
    authorizerRemark = json['authorizerRemark'];
    rejectionremarks = json['rejectionremarks'];
    authorizationCriteriaID = json['AuthorizationCriteriaID']?.toString();
    createdAt = json['createdAt'];
    updatedAt = json['updatedAt'];
    assign = json['assign'] != null ? Assign.fromJson(json['assign']) : null;
    if (json['tourAuth'] != null) {
      tourAuth = <TourAuth>[];
      json['tourAuth'].forEach((v) {
        tourAuth!.add(TourAuth.fromJson(v));
      });
    }
    authorizationCriteriaMaster = json['AuthorizationCriteriaMaster'] != null
        ? AuthorizationCriteriaMaster.fromJson(json['AuthorizationCriteriaMaster'])
        : null;
    createByUser = json['createByUser'] != null ? AuthorizedPerson.fromJson(json['createByUser']) : null;
    updateByUser = json['updateByUser'] != null ? AuthorizedPerson.fromJson(json['updateByUser']) : null;
  }
}

class Assign {
  int? userMasterID;
  String? displayName;
  String? userNumber;
  String? photo;
  List<EmployeeBranches>? employeeBranches;
  List<EmployeeJoiningDetails>? employeeJoiningDetails;
  List<EmployeeDivisions>? employeeDivisions;
  List<EmployeeWorkingAreas>? employeeWorkingAreas;
  List<EmployeeDesignations>? employeeDesignations;
  List<EmployeeDepartments>? employeeDepartments;

  Assign({
    this.userMasterID,
    this.displayName,
    this.userNumber,
    this.photo,
    this.employeeBranches,
    this.employeeJoiningDetails,
    this.employeeDivisions,
    this.employeeWorkingAreas,
    this.employeeDesignations,
    this.employeeDepartments,
  });

  Assign.fromJson(Map<String, dynamic> json) {
    userMasterID = json['userMasterID'];
    displayName = json['displayName'];
    userNumber = json['userNumber'];
    photo = json['photo'];
    if (json['employeeBranches'] != null) {
      employeeBranches = <EmployeeBranches>[];
      json['employeeBranches'].forEach((v) {
        employeeBranches!.add(EmployeeBranches.fromJson(v));
      });
    }
    if (json['employeeJoiningDetails'] != null) {
      employeeJoiningDetails = <EmployeeJoiningDetails>[];
      json['employeeJoiningDetails'].forEach((v) {
        employeeJoiningDetails!.add(EmployeeJoiningDetails.fromJson(v));
      });
    }
    if (json['employeeDivisions'] != null) {
      employeeDivisions = <EmployeeDivisions>[];
      json['employeeDivisions'].forEach((v) {
        employeeDivisions!.add(EmployeeDivisions.fromJson(v));
      });
    }
    if (json['employeeWorkingAreas'] != null) {
      employeeWorkingAreas = <EmployeeWorkingAreas>[];
      json['employeeWorkingAreas'].forEach((v) {
        employeeWorkingAreas!.add(EmployeeWorkingAreas.fromJson(v));
      });
    }
    if (json['employeeDesignations'] != null) {
      employeeDesignations = <EmployeeDesignations>[];
      json['employeeDesignations'].forEach((v) {
        employeeDesignations!.add(EmployeeDesignations.fromJson(v));
      });
    }
    if (json['employeeDepartments'] != null) {
      employeeDepartments = <EmployeeDepartments>[];
      json['employeeDepartments'].forEach((v) {
        employeeDepartments!.add(EmployeeDepartments.fromJson(v));
      });
    }
  }
}

class EmployeeBranches {
  int? branchID;
  BranchMaster? branchMaster;

  EmployeeBranches({this.branchID, this.branchMaster});

  EmployeeBranches.fromJson(Map<String, dynamic> json) {
    branchID = json['branchID'];
    branchMaster = json['branchMaster'] != null ? BranchMaster.fromJson(json['branchMaster']) : null;
  }
}

class BranchMaster {
  String? branchName;

  BranchMaster({this.branchName});

  BranchMaster.fromJson(Map<String, dynamic> json) {
    branchName = json['branchName'];
  }
}

class EmployeeJoiningDetails {
  String? employeeCode;

  EmployeeJoiningDetails({this.employeeCode});

  EmployeeJoiningDetails.fromJson(Map<String, dynamic> json) {
    employeeCode = json['employeeCode'];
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
    division = json['division'] != null ? Division.fromJson(json['division']) : null;
  }
}

class Division {
  String? divisionName;

  Division({this.divisionName});

  Division.fromJson(Map<String, dynamic> json) {
    divisionName = json['divisionName'];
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
    workingArea = json['workingArea'] != null ? WorkingArea.fromJson(json['workingArea']) : null;
  }
}

class WorkingArea {
  String? workingAreaName;

  WorkingArea({this.workingAreaName});

  WorkingArea.fromJson(Map<String, dynamic> json) {
    workingAreaName = json['workingAreaName'] ?? json['workingArea'];
  }
}

class EmployeeDesignations {
  int? designationID;
  Designation? designation;

  EmployeeDesignations({this.designationID, this.designation});

  EmployeeDesignations.fromJson(Map<String, dynamic> json) {
    designationID = json['designationID'];
    designation = json['designation'] != null ? Designation.fromJson(json['designation']) : null;
  }
}

class Designation {
  String? designationName;

  Designation({this.designationName});

  Designation.fromJson(Map<String, dynamic> json) {
    designationName = json['designationName'];
  }
}

class EmployeeDepartments {
  int? departmentID;
  Department? department;

  EmployeeDepartments({this.departmentID, this.department});

  EmployeeDepartments.fromJson(Map<String, dynamic> json) {
    departmentID = json['departmentID'];
    department = json['department'] != null ? Department.fromJson(json['department']) : null;
  }
}

class Department {
  String? departmentName;

  Department({this.departmentName});

  Department.fromJson(Map<String, dynamic> json) {
    departmentName = json['departmentName'];
  }
}

class TourAuth {
  String? userMasterID;
  int? authStatus;
  String? tourAuthorizationID;
  AuthorizedPerson? authorizedPerson;

  TourAuth({this.userMasterID, this.authStatus, this.tourAuthorizationID, this.authorizedPerson});

  TourAuth.fromJson(Map<String, dynamic> json) {
    userMasterID = json['userMasterID']?.toString();
    authStatus = json['authStatus'];
    tourAuthorizationID = json['tourAuthorizationID']?.toString();
    authorizedPerson = json['authorizedPerson'] != null ? AuthorizedPerson.fromJson(json['authorizedPerson']) : null;
  }
}

class AuthorizedPerson {
  String? displayName;

  AuthorizedPerson({this.displayName});

  AuthorizedPerson.fromJson(Map<String, dynamic> json) {
    displayName = json['displayName'];
  }
}

class AuthorizationCriteriaMaster {
  String? authorizationCriteria;

  AuthorizationCriteriaMaster({this.authorizationCriteria});

  AuthorizationCriteriaMaster.fromJson(Map<String, dynamic> json) {
    authorizationCriteria = json['AuthorizationCriteria'];
  }
}
