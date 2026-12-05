class MasterWorkingLocationModel {
  int? status;
  List<Data>? data;
  int? totalcount;

  MasterWorkingLocationModel({this.status, this.data, this.totalcount});

  MasterWorkingLocationModel.fromJson(Map<String, dynamic> json) {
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
  int? workingLocationID;
  String? workingLocationName;
  int? branchMasterID;
  String? workingLocationAddress;
  String? latitude;
  String? longitude;
  String? radius;
  int? status;
  String? createBy;
  String? createByIp;
  String? createdAt;
  String? updatedAt;
  int? cityMasterID;
  int? companyMasterID;
  int? companyMasterCompanyMasterID;
  String? companyMasterCompanyName;
  String? cityMasterCityName;

  Data(
      {this.workingLocationID,
      this.workingLocationName,
      this.branchMasterID,
      this.workingLocationAddress,
      this.latitude,
      this.longitude,
      this.radius,
      this.status,
      this.createBy,
      this.createByIp,
      this.createdAt,
      this.updatedAt,
      this.cityMasterID,
      this.companyMasterID,
      this.companyMasterCompanyMasterID,
      this.companyMasterCompanyName,
      this.cityMasterCityName});

  Data.fromJson(Map<String, dynamic> json) {
    workingLocationID = json['workingLocationID'];
    workingLocationName = json['workingLocationName'];
    branchMasterID = json['branchMasterID'];
    workingLocationAddress = json['workingLocationAddress'];
    latitude = json['latitude'];
    longitude = json['longitude'];
    radius = json['radius'];
    status = json['status'];
    createBy = json['createBy'];
    createByIp = json['createByIp'];
    createdAt = json['createdAt'];
    updatedAt = json['updatedAt'];
    cityMasterID = json['cityMasterID'];
    companyMasterID = json['companyMasterID'];
    companyMasterCompanyMasterID = json['companyMaster.companyMasterID'];
    companyMasterCompanyName = json['companyMaster.companyName'];
    cityMasterCityName = json['cityMaster.cityName'];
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
    data['status'] = this.status;
    data['createBy'] = this.createBy;
    data['createByIp'] = this.createByIp;
    data['createdAt'] = this.createdAt;
    data['updatedAt'] = this.updatedAt;
    data['cityMasterID'] = this.cityMasterID;
    data['companyMasterID'] = this.companyMasterID;
    data['companyMaster.companyMasterID'] = this.companyMasterCompanyMasterID;
    data['companyMaster.companyName'] = this.companyMasterCompanyName;
    data['cityMaster.cityName'] = this.cityMasterCityName;
    return data;
  }
}
