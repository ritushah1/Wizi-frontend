class LocationDashboardModel {
  int? status;
  int? totalcount;
  List<Data>? data;

  LocationDashboardModel({this.status, this.totalcount, this.data});

  LocationDashboardModel.fromJson(Map<String, dynamic> json) {
    status = json['status'];
    totalcount = json['totalcount'];
    if (json['data'] != null) {
      data = <Data>[];
      json['data'].forEach((v) {
        data!.add(Data.fromJson(v));
      });
    }
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['status'] = status;
    data['totalcount'] = totalcount;
    if (this.data != null) {
      data['data'] = this.data!.map((v) => v.toJson()).toList();
    }
    return data;
  }
}

class Data {
  String? employeeCode;
  String? employeeName;
  String? number;
  String? branchName;
  String? department;
  String? designation;
  Tracking? tracking;
  String? photo;

  Data({
    this.employeeCode,
    this.employeeName,
    this.number,
    this.branchName,
    this.department,
    this.designation,
    this.tracking,
    this.photo,
  });

  Data.fromJson(Map<String, dynamic> json) {
    employeeCode = json['Employee Code']?.toString();
    employeeName = json['Employee Name']?.toString();
    number = json['Number']?.toString();
    branchName = json['Branch Name']?.toString();
    department = json['Department']?.toString();
    designation = json['Designation']?.toString();
    tracking =
        json['tracking'] != null ? Tracking.fromJson(json['tracking']) : null;
    photo = json['photo']?.toString();
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['Employee Code'] = employeeCode;
    data['Employee Name'] = employeeName;
    data['Number'] = number;
    data['Branch Name'] = branchName;
    data['Department'] = department;
    data['Designation'] = designation;
    if (tracking != null) {
      data['tracking'] = tracking!.toJson();
    }
    data['photo'] = photo;
    return data;
  }
}

class Tracking {
  String? userTrackingID;
  String? userMasterID;
  String? lattitude;
  String? longitude;
  String? address;
  String? trackDatetime;

  Tracking({
    this.userTrackingID,
    this.userMasterID,
    this.lattitude,
    this.longitude,
    this.address,
    this.trackDatetime,
  });

  Tracking.fromJson(Map<String, dynamic> json) {
    userTrackingID = json['UserTrackingID']?.toString();
    userMasterID = json['userMasterID']?.toString();
    lattitude = json['Lattitude']?.toString();
    longitude = json['Longitude']?.toString();
    address = json['Address']?.toString();
    trackDatetime = json['Track_datetime']?.toString();
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['UserTrackingID'] = userTrackingID;
    data['userMasterID'] = userMasterID;
    data['Lattitude'] = lattitude;
    data['Longitude'] = longitude;
    data['Address'] = address;
    data['Track_datetime'] = trackDatetime;
    return data;
  }
}
