class EditEmpGoalModel {
  Data? data;
  String? message;

  EditEmpGoalModel({this.data, this.message});

  EditEmpGoalModel.fromJson(Map<String, dynamic> json) {
    data = json['data'] != null ? new Data.fromJson(json['data']) : null;
    message = json['message'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    if (this.data != null) {
      data['data'] = this.data!.toJson();
    }
    data['message'] = this.message;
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
  String? updatedAt;
  int? userMasterId;
  String? goalMasterId;
  int? createBy;
  int? updateBy;
  GoalMaster? goalMaster;
  List<EmployeeGoalReviews>? employeeGoalReviews;
  List<EmployeeGoalReviewers>? employeeGoalReviewers;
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
      this.updatedAt,
      this.userMasterId,
      this.goalMasterId,
      this.createBy,
      this.updateBy,
      this.goalMaster,
      this.employeeGoalReviews,
      this.employeeGoalReviewers,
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
    updatedAt = json['updatedAt'];
    userMasterId = json['userMasterId'];
    goalMasterId = json['goalMasterId'];
    createBy = json['createBy'];
    updateBy = json['updateBy'];
    goalMaster = json['goalMaster'] != null ? new GoalMaster.fromJson(json['goalMaster']) : null;
    if (json['employeeGoalReviews'] != null) {
      employeeGoalReviews = <EmployeeGoalReviews>[];
      json['employeeGoalReviews'].forEach((v) {
        employeeGoalReviews!.add(new EmployeeGoalReviews.fromJson(v));
      });
    }
    if (json['employeeGoalReviewers'] != null) {
      employeeGoalReviewers = <EmployeeGoalReviewers>[];
      json['employeeGoalReviewers'].forEach((v) {
        employeeGoalReviewers!.add(new EmployeeGoalReviewers.fromJson(v));
      });
    }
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
    data['updatedAt'] = this.updatedAt;
    data['userMasterId'] = this.userMasterId;
    data['goalMasterId'] = this.goalMasterId;
    data['createBy'] = this.createBy;
    data['updateBy'] = this.updateBy;
    if (this.goalMaster != null) {
      data['goalMaster'] = this.goalMaster!.toJson();
    }
    if (this.employeeGoalReviews != null) {
      data['employeeGoalReviews'] = this.employeeGoalReviews!.map((v) => v.toJson()).toList();
    }
    if (this.employeeGoalReviewers != null) {
      data['employeeGoalReviewers'] = this.employeeGoalReviewers!.map((v) => v.toJson()).toList();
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
  String? evaluationPeriod;
  String? createdAt;
  String? updatedAt;
  int? companyMasterId;
  String? goalSettingId;
  int? createBy;
  int? updateBy;
  CompanyMaster? companyMaster;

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
      this.companyMaster});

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
    return data;
  }
}

class CompanyMaster {
  int? companyMasterID;
  String? companyName;

  CompanyMaster({this.companyMasterID, this.companyName});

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

class EmployeeGoalReviews {
  String? id;
  bool? isCompleted;
  String? startDate;
  String? endDate;
  int? updateBy;
  String? createdAt;
  String? updatedAt;
  String? employeeGoalId;
  int? reviewerId;
  int? createBy;
  List<EmployeeGoalReviewFeedbacks>? employeeGoalReviewFeedbacks;

  EmployeeGoalReviews(
      {this.id,
      this.isCompleted,
      this.startDate,
      this.endDate,
      this.updateBy,
      this.createdAt,
      this.updatedAt,
      this.employeeGoalId,
      this.reviewerId,
      this.createBy,
      this.employeeGoalReviewFeedbacks});

  EmployeeGoalReviews.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    isCompleted = json['isCompleted'];
    startDate = json['startDate'];
    endDate = json['endDate'];
    updateBy = json['updateBy'];
    createdAt = json['createdAt'];
    updatedAt = json['updatedAt'];
    employeeGoalId = json['employeeGoalId'];
    reviewerId = json['reviewerId'];
    createBy = json['createBy'];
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
    data['startDate'] = this.startDate;
    data['endDate'] = this.endDate;
    data['updateBy'] = this.updateBy;
    data['createdAt'] = this.createdAt;
    data['updatedAt'] = this.updatedAt;
    data['employeeGoalId'] = this.employeeGoalId;
    data['reviewerId'] = this.reviewerId;
    data['createBy'] = this.createBy;
    if (this.employeeGoalReviewFeedbacks != null) {
      data['employeeGoalReviewFeedbacks'] = this.employeeGoalReviewFeedbacks!.map((v) => v.toJson()).toList();
    }
    return data;
  }
}

class EmployeeGoalReviewFeedbacks {
  String? id;
  String? remarks;
  String? targetAchieved;
  String? employeeGoalRev;
  String? kpiMasterId;
  int? createBy;
  int? updateBy;

  EmployeeGoalReviewFeedbacks(
      {this.id,
      this.remarks,
      this.targetAchieved,
      this.employeeGoalRev,
      this.kpiMasterId,
      this.createBy,
      this.updateBy});

  EmployeeGoalReviewFeedbacks.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    remarks = json['remarks'];
    targetAchieved = json['targetAchieved'];
    employeeGoalRev = json['employeeGoalRev'];
    kpiMasterId = json['kpiMasterId'];
    createBy = json['createBy'];
    updateBy = json['updateBy'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['id'] = this.id;
    data['remarks'] = this.remarks;
    data['targetAchieved'] = this.targetAchieved;
    data['employeeGoalRev'] = this.employeeGoalRev;
    data['kpiMasterId'] = this.kpiMasterId;
    data['createBy'] = this.createBy;
    data['updateBy'] = this.updateBy;
    return data;
  }
}

class EmployeeGoalReviewers {
  String? id;
  String? employeeGoalId;
  int? reviewerId;
  int? startDate;
  int? noDays;

  EmployeeGoalReviewers({this.id, this.employeeGoalId, this.reviewerId, this.startDate, this.noDays});

  EmployeeGoalReviewers.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    employeeGoalId = json['employeeGoalId'];
    reviewerId = json['reviewerId'];
    startDate = json['startDate'];
    noDays = json['noDays'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['id'] = this.id;
    data['employeeGoalId'] = this.employeeGoalId;
    data['reviewerId'] = this.reviewerId;
    data['startDate'] = this.startDate;
    data['noDays'] = this.noDays;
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
