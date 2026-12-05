class MasterEditWorkingLocationModel {
  int? status;
  Data? data;

  MasterEditWorkingLocationModel({this.status, this.data});

  MasterEditWorkingLocationModel.fromJson(Map<String, dynamic> json) {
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
  int? workingLocationID;
  String? workingLocationName;
  int? branchMasterID;
  String? workingLocationAddress;
  String? latitude;
  String? longitude;
  String? radius;
  int? cityMasterID;
  int? companyMasterID;
  String? companyMasterCompanyName;

  int? cityMasterCityMasterID;
  int? cityMasterStateMasterID;
  int? cityMasterStateMasterCountryMasterID;

  Data(
      {this.workingLocationID,
      this.workingLocationName,
      this.branchMasterID,
      this.workingLocationAddress,
      this.latitude,
      this.longitude,
      this.radius,
      this.cityMasterID,
      this.companyMasterID,
      this.companyMasterCompanyName,
      this.cityMasterCityMasterID,
      this.cityMasterStateMasterID,
      this.cityMasterStateMasterCountryMasterID});

  Data.fromJson(Map<String, dynamic> json) {
    workingLocationID = json['workingLocationID'];
    workingLocationName = json['workingLocationName'];
    branchMasterID = json['branchMasterID'];
    workingLocationAddress = json['workingLocationAddress'];
    latitude = json['latitude'];
    longitude = json['longitude'];
    radius = json['radius'];
    cityMasterID = json['cityMasterID'];
    companyMasterID = json['companyMasterID'];
    companyMasterCompanyName = json['companyMaster.companyName'];
    cityMasterCityMasterID = json['cityMaster.cityMasterID'];
    cityMasterStateMasterID = json['cityMaster.stateMasterID'];
    cityMasterStateMasterCountryMasterID = json['cityMaster.stateMaster.countryMasterID'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['workingLocationID'] = this.workingLocationID;
    data['workingLocationName'] = this.workingLocationName;
    data['branchMasterID'] = this.branchMasterID;
    data['workingLocationAddress'] = this.workingLocationAddress;
    data['latitude'] = this.latitude;
    data['longitude'] = this.longitude;
    data['radius'] = this.radius;
    data['cityMasterID'] = this.cityMasterID;
    data['companyMasterID'] = this.companyMasterID;

    data['companyMaster.companyName'] = this.companyMasterCompanyName;

    data['cityMaster.cityMasterID'] = this.cityMasterCityMasterID;

    data['cityMaster.stateMasterID'] = this.cityMasterStateMasterID;

    data['cityMaster.stateMaster.countryMasterID'] = this.cityMasterStateMasterCountryMasterID;
    return data;
  }
}
