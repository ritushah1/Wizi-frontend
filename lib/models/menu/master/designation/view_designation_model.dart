class DesignationListModel {
  int? status;
  List<Data>? data;
  int? totalcount;

  DesignationListModel({this.status, this.data, this.totalcount});

  DesignationListModel.fromJson(Map<String, dynamic> json) {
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
  int? designationId;
  String? designationName;
  String? jobdescription;
  dynamic status;
  String? skillCategory;
  String? companyMasterCompanyName;
  String? companyMasterCompanyWebsite;
  int? parentSingleDesignationDesignationId;
  String? parentSingleDesignationDesignationName;

  Data(
      {this.designationId,
      this.designationName,
      this.jobdescription,
      this.status,
      this.skillCategory,
      this.companyMasterCompanyName,
      this.companyMasterCompanyWebsite,
      this.parentSingleDesignationDesignationId,
      this.parentSingleDesignationDesignationName});

  Data.fromJson(Map<String, dynamic> json) {
    designationId = json['designationId'];
    designationName = json['designationName'];
    jobdescription = json['jobdescription'];
    status = json['status'];
    skillCategory = json['skillCategory'];
    companyMasterCompanyName = json['companyMaster.companyName'];
    companyMasterCompanyWebsite = json['companyMaster.companyWebsite'];
    parentSingleDesignationDesignationId = json['parentSingleDesignation.designationId'];
    parentSingleDesignationDesignationName = json['parentSingleDesignation.designationName'];
  }
}
