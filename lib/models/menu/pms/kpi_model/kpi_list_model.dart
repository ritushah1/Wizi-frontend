class KpiListModel {
  String? message;
  List<KpiData>? data;
  int? totalcount;
  int? page;
  int? pageSize;

  KpiListModel({this.message, this.data, this.totalcount, this.page, this.pageSize});

  KpiListModel.fromJson(Map<String, dynamic> json) {
    message = json['message'];
    if (json['data'] != null) {
      data = <KpiData>[];
      json['data'].forEach((v) {
        data!.add(new KpiData.fromJson(v));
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

class KpiData {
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
  KraMaster? kraMaster;
  CreatedByUser? createdByUser;

  KpiData(
      {this.id,
      this.title,
      this.description,
      this.weightage,
      this.targetGiven,
      this.createdAt,
      this.updatedAt,
      this.kraMasterId,
      this.createBy,
      this.updateBy,
      this.kraMaster,
      this.createdByUser});

  KpiData.fromJson(Map<String, dynamic> json) {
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
    kraMaster = json['kraMaster'] != null ? new KraMaster.fromJson(json['kraMaster']) : null;
    createdByUser =
        json['createdByUser'] != null ? new CreatedByUser.fromJson(json['createdByUser']) : null;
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
    if (this.kraMaster != null) {
      data['kraMaster'] = this.kraMaster!.toJson();
    }
    if (this.createdByUser != null) {
      data['createdByUser'] = this.createdByUser!.toJson();
    }
    return data;
  }
}

class KraMaster {
  String? id;
  String? title;
  String? description;
  String? weightage;
  String? createdAt;
  String? updatedAt;
  String? goalMasterId;
  int? createBy;
  int? updateBy;
  CreatedByUser? createdByUser;
  GoalMaster? goalMaster;

  KraMaster(
      {this.id,
      this.title,
      this.description,
      this.weightage,
      this.createdAt,
      this.updatedAt,
      this.goalMasterId,
      this.createBy,
      this.updateBy,
      this.createdByUser,
      this.goalMaster});

  KraMaster.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    title = json['title'];
    description = json['description'];
    weightage = json['weightage'];
    createdAt = json['createdAt'];
    updatedAt = json['updatedAt'];
    goalMasterId = json['goalMasterId'];
    createBy = json['createBy'];
    updateBy = json['updateBy'];
    createdByUser =
        json['createdByUser'] != null ? new CreatedByUser.fromJson(json['createdByUser']) : null;
    goalMaster = json['goalMaster'] != null ? new GoalMaster.fromJson(json['goalMaster']) : null;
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
    if (this.createdByUser != null) {
      data['createdByUser'] = this.createdByUser!.toJson();
    }
    if (this.goalMaster != null) {
      data['goalMaster'] = this.goalMaster!.toJson();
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
      this.companyMaster});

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
