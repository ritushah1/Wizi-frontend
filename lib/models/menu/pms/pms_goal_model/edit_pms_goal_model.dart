class EditPmsGoalModel {
  Data? data;
  String? message;

  EditPmsGoalModel({this.data, this.message});

  EditPmsGoalModel.fromJson(Map<String, dynamic> json) {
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
  String? title;
  String? type;
  String? description;
  String? evaluationPeriod;
  int? companyMasterId;
  String? goalSettingId;
  List<KraMasters>? kraMasters;
  CreatedByUser? createdByUser;
  CompanyMaster? companyMaster;
  List<EmployeeGoals>? employeeGoals;

  Data(
      {this.id,
      this.title,
      this.type,
      this.description,
      this.evaluationPeriod,
      this.companyMasterId,
      this.goalSettingId,
      this.kraMasters,
      this.createdByUser,
      this.companyMaster,
      this.employeeGoals});

  Data.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    title = json['title'];
    type = json['type'];
    description = json['description'];
    evaluationPeriod = json['evaluationPeriod'];
    companyMasterId = json['companyMasterId'];
    goalSettingId = json['goalSettingId'];
    if (json['kraMasters'] != null) {
      kraMasters = <KraMasters>[];
      json['kraMasters'].forEach((v) {
        kraMasters!.add(new KraMasters.fromJson(v));
      });
    }
    createdByUser = json['createdByUser'] != null
        ? new CreatedByUser.fromJson(json['createdByUser'])
        : null;
    companyMaster = json['companyMaster'] != null
        ? new CompanyMaster.fromJson(json['companyMaster'])
        : null;
    if (json['employeeGoals'] != null) {
      employeeGoals = <EmployeeGoals>[];
      json['employeeGoals'].forEach((v) {
        employeeGoals!.add(new EmployeeGoals.fromJson(v));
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
    if (this.kraMasters != null) {
      data['kraMasters'] = this.kraMasters!.map((v) => v.toJson()).toList();
    }
    if (this.createdByUser != null) {
      data['createdByUser'] = this.createdByUser!.toJson();
    }
    if (this.companyMaster != null) {
      data['companyMaster'] = this.companyMaster!.toJson();
    }
    if (this.employeeGoals != null) {
      data['employeeGoals'] =
          this.employeeGoals!.map((v) => v.toJson()).toList();
    }
    return data;
  }
}

class KraMasters {
  String? id;
  String? title;
  String? description;
  String? weightage;
  String? goalMasterId;
  CreatedByUser? createdByUser;
  List<KpiMasters>? kpiMasters;

  KraMasters(
      {this.id,
      this.title,
      this.description,
      this.weightage,
      this.goalMasterId,
      this.createdByUser,
      this.kpiMasters});

  KraMasters.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    title = json['title'];
    description = json['description'];
    weightage = json['weightage'];
    goalMasterId = json['goalMasterId'];
    createdByUser = json['createdByUser'] != null
        ? new CreatedByUser.fromJson(json['createdByUser'])
        : null;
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
    if (this.createdByUser != null) {
      data['createdByUser'] = this.createdByUser!.toJson();
    }
    if (this.kpiMasters != null) {
      data['kpiMasters'] = this.kpiMasters!.map((v) => v.toJson()).toList();
    }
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

class EmployeeGoals {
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
  int? userMasterId;
  String? goalMasterId;
  int? createBy;
  int? updateBy;

  EmployeeGoals(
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
      this.userMasterId,
      this.goalMasterId,
      this.createBy,
      this.updateBy});

  EmployeeGoals.fromJson(Map<String, dynamic> json) {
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
    userMasterId = json['userMasterId'];
    goalMasterId = json['goalMasterId'];
    createBy = json['createBy'];
    updateBy = json['updateBy'];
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
    data['userMasterId'] = this.userMasterId;
    data['goalMasterId'] = this.goalMasterId;
    data['createBy'] = this.createBy;
    data['updateBy'] = this.updateBy;
    return data;
  }
}
