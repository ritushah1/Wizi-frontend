class AppointmentLetterListModel {
  int? status;
  List<Data>? data;
  int? totalcount;

  AppointmentLetterListModel({this.status, this.data, this.totalcount});

  AppointmentLetterListModel.fromJson(Map<String, dynamic> json) {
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
  int? appointmentLetterID;
  String? appointmentLetterName;
  String? letterTemplate;
  String? letterHead;
  int? status;
  int? createBy;
  int? updateBy;
  dynamic deleteBy;
  dynamic createByIp;
  dynamic updateByIp;
  dynamic deleteByIp;
  String? createdAt;
  String? updatedAt;
  dynamic deletedAt;
  int? companyMasterID;
  String? companyMasterCompanyName;

  Data(
      {this.appointmentLetterID,
        this.appointmentLetterName,
        this.letterTemplate,
        this.letterHead,
        this.status,
        this.createBy,
        this.updateBy,
        this.deleteBy,
        this.createByIp,
        this.updateByIp,
        this.deleteByIp,
        this.createdAt,
        this.updatedAt,
        this.deletedAt,
        this.companyMasterID,
        this.companyMasterCompanyName});

  Data.fromJson(Map<String, dynamic> json) {
    appointmentLetterID = json['appointmentLetterID'];
    appointmentLetterName = json['appointmentLetterName'];
    letterTemplate = json['letterTemplate'];
    letterHead = json['letterHead'];
    status = json['status'];
    createBy = json['createBy'];
    updateBy = json['updateBy'];
    deleteBy = json['deleteBy'];
    createByIp = json['createByIp'];
    updateByIp = json['updateByIp'];
    deleteByIp = json['deleteByIp'];
    createdAt = json['createdAt'];
    updatedAt = json['updatedAt'];
    deletedAt = json['deletedAt'];
    companyMasterID = json['companyMasterID'];
    companyMasterCompanyName = json['companyMaster.companyName'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['appointmentLetterID'] = this.appointmentLetterID;
    data['appointmentLetterName'] = this.appointmentLetterName;
    data['letterTemplate'] = this.letterTemplate;
    data['letterHead'] = this.letterHead;
    data['status'] = this.status;
    data['createBy'] = this.createBy;
    data['updateBy'] = this.updateBy;
    data['deleteBy'] = this.deleteBy;
    data['createByIp'] = this.createByIp;
    data['updateByIp'] = this.updateByIp;
    data['deleteByIp'] = this.deleteByIp;
    data['createdAt'] = this.createdAt;
    data['updatedAt'] = this.updatedAt;
    data['deletedAt'] = this.deletedAt;
    data['companyMasterID'] = this.companyMasterID;
    data['companyMaster.companyName'] = this.companyMasterCompanyName;
    return data;
  }
}
