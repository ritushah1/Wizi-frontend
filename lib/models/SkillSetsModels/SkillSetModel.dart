class SkillSetModel {
  int? status;
  List<Data>? data;
  int? totalcount;

  SkillSetModel({this.status, this.data, this.totalcount});

  SkillSetModel.fromJson(Map<String, dynamic> json) {
    status = json['status'] as int?;
    if (json['data'] != null) {
      data = <Data>[];
      json['data'].forEach((v) {
        data!.add(Data.fromJson(v as Map<String, dynamic>));
      });
    }
    totalcount = json['totalcount'] as int?;
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['status'] = status;
    if (this.data != null) {
      data['data'] = data;
    }
    data['totalcount'] = totalcount;
    return data;
  }
}

class Data {
  int? monthlySkillsetsFormID;
  int? userMasterID;
  String? yYYYMM;
  int? fillStatus;
  List<String>? answerSkillsets;
  int? status;
  String? createBy;
  String? updateBy;
  String? companyMasterID;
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
    this.answerSkillsets,
    this.status,
    this.createBy,
    this.updateBy,
    this.companyMasterID,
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
    monthlySkillsetsFormID = json['monthlySkillsetsFormID'] as int?;
    userMasterID = json['userMasterID'] as int?;
    yYYYMM = json['YYYYMM'] as String?;
    fillStatus = json['fillStatus'] as int?;

    answerSkillsets =
        (json['answerSkillsets'] as List<dynamic>?)?.map((dynamic e) => e.toString()).toList();
    status = json['status'] as int?;
    createBy = json['createBy'] as String?;
    updateBy = json['updateBy'] as String?;

    companyMasterID = json['companyMasterID'] as String?;
    skillsetsFormID = json['skillsetsFormID'] as String?;
    verified = json['verified'] as int?;
    reportto = json['reportto'] as String?;
    fillby = json['fillby'] as String?;
    fillDateTime = json['fillDateTime'] as String?;
    verifiedby = json['verifiedby'] as String?;
    verifiedDateTime = json['verifiedDateTime'] as String?;
    createdAt = json['createdAt'] as String?;
    updatedAt = json['updatedAt'] as String?;
    skillSetsID = (json['skillSetsID'] as List<dynamic>?)
        ?.map((dynamic e) => SkillSetsID.fromJson(e as Map<String, dynamic>))
        .toList();
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['monthlySkillsetsFormID'] = monthlySkillsetsFormID;
    data['userMasterID'] = userMasterID;
    data['YYYYMM'] = yYYYMM;
    data['fillStatus'] = fillStatus;
    data['answerSkillsets'] = answerSkillsets;
    data['status'] = status;
    data['createBy'] = createBy;
    data['updateBy'] = updateBy;
    data['companyMasterID'] = companyMasterID;
    data['skillsetsFormID'] = skillsetsFormID;
    data['verified'] = verified;
    data['reportto'] = reportto;
    data['fillby'] = fillby;
    data['fillDateTime'] = fillDateTime;
    data['verifiedby'] = verifiedby;
    data['verifiedDateTime'] = verifiedDateTime;
    data['createdAt'] = createdAt;
    data['updatedAt'] = updatedAt;
    if (skillSetsID != null) {
      data['skillSetsID'] = skillSetsID!.map((v) => v.toJson()).toList();
    }
    return data;
  }
}

class SkillSetsID {
  int? skillSetID;
  String? skillSet;
  String? companyMasterId;
  int? status;
  String? createBy;
  String? updateBy;
  String? createdAt;
  String? updatedAt;

  SkillSetsID({
    this.skillSetID,
    this.skillSet,
    this.companyMasterId,
    this.status,
    this.createBy,
    this.updateBy,
    this.createdAt,
    this.updatedAt,
  });

  SkillSetsID.fromJson(Map<String, dynamic> json) {
    skillSetID = json['skillSetID'] as int?;
    skillSet = json['skillSet'] as String?;
    companyMasterId = json['companyMasterId'] as String?;
    status = json['status'] as int?;
    createBy = json['createBy'] as String?;
    updateBy = json['updateBy'] as String?;
    createdAt = json['createdAt'] as String?;
    updatedAt = json['updatedAt'] as String?;
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['skillSetID'] = skillSetID;
    data['skillSet'] = skillSet;
    data['companyMasterId'] = companyMasterId;
    data['status'] = status;
    data['createBy'] = createBy;
    data['updateBy'] = updateBy;
    data['createdAt'] = createdAt;
    data['updatedAt'] = updatedAt;
    return data;
  }
}
