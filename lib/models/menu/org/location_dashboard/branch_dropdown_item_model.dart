class BranchDropdownItemModel {
  int? branchMasterID;
  String? branchName;
  String? branchCode;
  String? branchAddress;
  String? latitude;
  String? longitude;
  String? radius;
  int? status;
  int? cityMasterID;
  int? companyMasterID;
  bool isSelected = false;

  BranchDropdownItemModel({
    this.branchMasterID,
    this.branchName,
    this.branchCode,
    this.branchAddress,
    this.latitude,
    this.longitude,
    this.radius,
    this.status,
    this.cityMasterID,
    this.companyMasterID,
    this.isSelected = false,
  });

  BranchDropdownItemModel.fromJson(Map<String, dynamic> json) {
    branchMasterID = json['branchMasterID'];
    branchName = json['branchName'];
    branchCode = json['branchCode'];
    branchAddress = json['branchAddress'];
    latitude = json['latitude'];
    longitude = json['longitude'];
    radius = json['radius'];
    status = json['status'];
    cityMasterID = json['cityMasterID'];
    companyMasterID = json['companyMasterID'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['branchMasterID'] = branchMasterID;
    data['branchName'] = branchName;
    data['branchCode'] = branchCode;
    data['branchAddress'] = branchAddress;
    data['latitude'] = latitude;
    data['longitude'] = longitude;
    data['radius'] = radius;
    data['status'] = status;
    data['cityMasterID'] = cityMasterID;
    data['companyMasterID'] = companyMasterID;
    return data;
  }
}
