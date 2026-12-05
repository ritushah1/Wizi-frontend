class AttendanceRegisterFormatModel {
  int? status;
  AttendanceRegisterFormatData? data;

  AttendanceRegisterFormatModel({this.status, this.data});

  AttendanceRegisterFormatModel.fromJson(Map<String, dynamic> json) {
    status = json['status'];
    data = json['data'] != null ? AttendanceRegisterFormatData.fromJson(json['data']) : null;
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['status'] = status;
    if (this.data != null) {
      data['data'] = this.data!.toJson();
    }
    return data;
  }
}

class AttendanceRegisterFormatData {
  int? id;
  String? companyMasterID;
  List<String>? fields;
  int? createBy;
  int? updateBy;
  dynamic deleteBy;
  dynamic createByIp;
  dynamic updateByIp;
  dynamic deleteByIp;
  String? createdAt;
  String? updatedAt;
  dynamic deletedAt;

  AttendanceRegisterFormatData({
    this.id,
    this.companyMasterID,
    this.fields,
    this.createBy,
    this.updateBy,
    this.deleteBy,
    this.createByIp,
    this.updateByIp,
    this.deleteByIp,
    this.createdAt,
    this.updatedAt,
    this.deletedAt,
  });

  AttendanceRegisterFormatData.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    companyMasterID = json['companyMasterID'];
    fields = json['fields'] != null ? List<String>.from(json['fields']) : null;
    createBy = json['createBy'];
    updateBy = json['updateBy'];
    deleteBy = json['deleteBy'];
    createByIp = json['createByIp'];
    updateByIp = json['updateByIp'];
    deleteByIp = json['deleteByIp'];
    createdAt = json['createdAt'];
    updatedAt = json['updatedAt'];
    deletedAt = json['deletedAt'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['id'] = id;
    data['companyMasterID'] = companyMasterID;
    data['fields'] = fields;
    data['createBy'] = createBy;
    data['updateBy'] = updateBy;
    data['deleteBy'] = deleteBy;
    data['createByIp'] = createByIp;
    data['updateByIp'] = updateByIp;
    data['deleteByIp'] = deleteByIp;
    data['createdAt'] = createdAt;
    data['updatedAt'] = updatedAt;
    data['deletedAt'] = deletedAt;
    return data;
  }
}
