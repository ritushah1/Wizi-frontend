class GoalSettingsListModel {
  String? message;
  List<GoalSettings>? data;
  int? totalcount;
  int? page;
  int? pageSize;

  GoalSettingsListModel({this.message, this.data, this.totalcount, this.page, this.pageSize});

  GoalSettingsListModel.fromJson(Map<String, dynamic> json) {
    message = json['message'];
    if (json['data'] != null) {
      data = <GoalSettings>[];
      json['data'].forEach((v) {
        data!.add(new GoalSettings.fromJson(v));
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

class GoalSettings {
  String? id;
  String? title;
  Map<String, dynamic>? grade;
  String? description;
  String? createdAt;
  String? updatedAt;
  int? companyMasterId;
  int? createBy;
  int? updateBy;
  CreatedByUser? createdByUser;
  CompanyMaster? companyMaster;

  GoalSettings(
      {this.id,
      this.title,
      this.grade,
      this.description,
      this.createdAt,
      this.updatedAt,
      this.companyMasterId,
      this.createBy,
      this.updateBy,
      this.createdByUser,
      this.companyMaster});

  GoalSettings.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    title = json['title'];
    grade = json['grade'] != null ? json['grade'] : null;
    description = json['description'];
    createdAt = json['createdAt'];
    updatedAt = json['updatedAt'];
    companyMasterId = json['companyMasterId'];
    createBy = json['createBy'];
    updateBy = json['updateBy'];
    createdByUser =
        json['createdByUser'] != null ? new CreatedByUser.fromJson(json['createdByUser']) : null;
    companyMaster =
        json['companyMaster'] != null ? new CompanyMaster.fromJson(json['companyMaster']) : null;
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['id'] = this.id;
    data['title'] = this.title;
    data['description'] = this.description;
    data['createdAt'] = this.createdAt;
    data['updatedAt'] = this.updatedAt;
    data['companyMasterId'] = this.companyMasterId;
    data['createBy'] = this.createBy;
    data['updateBy'] = this.updateBy;
    if (this.createdByUser != null) {
      data['createdByUser'] = this.createdByUser!.toJson();
    }
    if (this.companyMaster != null) {
      data['companyMaster'] = this.companyMaster!.toJson();
    }
    return data;
  }
}

class Grade {
  String? testaa;
  String? tessssaa;
  String? s6558;
  String? s6536545;
  String? s123;
  String? b;

  Grade({this.testaa, this.tessssaa, this.s6558, this.s6536545, this.s123, this.b});

  Grade.fromJson(Map<String, dynamic> json) {
    testaa = json['testaa'];
    tessssaa = json['tessssaa'];
    s6558 = json['6558'];
    s6536545 = json['6536545'];
    s123 = json['123'];
    b = json['B'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['testaa'] = this.testaa;
    data['tessssaa'] = this.tessssaa;
    data['6558'] = this.s6558;
    data['6536545'] = this.s6536545;
    data['123'] = this.s123;
    data['B'] = this.b;
    return data;
  }
}

class CreatedByUser {
  int? userMasterID;
  String? displayName;

  CreatedByUser({this.userMasterID, this.displayName});

  CreatedByUser.fromJson(Map<String, dynamic> json) {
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
