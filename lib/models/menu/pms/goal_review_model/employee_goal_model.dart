class EmployeeGoalModel {
  String? message;
  List<EmployeeGoalDrop>? data;
  int? totalcount;
  int? page;
  int? pageSize;

  EmployeeGoalModel({this.message, this.data, this.totalcount, this.page, this.pageSize});

  EmployeeGoalModel.fromJson(Map<String, dynamic> json) {
    message = json['message'];
    if (json['data'] != null) {
      data = <EmployeeGoalDrop>[];
      json['data'].forEach((v) {
        data!.add(new EmployeeGoalDrop.fromJson(v));
      });
    }
    totalcount = json['totalcount'];
    page = json['page'];
    pageSize = json['pageSize'];
  }
}

class EmployeeGoalDrop {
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

  EmployeeGoalDrop({
    this.id,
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
    this.goalAssignedTo,
  });

  EmployeeGoalDrop.fromJson(Map<String, dynamic> json) {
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

  GoalAssignedTo({
    this.userMasterID,
    this.firstName,
    this.middleName,
    this.lastName,
    this.displayName,
    this.companyMasterId,
    this.email,
    this.userNumber,
    this.photo,
  });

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
