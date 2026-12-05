class SkillCategoryByCompanyIdModel {
  int? status;
  List<Data>? data;
  int? totalcount;

  SkillCategoryByCompanyIdModel({this.status, this.data, this.totalcount});

  SkillCategoryByCompanyIdModel.fromJson(Map<String, dynamic> json) {
    status = json['status'];
    if (json['data'] != null) {
      data = <Data>[];
      json['data'].forEach((v) {
        data!.add(Data.fromJson(v));
      });
    }
    totalcount = json['totalcount'];
  }
}

class Data {
  bool isSelected = false;
  int? id;
  String? skillCategory;
  String? displayName;
  int? status;
  int? createBy;
  String? createdAt;
  String? updatedAt;
  int? companyMasterID;

  Data(
      {this.id,
        this.skillCategory,
        this.displayName,
        this.status,
        this.createBy,
        this.createdAt,
        this.updatedAt,
        this.companyMasterID});

  Data.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    skillCategory = json['skillCategory'];
    displayName = json['displayName'];
    status = json['status'];
    createBy = json['createBy'];
    createdAt = json['createdAt'];
    updatedAt = json['updatedAt'];
    companyMasterID = json['companyMasterID'];
  }
}
