class WorkingLocationModel {
  int? status;
  List<Data>? data;

  WorkingLocationModel({this.status, this.data});

  WorkingLocationModel.fromJson(Map<String, dynamic> json) {
    status = json['status'];
    if (json['data'] != null) {
      data = <Data>[];
      json['data'].forEach((v) {
        data!.add(new Data.fromJson(v));
      });
    }
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['status'] = this.status;
    if (this.data != null) {
      data['data'] = this.data!.map((v) => v.toJson()).toList();
    }
    return data;
  }
}

class Data {
  int? employeeWorkingLocationID;
  int? userMasterID;
  List<int>? workingLocationIDs;
  String? startDate;
  String? endDate;
  int? status;
  String? createBy;
  String? createdAt;
  String? updatedAt;
  String? workinglocationstatus;
  bool? showDelete;
  Workinglocation? workinglocation;
  CreatedByUserDetails? createdByUserDetails;

  Data(
      {this.employeeWorkingLocationID,
      this.userMasterID,
      this.workingLocationIDs,
      this.startDate,
      this.endDate,
      this.status,
      this.createBy,
      this.createdAt,
      this.updatedAt,
      this.workinglocationstatus,
      this.createdByUserDetails,
      this.showDelete,
      this.workinglocation});

  Data.fromJson(Map<String, dynamic> json) {
    employeeWorkingLocationID = json['employeeWorkingLocationID'];
    userMasterID = json['userMasterID'];
    workingLocationIDs = json['workingLocationIDs']?.cast<int>();
    startDate = json['startDate'];
    endDate = json['endDate'];
    status = json['status'];
    createBy = json['createBy'];
    createdAt = json['createdAt'];
    updatedAt = json['updatedAt'];
    workinglocationstatus = json['workinglocationstatus'];
    showDelete = json['showDelete'];
    workinglocation = json['workinglocation'] != null
        ? new Workinglocation.fromJson(json['workinglocation'])
        : null;
    createdByUserDetails = json['createdByUserDetails'] != null
        ? new CreatedByUserDetails.fromJson(json['createdByUserDetails'])
        : null;
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['employeeWorkingLocationID'] = this.employeeWorkingLocationID;
    data['userMasterID'] = this.userMasterID;
    data['workingLocationIDs'] = this.workingLocationIDs;
    data['startDate'] = this.startDate;
    data['endDate'] = this.endDate;
    data['status'] = this.status;
    data['createBy'] = this.createBy;
    data['createdAt'] = this.createdAt;
    data['updatedAt'] = this.updatedAt;
    data['workinglocationstatus'] = this.workinglocationstatus;
    data['showDelete'] = this.showDelete;

    if (this.workinglocation != null) {
      data['workinglocation'] = this.workinglocation!.toJson();
    }
    return data;
  }
}

class Workinglocation {
  List<String>? workingLocationName;

  Workinglocation({this.workingLocationName});

  Workinglocation.fromJson(Map<String, dynamic> json) {
    workingLocationName = json['workingLocationName']?.cast<String>();
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['workingLocationName'] = this.workingLocationName;
    return data;
  }
}

class CreatedByUserDetails {
  int? userMasterID;
  String? firstName;
  String? lastName;
  String? displayName;
  String? companyMasterId;
  String? email;
  String? userNumber;
  String? photo;

  CreatedByUserDetails(
      {this.userMasterID,
      this.firstName,
      this.lastName,
      this.displayName,
      this.companyMasterId,
      this.email,
      this.userNumber,
      this.photo});

  CreatedByUserDetails.fromJson(Map<String, dynamic> json) {
    userMasterID = json['userMasterID'];
    firstName = json['firstName'];
    lastName = json['lastName'];
    displayName = json['displayName'];
    companyMasterId = json['companyMasterId'];
    email = json['email'];
    userNumber = json['userNumber'];
    photo = json['photo'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['userMasterID'] = this.userMasterID;
    data['firstName'] = this.firstName;
    data['lastName'] = this.lastName;
    data['displayName'] = this.displayName;
    data['companyMasterId'] = this.companyMasterId;
    data['email'] = this.email;
    data['userNumber'] = this.userNumber;
    data['photo'] = this.photo;
    return data;
  }
}
