class DesignationEditModel {
  int? status;
  Data? data;

  DesignationEditModel({this.status, this.data});

  DesignationEditModel.fromJson(Map<String, dynamic> json) {
    status = json['status'];
    data = json['data'] != null ? Data.fromJson(json['data']) : null;
  }
}

class Data {
  int? designationId;
  String? designationName;
  int? companyMasterID;
  int? parentDesignation;
  String? jobdescription;
  String? status;
  String? createBy;
  List<String>? skillCategory;
  String? createdAt;
  String? updatedAt;

  Data(
      {this.designationId,
      this.designationName,
      this.companyMasterID,
      this.parentDesignation,
      this.jobdescription,
      this.status,
      this.createBy,
      this.skillCategory,
      this.createdAt,
      this.updatedAt});

  Data.fromJson(Map<String, dynamic> json) {
    designationId = json['designationId'];
    designationName = json['designationName'];
    companyMasterID = json['companyMasterID'];
    parentDesignation = json['parentDesignation'];
    jobdescription = json['jobdescription'];
    status = json['status'];
    createBy = json['createBy'];
    skillCategory = json['skillCategory']?.cast<String>();
    createdAt = json['createdAt'];
    updatedAt = json['updatedAt'];
  }
}
