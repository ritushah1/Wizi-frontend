class AddWorkingLocationModel {
  int? status;
  List<WorkingData>? data;
  int? totalcount;

  AddWorkingLocationModel({this.status, this.data, this.totalcount});

  AddWorkingLocationModel.fromJson(Map<String, dynamic> json) {
    status = json['status'];
    if (json['data'] != null) {
      data = <WorkingData>[];
      json['data'].forEach((v) {
        data!.add(new WorkingData.fromJson(v));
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

class WorkingData {
  int? workingLocationID;
  String? workingLocationName;
  int? branchMasterID;
  String? workingLocationAddress;
  String? latitude;
  String? longitude;
  String? radius;
  int? status;
  String? createBy;
  String? createdAt;
  String? updatedAt;
  int? cityMasterID;
  int? companyMasterID;
  bool isSelected = false;

  WorkingData({
    this.workingLocationID,
    this.workingLocationName,
    this.branchMasterID,
    this.workingLocationAddress,
    this.latitude,
    this.longitude,
    this.radius,
    this.status,
    this.createBy,
    this.createdAt,
    this.updatedAt,
    this.cityMasterID,
    this.companyMasterID,
  });

  WorkingData.fromJson(Map<String, dynamic> json) {
    workingLocationID = json['workingLocationID'];
    workingLocationName = json['workingLocationName'];
    branchMasterID = json['branchMasterID'];
    workingLocationAddress = json['workingLocationAddress'];
    latitude = json['latitude'];
    longitude = json['longitude'];
    radius = json['radius'];
    status = json['status'];
    createBy = json['createBy'];
    createdAt = json['createdAt'];
    updatedAt = json['updatedAt'];
    cityMasterID = json['cityMasterID'];
    companyMasterID = json['companyMasterID'];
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
    data['createdAt'] = this.createdAt;
    data['updatedAt'] = this.updatedAt;
    data['cityMasterID'] = this.cityMasterID;
    data['companyMasterID'] = this.companyMasterID;
    return data;
  }
}
