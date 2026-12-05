class VisitAuthorizationModel {
  int? status;
  List<VisitAuthData>? data;
  int? totalcount;

  VisitAuthorizationModel({this.status, this.data, this.totalcount});

  VisitAuthorizationModel.fromJson(Map<String, dynamic> json) {
    status = json['status'];
    if (json['data'] != null) {
      data = <VisitAuthData>[];
      json['data'].forEach((v) {
        data!.add(VisitAuthData.fromJson(v));
      });
    }
    totalcount = json['totalcount'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['status'] = status;
    if (this.data != null) {
      data['data'] = this.data!.map((v) => v.toJson()).toList();
    }
    data['totalcount'] = totalcount;
    return data;
  }
}

class VisitAuthData {
  String? visitAuthorizationID;
  String? visitID;
  String? userMasterID;
  int? authStatus;
  String? remarks;
  String? createBy;
  String? updateBy;
  String? deleteBy;
  String? createByIp;
  String? updateByIp;
  String? deleteByIp;
  String? createdAt;
  String? updatedAt;
  String? deletedAt;
  Visit? visit;

  VisitAuthData({
    this.visitAuthorizationID,
    this.visitID,
    this.userMasterID,
    this.authStatus,
    this.remarks,
    this.createBy,
    this.updateBy,
    this.deleteBy,
    this.createByIp,
    this.updateByIp,
    this.deleteByIp,
    this.createdAt,
    this.updatedAt,
    this.deletedAt,
    this.visit,
  });

  VisitAuthData.fromJson(Map<String, dynamic> json) {
    visitAuthorizationID = json['visitAuthorizationID']?.toString();
    visitID = json['visitID']?.toString();
    userMasterID = json['userMasterID']?.toString();
    authStatus = json['authStatus'];
    remarks = json['remarks']?.toString();
    createBy = json['createBy']?.toString();
    updateBy = json['updateBy']?.toString();
    deleteBy = json['deleteBy']?.toString();
    createByIp = json['createByIp']?.toString();
    updateByIp = json['updateByIp']?.toString();
    deleteByIp = json['deleteByIp']?.toString();
    createdAt = json['createdAt']?.toString();
    updatedAt = json['updatedAt']?.toString();
    deletedAt = json['deletedAt']?.toString();
    visit = json['Visit'] != null ? Visit.fromJson(json['Visit']) : null;
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['visitAuthorizationID'] = visitAuthorizationID;
    data['visitID'] = visitID;
    data['userMasterID'] = userMasterID;
    data['authStatus'] = authStatus;
    data['remarks'] = remarks;
    data['createBy'] = createBy;
    data['updateBy'] = updateBy;
    data['deleteBy'] = deleteBy;
    data['createByIp'] = createByIp;
    data['updateByIp'] = updateByIp;
    data['deleteByIp'] = deleteByIp;
    data['createdAt'] = createdAt;
    data['updatedAt'] = updatedAt;
    data['deletedAt'] = deletedAt;
    if (visit != null) {
      data['Visit'] = visit!.toJson();
    }
    return data;
  }
}

class Visit {
  dynamic visitID;
  dynamic customerID;
  dynamic assignID;
  List<dynamic>? coPersonID;
  dynamic visitPurposeID;
  dynamic productID;
  String? visitDate;
  String? visitTime;
  String? checkInDateTime;
  String? checkInLatitude;
  String? checkInLongitude;
  String? checkInLocation;
  String? checkOutDateTime;
  String? checkOutLatitude;
  String? checkOutLongitude;
  String? checkOutLocation;
  String? visitStatus;
  String? status;
  String? createBy;
  String? updateBy;
  String? createByIp;
  String? updateByIp;
  dynamic visitMinutes;
  String? checkInAttachment;
  String? checkOutAttachment;
  bool? isAutoCheckIn;
  bool? isAutoCheckOut;
  String? authorizationStatus;
  String? authorizedBy;
  String? authorizedAt;
  bool? isAuthorizedBy;
  String? authorizerRemark;
  String? rejectionremarks;
  String? authorizationCriteriaID;
  String? createdAt;
  String? updatedAt;
  dynamic companyMasterID;
  Assign? assign;
  List<VisitAuth>? visitAuth;
  AuthorizationCriteriaMaster? authorizationCriteriaMaster;
  AuthPerson? createdByUserDetails;
  AuthPerson? updatedByUserDetails;

  Visit({
    this.visitID,
    this.customerID,
    this.assignID,
    this.coPersonID,
    this.visitPurposeID,
    this.productID,
    this.visitDate,
    this.visitTime,
    this.checkInDateTime,
    this.checkInLatitude,
    this.checkInLongitude,
    this.checkInLocation,
    this.checkOutDateTime,
    this.checkOutLatitude,
    this.checkOutLongitude,
    this.checkOutLocation,
    this.visitStatus,
    this.status,
    this.createBy,
    this.updateBy,
    this.createByIp,
    this.updateByIp,
    this.visitMinutes,
    this.checkInAttachment,
    this.checkOutAttachment,
    this.isAutoCheckIn,
    this.isAutoCheckOut,
    this.authorizationStatus,
    this.authorizedBy,
    this.authorizedAt,
    this.isAuthorizedBy,
    this.authorizerRemark,
    this.rejectionremarks,
    this.authorizationCriteriaID,
    this.createdAt,
    this.updatedAt,
    this.companyMasterID,
    this.assign,
    this.visitAuth,
    this.authorizationCriteriaMaster,
    this.createdByUserDetails,
    this.updatedByUserDetails,
  });

  Visit.fromJson(Map<String, dynamic> json) {
    visitID = json['visitID'];
    customerID = json['customerID'];
    assignID = json['assignID'];
    if (json['coPersonID'] != null) {
      coPersonID = [];
      json['coPersonID'].forEach((v) {
        coPersonID!.add(v);
      });
    }
    visitPurposeID = json['visitPurposeID'];
    productID = json['productID'];
    visitDate = json['visitDate']?.toString();
    visitTime = json['visitTime']?.toString();
    checkInDateTime = json['checkInDateTime']?.toString();
    checkInLatitude = json['checkInLatitude']?.toString();
    checkInLongitude = json['checkInLongitude']?.toString();
    checkInLocation = json['checkInLocation']?.toString();
    checkOutDateTime = json['checkOutDateTime']?.toString();
    checkOutLatitude = json['checkOutLatitude']?.toString();
    checkOutLongitude = json['checkOutLongitude']?.toString();
    checkOutLocation = json['checkOutLocation']?.toString();
    visitStatus = json['visitStatus']?.toString();
    status = json['status']?.toString();
    createBy = json['createBy']?.toString();
    updateBy = json['updateBy']?.toString();
    createByIp = json['createByIp']?.toString();
    updateByIp = json['updateByIp']?.toString();
    visitMinutes = json['visitMinutes'];
    checkInAttachment = json['checkInAttachment']?.toString();
    checkOutAttachment = json['checkOutAttachment']?.toString();
    isAutoCheckIn = json['isAutoCheckIn'];
    isAutoCheckOut = json['isAutoCheckOut'];
    authorizationStatus = json['authorizationStatus']?.toString();
    authorizedBy = json['authorizedBy']?.toString();
    authorizedAt = json['authorizedAt']?.toString();
    isAuthorizedBy = json['isAuthorizedBy'];
    authorizerRemark = json['authorizerRemark']?.toString();
    rejectionremarks = json['rejectionremarks']?.toString();
    authorizationCriteriaID = json['AuthorizationCriteriaID']?.toString();
    createdAt = json['createdAt']?.toString();
    updatedAt = json['updatedAt']?.toString();
    companyMasterID = json['companyMasterID'];
    assign = json['assign'] != null ? Assign.fromJson(json['assign']) : null;
    if (json['visitAuth'] != null) {
      visitAuth = <VisitAuth>[];
      json['visitAuth'].forEach((v) {
        visitAuth!.add(VisitAuth.fromJson(v));
      });
    }
    authorizationCriteriaMaster = json['AuthorizationCriteriaMaster'] != null
        ? AuthorizationCriteriaMaster.fromJson(json['AuthorizationCriteriaMaster'])
        : null;
    createdByUserDetails = json['createdByUserDetails'] != null
        ? AuthPerson.fromJson(json['createdByUserDetails'])
        : null;
    updatedByUserDetails = json['updatedByUserDetails'] != null
        ? AuthPerson.fromJson(json['updatedByUserDetails'])
        : null;
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['visitID'] = visitID;
    data['customerID'] = customerID;
    data['assignID'] = assignID;
    data['coPersonID'] = coPersonID;
    data['visitPurposeID'] = visitPurposeID;
    data['productID'] = productID;
    data['visitDate'] = visitDate;
    data['visitTime'] = visitTime;
    data['checkInDateTime'] = checkInDateTime;
    data['checkInLatitude'] = checkInLatitude;
    data['checkInLongitude'] = checkInLongitude;
    data['checkInLocation'] = checkInLocation;
    data['checkOutDateTime'] = checkOutDateTime;
    data['checkOutLatitude'] = checkOutLatitude;
    data['checkOutLongitude'] = checkOutLongitude;
    data['checkOutLocation'] = checkOutLocation;
    data['visitStatus'] = visitStatus;
    data['status'] = status;
    data['createBy'] = createBy;
    data['updateBy'] = updateBy;
    data['createByIp'] = createByIp;
    data['updateByIp'] = updateByIp;
    data['visitMinutes'] = visitMinutes;
    data['checkInAttachment'] = checkInAttachment;
    data['checkOutAttachment'] = checkOutAttachment;
    data['isAutoCheckIn'] = isAutoCheckIn;
    data['isAutoCheckOut'] = isAutoCheckOut;
    data['authorizationStatus'] = authorizationStatus;
    data['authorizedBy'] = authorizedBy;
    data['authorizedAt'] = authorizedAt;
    data['isAuthorizedBy'] = isAuthorizedBy;
    data['authorizerRemark'] = authorizerRemark;
    data['rejectionremarks'] = rejectionremarks;
    data['AuthorizationCriteriaID'] = authorizationCriteriaID;
    data['createdAt'] = createdAt;
    data['updatedAt'] = updatedAt;
    data['companyMasterID'] = companyMasterID;
    if (assign != null) {
      data['assign'] = assign!.toJson();
    }
    if (visitAuth != null) {
      data['visitAuth'] = visitAuth!.map((v) => v.toJson()).toList();
    }
    if (authorizationCriteriaMaster != null) {
      data['AuthorizationCriteriaMaster'] = authorizationCriteriaMaster!.toJson();
    }
    if (createdByUserDetails != null) {
      data['createdByUserDetails'] = createdByUserDetails!.toJson();
    }
    if (updatedByUserDetails != null) {
      data['updatedByUserDetails'] = updatedByUserDetails!.toJson();
    }
    return data;
  }
}

class Assign {
  dynamic userMasterID;
  String? displayName;
  String? userNumber;
  String? photo;
  List<EmpDesig>? empDesig;
  List<EmpDept>? empDept;
  List<EmpBranch>? empBranch;
  List<EmpJoin>? empJoin;
  List<EmpDiv>? empDiv;
  List<EmpArea>? empArea;

  Assign({
    this.userMasterID,
    this.displayName,
    this.userNumber,
    this.photo,
    this.empDesig,
    this.empDept,
    this.empBranch,
    this.empJoin,
    this.empDiv,
    this.empArea,
  });

  Assign.fromJson(Map<String, dynamic> json) {
    userMasterID = json['userMasterID'];
    displayName = json['displayName']?.toString();
    userNumber = json['userNumber']?.toString();
    photo = json['photo']?.toString();
    if (json['emp_desig'] != null) {
      empDesig = <EmpDesig>[];
      json['emp_desig'].forEach((v) {
        empDesig!.add(EmpDesig.fromJson(v));
      });
    }
    if (json['emp_dept'] != null) {
      empDept = <EmpDept>[];
      json['emp_dept'].forEach((v) {
        empDept!.add(EmpDept.fromJson(v));
      });
    }
    if (json['emp_branch'] != null) {
      empBranch = <EmpBranch>[];
      json['emp_branch'].forEach((v) {
        empBranch!.add(EmpBranch.fromJson(v));
      });
    }
    if (json['emp_join'] != null) {
      empJoin = <EmpJoin>[];
      json['emp_join'].forEach((v) {
        empJoin!.add(EmpJoin.fromJson(v));
      });
    }
    if (json['emp_div'] != null) {
      empDiv = <EmpDiv>[];
      json['emp_div'].forEach((v) {
        empDiv!.add(EmpDiv.fromJson(v));
      });
    }
    if (json['emp_area'] != null) {
      empArea = <EmpArea>[];
      json['emp_area'].forEach((v) {
        empArea!.add(EmpArea.fromJson(v));
      });
    }
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['userMasterID'] = userMasterID;
    data['displayName'] = displayName;
    data['userNumber'] = userNumber;
    data['photo'] = photo;
    if (empDesig != null) {
      data['emp_desig'] = empDesig!.map((v) => v.toJson()).toList();
    }
    if (empDept != null) {
      data['emp_dept'] = empDept!.map((v) => v.toJson()).toList();
    }
    if (empBranch != null) {
      data['emp_branch'] = empBranch!.map((v) => v.toJson()).toList();
    }
    if (empJoin != null) {
      data['emp_join'] = empJoin!.map((v) => v.toJson()).toList();
    }
    if (empDiv != null) {
      data['emp_div'] = empDiv!.map((v) => v.toJson()).toList();
    }
    if (empArea != null) {
      data['emp_area'] = empArea!.map((v) => v.toJson()).toList();
    }
    return data;
  }
}

class EmpDesig {
  dynamic designationID;
  Designation? designation;

  EmpDesig({this.designationID, this.designation});

  EmpDesig.fromJson(Map<String, dynamic> json) {
    designationID = json['designationID'];
    designation = json['designation'] != null ? Designation.fromJson(json['designation']) : null;
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['designationID'] = designationID;
    if (designation != null) {
      data['designation'] = designation!.toJson();
    }
    return data;
  }
}

class Designation {
  String? designationName;

  Designation({this.designationName});

  Designation.fromJson(Map<String, dynamic> json) {
    designationName = json['designationName']?.toString();
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['designationName'] = designationName;
    return data;
  }
}

class EmpDept {
  dynamic departmentID;
  Department? department;

  EmpDept({this.departmentID, this.department});

  EmpDept.fromJson(Map<String, dynamic> json) {
    departmentID = json['departmentID'];
    department = json['department'] != null ? Department.fromJson(json['department']) : null;
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['departmentID'] = departmentID;
    if (department != null) {
      data['department'] = department!.toJson();
    }
    return data;
  }
}

class Department {
  String? departmentName;

  Department({this.departmentName});

  Department.fromJson(Map<String, dynamic> json) {
    departmentName = json['departmentName']?.toString();
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['departmentName'] = departmentName;
    return data;
  }
}

class EmpBranch {
  dynamic branchID;
  BranchMaster? branchMaster;

  EmpBranch({this.branchID, this.branchMaster});

  EmpBranch.fromJson(Map<String, dynamic> json) {
    branchID = json['branchID'];
    branchMaster = json['branchMaster'] != null ? BranchMaster.fromJson(json['branchMaster']) : null;
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['branchID'] = branchID;
    if (branchMaster != null) {
      data['branchMaster'] = branchMaster!.toJson();
    }
    return data;
  }
}

class BranchMaster {
  String? branchName;

  BranchMaster({this.branchName});

  BranchMaster.fromJson(Map<String, dynamic> json) {
    branchName = json['branchName']?.toString();
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['branchName'] = branchName;
    return data;
  }
}

class EmpJoin {
  String? employeeCode;

  EmpJoin({this.employeeCode});

  EmpJoin.fromJson(Map<String, dynamic> json) {
    employeeCode = json['employeeCode']?.toString();
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['employeeCode'] = employeeCode;
    return data;
  }
}

class EmpDiv {
  dynamic divisionId;
  String? startDate;
  Division? division;

  EmpDiv({this.divisionId, this.startDate, this.division});

  EmpDiv.fromJson(Map<String, dynamic> json) {
    divisionId = json['divisionId'];
    startDate = json['startDate']?.toString();
    division = json['division'] != null ? Division.fromJson(json['division']) : null;
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['divisionId'] = divisionId;
    data['startDate'] = startDate;
    if (division != null) {
      data['division'] = division!.toJson();
    }
    return data;
  }
}

class Division {
  String? divisionName;

  Division({this.divisionName});

  Division.fromJson(Map<String, dynamic> json) {
    divisionName = json['divisionName']?.toString();
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['divisionName'] = divisionName;
    return data;
  }
}

class EmpArea {
  dynamic workingAreaId;
  String? startDate;
  WorkingArea? workingArea;

  EmpArea({this.workingAreaId, this.startDate, this.workingArea});

  EmpArea.fromJson(Map<String, dynamic> json) {
    workingAreaId = json['workingAreaId'];
    startDate = json['startDate']?.toString();
    workingArea = json['workingArea'] != null ? WorkingArea.fromJson(json['workingArea']) : null;
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['workingAreaId'] = workingAreaId;
    data['startDate'] = startDate;
    if (workingArea != null) {
      data['workingArea'] = workingArea!.toJson();
    }
    return data;
  }
}

class WorkingArea {
  String? workingAreaName;

  WorkingArea({this.workingAreaName});

  WorkingArea.fromJson(Map<String, dynamic> json) {
    workingAreaName = json['workingAreaName']?.toString();
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['workingAreaName'] = workingAreaName;
    return data;
  }
}

class VisitAuth {
  String? userMasterID;
  int? authStatus;
  String? visitAuthorizationID;
  AuthPerson? authPerson;

  VisitAuth({
    this.userMasterID,
    this.authStatus,
    this.visitAuthorizationID,
    this.authPerson,
  });

  VisitAuth.fromJson(Map<String, dynamic> json) {
    userMasterID = json['userMasterID']?.toString();
    authStatus = json['authStatus'];
    visitAuthorizationID = json['visitAuthorizationID']?.toString();
    authPerson = json['authPerson'] != null ? AuthPerson.fromJson(json['authPerson']) : null;
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['userMasterID'] = userMasterID;
    data['authStatus'] = authStatus;
    data['visitAuthorizationID'] = visitAuthorizationID;
    if (authPerson != null) {
      data['authPerson'] = authPerson!.toJson();
    }
    return data;
  }
}

class AuthPerson {
  String? displayName;

  AuthPerson({this.displayName});

  AuthPerson.fromJson(Map<String, dynamic> json) {
    displayName = json['displayName']?.toString();
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['displayName'] = displayName;
    return data;
  }
}

class AuthorizationCriteriaMaster {
  String? authorizationCriteria;

  AuthorizationCriteriaMaster({this.authorizationCriteria});

  AuthorizationCriteriaMaster.fromJson(Map<String, dynamic> json) {
    authorizationCriteria = json['AuthorizationCriteria']?.toString();
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['AuthorizationCriteria'] = authorizationCriteria;
    return data;
  }
}
