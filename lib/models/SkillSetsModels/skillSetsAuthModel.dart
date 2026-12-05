class SkillSetsAuthFormModel {
  int? status;
  List<Data>? data;
  int? totalcount;

  SkillSetsAuthFormModel({this.status, this.data, this.totalcount});

  SkillSetsAuthFormModel.fromJson(Map<String, dynamic> json) {
    status = json['status'];
    if (json['data'] != null) {
      data = <Data>[];
      json['data'].forEach((v) {
        data!.add(new Data.fromJson(v));
      });
    }
    totalcount = json['totalcount'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['status'] = this.status;
    if (this.data != null) {
      data['data'] = this.data!.map((v) => v.toJson()).toList();
    }
    data['totalcount'] = this.totalcount;
    return data;
  }
}

class Data {
  int? monthlySkillsetsFormID;
  int? userMasterID;
  String? yYYYMM;
  int? fillStatus;
  List<String>? questionSkillsets;
  List<String>? answerSkillsets;
  int? status;
  String? createBy;
  String? updateBy;
  String? skillsetsFormID;
  int? verified;
  String? reportto;
  String? fillby;
  String? fillDateTime;
  String? verifiedby;
  String? verifiedDateTime;
  String? createdAt;
  String? updatedAt;
  List<SkillSetsID>? skillSetsID;

  Data({
    this.monthlySkillsetsFormID,
    this.userMasterID,
    this.yYYYMM,
    this.fillStatus,
    this.questionSkillsets,
    this.answerSkillsets,
    this.status,
    this.createBy,
    this.updateBy,
    this.skillsetsFormID,
    this.verified,
    this.reportto,
    this.fillby,
    this.fillDateTime,
    this.verifiedby,
    this.verifiedDateTime,
    this.createdAt,
    this.updatedAt,
    this.skillSetsID,
  });

  Data.fromJson(Map<String, dynamic> json) {
    monthlySkillsetsFormID = json['monthlySkillsetsFormID'];
    userMasterID = json['userMasterID'];
    yYYYMM = json['YYYYMM'];
    fillStatus = json['fillStatus'];
    questionSkillsets = json['questionSkillsets']?.cast<String>();
    answerSkillsets = json['answerSkillsets']?.cast<String>();
    status = json['status'];
    createBy = json['createBy'];
    updateBy = json['updateBy'];

    skillsetsFormID = json['skillsetsFormID'];
    verified = json['verified'];
    reportto = json['reportto'];
    fillby = json['fillby'];
    fillDateTime = json['fillDateTime'];
    verifiedby = json['verifiedby'];
    verifiedDateTime = json['verifiedDateTime'];
    createdAt = json['createdAt'];
    updatedAt = json['updatedAt'];

    if (json['skillSetsID'] != null) {
      skillSetsID = <SkillSetsID>[];
      json['skillSetsID'].forEach((v) {
        skillSetsID!.add(new SkillSetsID.fromJson(v));
      });
    }
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['monthlySkillsetsFormID'] = this.monthlySkillsetsFormID;
    data['userMasterID'] = this.userMasterID;
    data['YYYYMM'] = this.yYYYMM;
    data['fillStatus'] = this.fillStatus;
    data['questionSkillsets'] = this.questionSkillsets;
    data['answerSkillsets'] = this.answerSkillsets;
    data['status'] = this.status;
    data['createBy'] = this.createBy;
    data['updateBy'] = this.updateBy;
    data['skillsetsFormID'] = this.skillsetsFormID;
    data['verified'] = this.verified;
    data['reportto'] = this.reportto;
    data['fillby'] = this.fillby;
    data['fillDateTime'] = this.fillDateTime;
    data['verifiedby'] = this.verifiedby;
    data['verifiedDateTime'] = this.verifiedDateTime;
    data['createdAt'] = this.createdAt;
    data['updatedAt'] = this.updatedAt;

    if (this.skillSetsID != null) {
      data['skillSetsID'] = this.skillSetsID!.map((v) => v.toJson()).toList();
    }
    return data;
  }
}

class SkillSetsID {
  int? skillSetID;
  String? skillSet;
  int? status;
  String? createBy;
  String? updateBy;
  String? createdAt;
  String? updatedAt;

  SkillSetsID({
    this.skillSetID,
    this.skillSet,
    this.status,
    this.createBy,
    this.updateBy,
    this.createdAt,
    this.updatedAt,
  });

  SkillSetsID.fromJson(Map<String, dynamic> json) {
    skillSetID = json['skillSetID'];
    skillSet = json['skillSet'];
    status = json['status'];
    createBy = json['createBy'];
    updateBy = json['updateBy'];
    createdAt = json['createdAt'];
    updatedAt = json['updatedAt'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['skillSetID'] = this.skillSetID;
    data['skillSet'] = this.skillSet;
    data['status'] = this.status;
    data['createBy'] = this.createBy;
    data['updateBy'] = this.updateBy;
    data['createdAt'] = this.createdAt;
    data['updatedAt'] = this.updatedAt;

    return data;
  }
}
