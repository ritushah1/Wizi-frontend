class GoalReviewModel {
  String? message;
  List<GoalReviewData>? data;
  int? totalcount;
  int? page;
  int? pageSize;

  GoalReviewModel({this.message, this.data, this.totalcount, this.page, this.pageSize});

  GoalReviewModel.fromJson(Map<String, dynamic> json) {
    message = json['message'];
    if (json['data'] != null) {
      data = <GoalReviewData>[];
      json['data'].forEach((v) {
        data!.add(new GoalReviewData.fromJson(v));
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

class GoalReviewData {
  String? id;
  bool? isCompleted;
  String? startDate;
  String? endDate;
  String? createdAt;
  String? updatedAt;
  String? employeeGoalId;
  int? reviewerId;
  int? createBy;
  bool? edit;
  EmployeeGoal? employeeGoal;
  Reviewer? reviewer;

  GoalReviewData(
      {this.id,
      this.isCompleted,
      this.startDate,
      this.endDate,
      this.createdAt,
      this.updatedAt,
      this.employeeGoalId,
      this.reviewerId,
      this.createBy,
      this.edit,
      this.employeeGoal,
      this.reviewer});

  GoalReviewData.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    isCompleted = json['isCompleted'];
    startDate = json['startDate'];
    endDate = json['endDate'];
    createdAt = json['createdAt'];
    updatedAt = json['updatedAt'];
    employeeGoalId = json['employeeGoalId'];
    reviewerId = json['reviewerId'];
    createBy = json['createBy'];
    edit = json['edit'];
    employeeGoal = json['employeeGoal'] != null ? new EmployeeGoal.fromJson(json['employeeGoal']) : null;
    reviewer = json['reviewer'] != null ? new Reviewer.fromJson(json['reviewer']) : null;
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['id'] = this.id;
    data['isCompleted'] = this.isCompleted;
    data['startDate'] = this.startDate;
    data['endDate'] = this.endDate;
    data['createdAt'] = this.createdAt;
    data['updatedAt'] = this.updatedAt;
    data['employeeGoalId'] = this.employeeGoalId;
    data['reviewerId'] = this.reviewerId;
    data['createBy'] = this.createBy;
    data['edit'] = this.edit;
    if (this.employeeGoal != null) {
      data['employeeGoal'] = this.employeeGoal!.toJson();
    }
    if (this.reviewer != null) {
      data['reviewer'] = this.reviewer!.toJson();
    }
    return data;
  }
}

class EmployeeGoal {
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
  String? updatedAt;
  int? userMasterId;
  String? goalMasterId;
  int? createBy;
  int? updateBy;
  GoalMaster? goalMaster;
  GoalAssignedTo? goalAssignedTo;
  List<EmployeeGoalReviewers>? employeeGoalReviewers;

  EmployeeGoal(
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
      this.updatedAt,
      this.userMasterId,
      this.goalMasterId,
      this.createBy,
      this.updateBy,
      this.goalMaster,
      this.goalAssignedTo,
      this.employeeGoalReviewers});

  EmployeeGoal.fromJson(Map<String, dynamic> json) {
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
    updatedAt = json['updatedAt'];
    userMasterId = json['userMasterId'];
    goalMasterId = json['goalMasterId'];
    createBy = json['createBy'];
    updateBy = json['updateBy'];
    goalMaster = json['goalMaster'] != null ? new GoalMaster.fromJson(json['goalMaster']) : null;
    goalAssignedTo = json['goalAssignedTo'] != null ? new GoalAssignedTo.fromJson(json['goalAssignedTo']) : null;
    if (json['employeeGoalReviewers'] != null) {
      employeeGoalReviewers = <EmployeeGoalReviewers>[];
      json['employeeGoalReviewers'].forEach((v) {
        employeeGoalReviewers!.add(new EmployeeGoalReviewers.fromJson(v));
      });
    }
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
    data['updatedAt'] = this.updatedAt;
    data['userMasterId'] = this.userMasterId;
    data['goalMasterId'] = this.goalMasterId;
    data['createBy'] = this.createBy;
    data['updateBy'] = this.updateBy;
    if (this.goalMaster != null) {
      data['goalMaster'] = this.goalMaster!.toJson();
    }
    if (this.goalAssignedTo != null) {
      data['goalAssignedTo'] = this.goalAssignedTo!.toJson();
    }
    if (this.employeeGoalReviewers != null) {
      data['employeeGoalReviewers'] = this.employeeGoalReviewers!.map((v) => v.toJson()).toList();
    }
    return data;
  }
}

class GoalMaster {
  String? id;
  String? title;
  String? type;
  String? description;
  String? evaluationPeriod;
  String? createdAt;
  String? updatedAt;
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
      this.createdAt,
      this.updatedAt,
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
    createdAt = json['createdAt'];
    updatedAt = json['updatedAt'];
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
    data['createdAt'] = this.createdAt;
    data['updatedAt'] = this.updatedAt;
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

class KraMasters {
  String? id;
  String? title;
  String? description;
  String? weightage;
  String? createdAt;
  String? updatedAt;
  String? goalMasterId;
  int? createBy;
  int? updateBy;
  List<KpiMasters>? kpiMasters;

  KraMasters(
      {this.id,
      this.title,
      this.description,
      this.weightage,
      this.createdAt,
      this.updatedAt,
      this.goalMasterId,
      this.createBy,
      this.updateBy,
      this.kpiMasters});

  KraMasters.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    title = json['title'];
    description = json['description'];
    weightage = json['weightage'];
    createdAt = json['createdAt'];
    updatedAt = json['updatedAt'];
    goalMasterId = json['goalMasterId'];
    createBy = json['createBy'];
    updateBy = json['updateBy'];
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
    data['createdAt'] = this.createdAt;
    data['updatedAt'] = this.updatedAt;
    data['goalMasterId'] = this.goalMasterId;
    data['createBy'] = this.createBy;
    data['updateBy'] = this.updateBy;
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
  String? createdAt;
  String? updatedAt;
  String? kraMasterId;
  int? createBy;
  int? updateBy;

  KpiMasters({
    this.id,
    this.title,
    this.description,
    this.weightage,
    this.targetGiven,
    this.overAchieve,
    this.createdAt,
    this.updatedAt,
    this.kraMasterId,
    this.createBy,
    this.updateBy,
  });

  KpiMasters.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    title = json['title'];
    description = json['description'];
    weightage = json['weightage'];
    targetGiven = json['targetGiven'];
    createdAt = json['createdAt'];
    updatedAt = json['updatedAt'];
    kraMasterId = json['kraMasterId'];
    createBy = json['createBy'];
    updateBy = json['updateBy'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['id'] = this.id;
    data['title'] = this.title;
    data['description'] = this.description;
    data['weightage'] = this.weightage;
    data['targetGiven'] = this.targetGiven;
    data['overAchieve'] = this.overAchieve;
    data['createdAt'] = this.createdAt;
    data['updatedAt'] = this.updatedAt;
    data['kraMasterId'] = this.kraMasterId;
    data['createBy'] = this.createBy;
    data['updateBy'] = this.updateBy;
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
  List<EmployeeJoiningDetails>? employeeJoiningDetails;
  List<EmployeeBranches>? employeeBranches;
  List<EmployeeDepartments>? employeeDepartments;
  List<EmployeeDesignations>? employeeDesignations;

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
      this.employeeJoiningDetails,
      this.employeeBranches,
      this.employeeDepartments,
      this.employeeDesignations});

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
    if (json['employeeDesignations'] != null) {
      employeeDesignations = <EmployeeDesignations>[];
      json['employeeDesignations'].forEach((v) {
        employeeDesignations!.add(new EmployeeDesignations.fromJson(v));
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
    if (this.employeeJoiningDetails != null) {
      data['employeeJoiningDetails'] = this.employeeJoiningDetails!.map((v) => v.toJson()).toList();
    }
    if (this.employeeBranches != null) {
      data['employeeBranches'] = this.employeeBranches!.map((v) => v.toJson()).toList();
    }
    if (this.employeeDepartments != null) {
      data['employeeDepartments'] = this.employeeDepartments!.map((v) => v.toJson()).toList();
    }
    if (this.employeeDesignations != null) {
      data['employeeDesignations'] = this.employeeDesignations!.map((v) => v.toJson()).toList();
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

class EmployeeGoalReviewers {
  int? reviewerId;
  Reviewer? reviewer;

  EmployeeGoalReviewers({this.reviewerId, this.reviewer});

  EmployeeGoalReviewers.fromJson(Map<String, dynamic> json) {
    reviewerId = json['reviewerId'];
    reviewer = json['reviewer'] != null ? new Reviewer.fromJson(json['reviewer']) : null;
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['reviewerId'] = this.reviewerId;
    if (this.reviewer != null) {
      data['reviewer'] = this.reviewer!.toJson();
    }
    return data;
  }
}

class Reviewer {
  int? userMasterID;

  String? displayName;

  Reviewer({this.userMasterID, this.displayName});

  Reviewer.fromJson(Map<String, dynamic> json) {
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
