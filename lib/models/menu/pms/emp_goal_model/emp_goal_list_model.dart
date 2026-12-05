class EmployeeGoalListModel {
  String? message;
  List<Data>? data;
  int? totalcount;
  int? page;
  int? pageSize;

  EmployeeGoalListModel({this.message, this.data, this.totalcount, this.page, this.pageSize});

  EmployeeGoalListModel.fromJson(Map<String, dynamic> json) {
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
  String? remarks;
  String? targetGiven;
  String? targetAchieved;
  String? evaluationPeriod;
  String? reviewPeriod;
  String? status;
  String? startDate;
  String? endDate;
  String? reviewerRole;
  String? reviewType;
  String? createdAt;
  int? userMasterId;
  String? goalMasterId;
  int? createBy;
  int? updateBy;
  List<EmployeeGoalReviewers>? employeeGoalReviewers;
  GoalMaster? goalMaster;
  GoalAssignedTo? goalAssignedTo;

  Data(
      {this.id,
      this.remarks,
      this.targetGiven,
      this.targetAchieved,
      this.evaluationPeriod,
      this.reviewPeriod,
      this.status,
      this.startDate,
      this.endDate,
      this.reviewerRole,
      this.reviewType,
      this.createdAt,
      this.userMasterId,
      this.goalMasterId,
      this.createBy,
      this.updateBy,
      this.employeeGoalReviewers,
      this.goalMaster,
      this.goalAssignedTo});

  Data.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    remarks = json['remarks'];
    targetGiven = json['targetGiven'];
    targetAchieved = json['targetAchieved'];
    evaluationPeriod = json['evaluationPeriod'];
    reviewPeriod = json['reviewPeriod'];
    status = json['status'];
    startDate = json['startDate'];
    endDate = json['endDate'];
    reviewerRole = json['reviewerRole'];
    reviewType = json['reviewType'];
    createdAt = json['createdAt'];

    userMasterId = json['userMasterId'];
    goalMasterId = json['goalMasterId'];
    createBy = json['createBy'];
    updateBy = json['updateBy'];
    if (json['employeeGoalReviewers'] != null) {
      employeeGoalReviewers = <EmployeeGoalReviewers>[];
      json['employeeGoalReviewers'].forEach((v) {
        employeeGoalReviewers!.add(new EmployeeGoalReviewers.fromJson(v));
      });
    }
    goalMaster = json['goalMaster'] != null ? new GoalMaster.fromJson(json['goalMaster']) : null;
    goalAssignedTo = json['goalAssignedTo'] != null ? new GoalAssignedTo.fromJson(json['goalAssignedTo']) : null;
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['id'] = this.id;
    data['remarks'] = this.remarks;
    data['targetGiven'] = this.targetGiven;
    data['targetAchieved'] = this.targetAchieved;
    data['evaluationPeriod'] = this.evaluationPeriod;
    data['reviewPeriod'] = this.reviewPeriod;
    data['status'] = this.status;
    data['startDate'] = this.startDate;
    data['endDate'] = this.endDate;
    data['reviewerRole'] = this.reviewerRole;
    data['reviewType'] = this.reviewType;
    data['createdAt'] = this.createdAt;

    data['userMasterId'] = this.userMasterId;
    data['goalMasterId'] = this.goalMasterId;
    data['createBy'] = this.createBy;
    data['updateBy'] = this.updateBy;
    if (this.employeeGoalReviewers != null) {
      data['employeeGoalReviewers'] = this.employeeGoalReviewers!.map((v) => v.toJson()).toList();
    }
    if (this.goalMaster != null) {
      data['goalMaster'] = this.goalMaster!.toJson();
    }
    if (this.goalAssignedTo != null) {
      data['goalAssignedTo'] = this.goalAssignedTo!.toJson();
    }
    return data;
  }
}

class EmployeeGoalReviewers {
  String? id;
  Reviewer? reviewer;

  EmployeeGoalReviewers({this.id, this.reviewer});

  EmployeeGoalReviewers.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    reviewer = json['reviewer'] != null ? new Reviewer.fromJson(json['reviewer']) : null;
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['id'] = this.id;
    if (this.reviewer != null) {
      data['reviewer'] = this.reviewer!.toJson();
    }
    return data;
  }
}

class Reviewer {
  String? displayName;

  Reviewer({this.displayName});

  Reviewer.fromJson(Map<String, dynamic> json) {
    displayName = json['displayName'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['displayName'] = this.displayName;
    return data;
  }
}

class GoalMaster {
  String? id;
  String? title;
  String? type;
  String? description;
  String? evaluationPeriod;
  int? companyMasterId;
  String? goalSettingId;
  int? createBy;
  int? updateBy;
  CompanyMaster? companyMaster;
  List<KraMasters>? kraMasters;

  GoalMaster(
      {this.id,
      this.title,
      this.type,
      this.description,
      this.evaluationPeriod,
      this.companyMasterId,
      this.goalSettingId,
      this.createBy,
      this.updateBy,
      this.companyMaster,
      this.kraMasters});

