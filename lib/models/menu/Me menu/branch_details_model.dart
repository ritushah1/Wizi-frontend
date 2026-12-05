class BranchDetailsModel {
  int? status;
  Data? data;

  BranchDetailsModel({this.status, this.data});

  BranchDetailsModel.fromJson(Map<String, dynamic> json) {
    status = json['status'];
    data = json['data'] != null ? new Data.fromJson(json['data']) : null;
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['status'] = this.status;
    if (this.data != null) {
      data['data'] = this.data!.toJson();
    }
    return data;
  }
}

class Data {
  int? branchMasterID;
  String? branchName;
  String? branchCode;
  String? branchAddress;
  String? cityMasterCityName;
  String? cityMasterStateMasterStateName;
  String? cityMasterStateMasterCountryMasterCountryName;

  Data({
    this.branchMasterID,
    this.branchName,
    this.branchCode,
    this.branchAddress,
    this.cityMasterCityName,
    this.cityMasterStateMasterStateName,
    this.cityMasterStateMasterCountryMasterCountryName,
  });

  Data.fromJson(Map<String, dynamic> json) {
    branchMasterID = json['branchMasterID'];
    branchName = json['branchName'];
    branchCode = json['branchCode'];
    branchAddress = json['branchAddress'];
    cityMasterCityName = json['cityMaster.cityName'];
    cityMasterStateMasterStateName = json['cityMaster.stateMaster.stateName'];
    cityMasterStateMasterCountryMasterCountryName =
        json['cityMaster.stateMaster.countryMaster.countryName'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['branchMasterID'] = this.branchMasterID;
    data['branchName'] = this.branchName;
    data['branchCode'] = this.branchCode;
    data['branchAddress'] = this.branchAddress;
    data['cityMaster.cityName'] = this.cityMasterCityName;
    data['cityMaster.stateMaster.stateName'] = this.cityMasterStateMasterStateName;
    data['cityMaster.stateMaster.countryMaster.countryName'] =
        this.cityMasterStateMasterCountryMasterCountryName;
    return data;
  }
}
