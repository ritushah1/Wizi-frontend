class GoalSettingsModel {
  String? message;
  List<GoalsSetting>? data;
  int? totalcount;
  int? page;
  int? pageSize;

  GoalSettingsModel({this.message, this.data, this.totalcount, this.page, this.pageSize});

  GoalSettingsModel.fromJson(Map<String, dynamic> json) {
    message = json['message'];
    if (json['data'] != null) {
      data = <GoalsSetting>[];
      json['data'].forEach((v) {
        data!.add(new GoalsSetting.fromJson(v));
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

class GoalsSetting {
  String? id;
  String? title;
  Grade? grade;
  String? description;
  String? createdAt;
  String? updatedAt;
  int? companyMasterId;
  int? createBy;
  int? updateBy;
  CreatedByUser? createdByUser;

  GoalsSetting({
    this.id,
    this.title,
    this.grade,
    this.description,
    this.createdAt,
    this.updatedAt,
    this.companyMasterId,
    this.createBy,
    this.updateBy,
    this.createdByUser,
  });

  GoalsSetting.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    title = json['title'];
    grade = json['grade'] != null ? new Grade.fromJson(json['grade']) : null;
    description = json['description'];
    createdAt = json['createdAt'];
    updatedAt = json['updatedAt'];
    companyMasterId = json['companyMasterId'];
    createBy = json['createBy'];
    updateBy = json['updateBy'];
    createdByUser =
        json['createdByUser'] != null ? new CreatedByUser.fromJson(json['createdByUser']) : null;
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['id'] = this.id;
    data['title'] = this.title;
    if (this.grade != null) {
      data['grade'] = this.grade!.toJson();
    }
    data['description'] = this.description;
    data['createdAt'] = this.createdAt;
    data['updatedAt'] = this.updatedAt;
    data['companyMasterId'] = this.companyMasterId;
    data['createBy'] = this.createBy;
    data['updateBy'] = this.updateBy;
    if (this.createdByUser != null) {
      data['createdByUser'] = this.createdByUser!.toJson();
    }
    return data;
  }
}

class Grade {
  String? s6558;
  String? s6536545;
  String? s123;
  String? b;

  Grade({this.s6558, this.s6536545, this.s123, this.b});

  Grade.fromJson(Map<String, dynamic> json) {
    s6558 = json['6558'];
    s6536545 = json['6536545'];
    s123 = json['123'];
    b = json['B'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['6558'] = this.s6558;
    data['6536545'] = this.s6536545;
    data['123'] = this.s123;
    data['B'] = this.b;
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