  GoalMaster.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    title = json['title'];
    type = json['type'];
    description = json['description'];
    evaluationPeriod = json['evaluationPeriod'];
    companyMasterId = json['companyMasterId'];
    goalSettingId = json['goalSettingId'];
    createBy = json['createBy'];
    updateBy = json['updateBy'];
    companyMaster = json['companyMaster'] != null ? new CompanyMaster.fromJson(json['companyMaster']) : null;
    if (json['kraMasters'] != null) {
      kraMasters = <KraMasters>[];
      json['kraMasters'].forEach((v) {
        kraMasters!.add(new KraMasters.fromJson(v));
      });
    }
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['id'] = this.id;
    data['title'] = this.title;
    data['type'] = this.type;
    data['description'] = this.description;
    data['evaluationPeriod'] = this.evaluationPeriod;
    data['companyMasterId'] = this.companyMasterId;
    data['goalSettingId'] = this.goalSettingId;
    data['createBy'] = this.createBy;
    data['updateBy'] = this.updateBy;
    if (this.companyMaster != null) {
      data['companyMaster'] = this.companyMaster!.toJson();
    }
    if (this.kraMasters != null) {
      data['kraMasters'] = this.kraMasters!.map((v) => v.toJson()).toList();
    }
    return data;
  }
}

class CompanyMaster {
  int? companyMasterID;
  String? companyName;

  CompanyMaster({
    this.companyMasterID,
    this.companyName,
  });

  CompanyMaster.fromJson(Map<String, dynamic> json) {
    companyMasterID = json['companyMasterID'];
    companyName = json['companyName'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['companyMasterID'] = this.companyMasterID;
    data['companyName'] = this.companyName;
    return data;
  }
}

class KraMasters {
  String? id;
  String? title;
  String? description;
  String? weightage;
  String? goalMasterId;
  List<KpiMasters>? kpiMasters;

  KraMasters({this.id, this.title, this.description, this.weightage, this.goalMasterId, this.kpiMasters});

  KraMasters.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    title = json['title'];
    description = json['description'];
    weightage = json['weightage'];
    goalMasterId = json['goalMasterId'];
    if (json['kpiMasters'] != null) {
      kpiMasters = <KpiMasters>[];
      json['kpiMasters'].forEach((v) {
        kpiMasters!.add(new KpiMasters.fromJson(v));
      });
    }
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['id'] = this.id;
    data['title'] = this.title;
    data['description'] = this.description;
    data['weightage'] = this.weightage;
    data['goalMasterId'] = this.goalMasterId;
    if (this.kpiMasters != null) {
      data['kpiMasters'] = this.kpiMasters!.map((v) => v.toJson()).toList();
    }
    return data;
  }
}

class KpiMasters {
  String? id;
  String? title;
  String? description;
  String? weightage;
  String? targetGiven;
  String? overAchieve;
  String? kraMasterId;

  KpiMasters({
    this.id,
    this.title,
    this.description,
    this.weightage,
    this.targetGiven,
    this.overAchieve,
    this.kraMasterId,
  });

  KpiMasters.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    title = json['title'];
    description = json['description'];
    weightage = json['weightage'];
    targetGiven = json['targetGiven'];
    overAchieve = json['overAchieve'];
    kraMasterId = json['kraMasterId'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['id'] = this.id;
    data['title'] = this.title;
    data['description'] = this.description;
    data['weightage'] = this.weightage;
    data['targetGiven'] = this.targetGiven;
    data['overAchieve'] = this.overAchieve;
    data['kraMasterId'] = this.kraMasterId;
    return data;
  }
}

class GoalAssignedTo {
  int? userMasterID;
  String? firstName;
  String? middleName;
  String? lastName;
  String? displayName;
  String? companyMasterId;
  String? email;
  String? userNumber;
  String? photo;
  CompanyMaster? companyMaster;
  List<EmployeeDesignations>? employeeDesignations;
  List<EmployeeJoiningDetails>? employeeJoiningDetails;
  List<EmployeeBranches>? employeeBranches;
  List<EmployeeDepartments>? employeeDepartments;

  GoalAssignedTo(
      {this.userMasterID,
      this.firstName,
      this.middleName,
      this.lastName,
      this.displayName,
      this.companyMasterId,
      this.email,
      this.userNumber,
      this.photo,
      this.companyMaster,
      this.employeeDesignations,
      this.employeeJoiningDetails,
      this.employeeBranches,
      this.employeeDepartments});

  GoalAssignedTo.fromJson(Map<String, dynamic> json) {
    userMasterID = json['userMasterID'];
    firstName = json['firstName'];
    middleName = json['middleName'];
    lastName = json['lastName'];
    displayName = json['displayName'];
    companyMasterId = json['companyMasterId'];
    email = json['email'];
    userNumber = json['userNumber'];
    photo = json['photo'];
    companyMaster = json['companyMaster'] != null ? new CompanyMaster.fromJson(json['companyMaster']) : null;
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
    data['firstName'] = this.firstName;
    data['middleName'] = this.middleName;
    data['lastName'] = this.lastName;
    data['displayName'] = this.displayName;
    data['companyMasterId'] = this.companyMasterId;
    data['email'] = this.email;
    data['userNumber'] = this.userNumber;
    data['photo'] = this.photo;
    if (this.companyMaster != null) {
      data['companyMaster'] = this.companyMaster!.toJson();
    }
    if (this.employeeDesignations != null) {
      data['employeeDesignations'] = this.employeeDesignations!.map((v) => v.toJson()).toList();
    }
    if (this.employeeJoiningDetails != null) {
      data['employeeJoiningDetails'] = this.employeeJoiningDetails!.map((v) => v.toJson()).toList();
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
