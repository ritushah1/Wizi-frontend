class PreBoardingFormModel {
  int? status;
  List<Data>? data;
  int? totalcount;

  PreBoardingFormModel({this.status, this.data, this.totalcount});

  PreBoardingFormModel.fromJson(Map<String, dynamic> json) {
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
  int? preboardingMasterID;
  String? preboardingMasterName;
  String? preboardingMasterDescription;
  String? jobDescription;
  String? status;
  String? createBy;
  String? updateBy;
  String? createByIp;
  String? updateByIp;
  String? createdAt;
  String? updatedAt;
  int? companyMasterID;
  String? companyMasterCompanyName;
  bool? deleteShow;

  Data(
      {this.preboardingMasterID,
      this.preboardingMasterName,
      this.preboardingMasterDescription,
      this.jobDescription,
      this.status,
      this.createBy,
      this.updateBy,
      this.createByIp,
      this.updateByIp,
      this.createdAt,
      this.updatedAt,
      this.companyMasterID,
      this.companyMasterCompanyName,
      this.deleteShow});

  Data.fromJson(Map<String, dynamic> json) {
    preboardingMasterID = json['preboardingMasterID'];
    preboardingMasterName = json['preboardingMasterName'];
    preboardingMasterDescription = json['preboardingMasterDescription'];
    jobDescription = json['jobDescription'];
    status = json['status'];
    createBy = json['createBy'];
    updateBy = json['updateBy'];
    createByIp = json['createByIp'];
    updateByIp = json['updateByIp'];
    createdAt = json['createdAt'];
    updatedAt = json['updatedAt'];
    companyMasterID = json['companyMasterID'];
    companyMasterCompanyName = json['companyMaster.companyName'];
    deleteShow = json['deleteShow'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['preboardingMasterID'] = this.preboardingMasterID;
    data['preboardingMasterName'] = this.preboardingMasterName;
    data['preboardingMasterDescription'] = this.preboardingMasterDescription;
    data['jobDescription'] = this.jobDescription;
    data['status'] = this.status;
    data['createBy'] = this.createBy;
    data['updateBy'] = this.updateBy;
    data['createByIp'] = this.createByIp;
    data['updateByIp'] = this.updateByIp;
    data['createdAt'] = this.createdAt;
    data['updatedAt'] = this.updatedAt;
    data['companyMasterID'] = this.companyMasterID;
    data['companyMaster.companyName'] = this.companyMasterCompanyName;
    data['deleteShow'] = this.deleteShow;
    return data;
  }
}
