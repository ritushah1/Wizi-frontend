class GoalReviewRequestListModel {
  String? message;
  List<GoalReviewReqData>? data;
  int? totalcount;
  int? page;
  int? pageSize;

  GoalReviewRequestListModel({this.message, this.data, this.totalcount, this.page, this.pageSize});

  GoalReviewRequestListModel.fromJson(Map<String, dynamic> json) {
    message = json['message'];
    if (json['data'] != null) {
      data = <GoalReviewReqData>[];
      json['data'].forEach((v) {
        data!.add(new GoalReviewReqData.fromJson(v));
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

class GoalReviewReqData {
  String? id;
  bool? isCompleted;
  String? createdAt;
  String? updatedAt;
  String? employeeGoalId;
  int? reviewerId;
  int? createBy;
  int? updateBy;
  EmployeeGoal? employeeGoal;
  GoalAssignedTo? reviewer;
  List<EmployeeGoalReviewFeedbacks>? employeeGoalReviewFeedbacks;

  GoalReviewReqData(
      {this.id,
      this.isCompleted,
      this.createdAt,
      this.updatedAt,
      this.employeeGoalId,
      this.reviewerId,
      this.createBy,
      this.updateBy,
      this.employeeGoal,
      this.reviewer,
      this.employeeGoalReviewFeedbacks});

  GoalReviewReqData.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    isCompleted = json['isCompleted'];
    createdAt = json['createdAt'];
    updatedAt = json['updatedAt'];
    employeeGoalId = json['employeeGoalId'];
    reviewerId = json['reviewerId'];
    createBy = json['createBy'];
    updateBy = json['updateBy'];
    employeeGoal =
        json['employeeGoal'] != null ? new EmployeeGoal.fromJson(json['employeeGoal']) : null;
    reviewer = json['reviewer'] != null ? new GoalAssignedTo.fromJson(json['reviewer']) : null;
    if (json['employeeGoalReviewFeedbacks'] != null) {
      employeeGoalReviewFeedbacks = <EmployeeGoalReviewFeedbacks>[];
      json['employeeGoalReviewFeedbacks'].forEach((v) {
        employeeGoalReviewFeedbacks!.add(new EmployeeGoalReviewFeedbacks.fromJson(v));
      });
    }
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['id'] = this.id;
    data['isCompleted'] = this.isCompleted;
    data['createdAt'] = this.createdAt;
    data['updatedAt'] = this.updatedAt;
    data['employeeGoalId'] = this.employeeGoalId;
    data['reviewerId'] = this.reviewerId;
    data['createBy'] = this.createBy;
    data['updateBy'] = this.updateBy;
    if (this.employeeGoal != null) {
      data['employeeGoal'] = this.employeeGoal!.toJson();
    }
    if (this.reviewer != null) {
      data['reviewer'] = this.reviewer!.toJson();
    }
    if (this.employeeGoalReviewFeedbacks != null) {
      data['employeeGoalReviewFeedbacks'] =
          this.employeeGoalReviewFeedbacks!.map((v) => v.toJson()).toList();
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
  String? status;
  String? createdAt;
  String? updatedAt;
  int? userMasterId;
  String? goalMasterId;
  int? createBy;
  int? updateBy;
  GoalMaster? goalMaster;
  GoalAssignedTo? goalAssignedTo;

  EmployeeGoal(
      {this.id,
      this.remarks,
      this.targetGiven,
      this.targetAchieved,
      this.evaluationPeriod,
      this.status,
      this.createdAt,
      this.updatedAt,
      this.userMasterId,
      this.goalMasterId,
      this.createBy,
      this.updateBy,
      this.goalMaster,
      this.goalAssignedTo});

  EmployeeGoal.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    remarks = json['remarks'];
    targetGiven = json['targetGiven'];
    targetAchieved = json['targetAchieved'];
    evaluationPeriod = json['evaluationPeriod'];
    status = json['status'];
    createdAt = json['createdAt'];
    updatedAt = json['updatedAt'];
    userMasterId = json['userMasterId'];
    goalMasterId = json['goalMasterId'];
    createBy = json['createBy'];
    updateBy = json['updateBy'];
    goalMaster = json['goalMaster'] != null ? new GoalMaster.fromJson(json['goalMaster']) : null;
    goalAssignedTo =
        json['goalAssignedTo'] != null ? new GoalAssignedTo.fromJson(json['goalAssignedTo']) : null;
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['id'] = this.id;
    data['remarks'] = this.remarks;
    data['targetGiven'] = this.targetGiven;
    data['targetAchieved'] = this.targetAchieved;
    data['evaluationPeriod'] = this.evaluationPeriod;
    data['status'] = this.status;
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
    return data;
  }
}

class GoalMaster {
  String? id;
  String? title;
  String? type;
  String? description;
  String? fromDate;
  String? toDate;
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
      this.fromDate,
      this.toDate,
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
    fromDate = json['fromDate'];
    toDate = json['toDate'];
    createdAt = json['createdAt'];
    updatedAt = json['updatedAt'];
    companyMasterId = json['companyMasterId'];
    goalSettingId = json['goalSettingId'];
    createBy = json['createBy'];
    updateBy = json['updateBy'];
    companyMaster =
        json['companyMaster'] != null ? new CompanyMaster.fromJson(json['companyMaster']) : null;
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
    data['fromDate'] = this.fromDate;
    data['toDate'] = this.toDate;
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

  GoalAssignedTo(
      {this.userMasterID,
      this.firstName,
      this.middleName,
      this.lastName,
      this.displayName,
      this.companyMasterId,
      this.email,
      this.userNumber,
      this.photo});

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

class EmployeeGoalReviewFeedbacks {
  String? id;
  String? remarks;
  String? targetAchieved;
  String? createdAt;
  String? updatedAt;
  String? employeeGoalReviewId;
  String? kpiMasterId;
  int? createBy;
  int? updateBy;

  EmployeeGoalReviewFeedbacks({
    this.id,
    this.remarks,
    this.targetAchieved,
    this.createdAt,
    this.updatedAt,
    this.employeeGoalReviewId,
    this.kpiMasterId,
    this.createBy,
    this.updateBy,
  });

  EmployeeGoalReviewFeedbacks.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    remarks = json['remarks'];
    targetAchieved = json['targetAchieved'];
    createdAt = json['createdAt'];
    updatedAt = json['updatedAt'];
    employeeGoalReviewId = json['employeeGoalReviewId'];
    kpiMasterId = json['kpiMasterId'];
    createBy = json['createBy'];
    updateBy = json['updateBy'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['id'] = this.id;
    data['remarks'] = this.remarks;
    data['targetAchieved'] = this.targetAchieved;
    data['createdAt'] = this.createdAt;
    data['updatedAt'] = this.updatedAt;
    data['employeeGoalReviewId'] = this.employeeGoalReviewId;
    data['kpiMasterId'] = this.kpiMasterId;
    data['createBy'] = this.createBy;
    data['updateBy'] = this.updateBy;
    return data;
  }
}
