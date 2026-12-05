class CompanyBranchListModel {
  bool isSelected = false;
  int? branchMasterID;
  String? branchName;
  String? branchCode;
  String? branchAddress;
  String? latitude;
  String? longitude;
  int? companyMasterID;
  String? radius;
  // String? createBy;
  // String? updateBy;
  // int? companyMasterID;

  CompanyBranchListModel({
    this.branchMasterID,
    this.branchName,
    this.branchCode,
    this.branchAddress,
    this.latitude,
    this.longitude,
    this.radius,
    this.companyMasterID,
    // this.createBy,
    // this.updateBy,
    // this.companyMasterID,
  });

  CompanyBranchListModel.fromJson(Map<String, dynamic> json) {
    branchMasterID = json['branchMasterID'];
    branchName = json['branchName'];
    branchCode = json['branchCode'];
    branchAddress = json['branchAddress'];

    latitude = json['latitude'] == null || json['latitude'] == "" ? null : json['latitude'];
    longitude = json['longitude'] == null || json['longitude'] == "" ? null : json['longitude'];
    radius = json['radius'];
    companyMasterID = json['companyMasterID'];
    // createBy = json['createBy'];
    // updateBy = json['updateBy'];
    // companyMasterID = json['companyMasterID'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['branchMasterID'] = this.branchMasterID;
    data['branchName'] = this.branchName;
    data['branchCode'] = this.branchCode;
    data['branchAddress'] = this.branchAddress;

    data['latitude'] = this.latitude;
    data['longitude'] = this.longitude;
    data['radius'] = this.radius;
    data['companyMasterID'] = this.companyMasterID;
    // data['createBy'] = this.createBy;
    // data['updateBy'] = this.updateBy;
    // data['companyMasterID'] = this.companyMasterID;

    return data;
  }
}
