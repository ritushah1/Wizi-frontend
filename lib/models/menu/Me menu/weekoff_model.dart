class WeekoffModel {
  int? status;
  List<Data>? data;

  WeekoffModel({this.status, this.data});

  WeekoffModel.fromJson(Map<String, dynamic> json) {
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
  int? employeeWeekOffID;
  int? userMasterID;
  int? weekOffPolicyID;
  String? applicableDate;
  String? endDate;
  int? status;
  String? createdAt;
  String? updatedAt;
  CreatedByUserDetails? createdByUserDetails;
  Weekoff? weekoff;
  String? weekoffpolicystatus;

  Data(
      {this.employeeWeekOffID,
      this.userMasterID,
      this.weekOffPolicyID,
      this.applicableDate,
      this.endDate,
      this.status,
      this.createdAt,
      this.updatedAt,
      this.createdByUserDetails,
      this.weekoff,
      this.weekoffpolicystatus});

  Data.fromJson(Map<String, dynamic> json) {
    employeeWeekOffID = json['employeeWeekOffID'];
    userMasterID = json['userMasterID'];
    weekOffPolicyID = json['weekOffPolicyID'];
    applicableDate = json['applicableDate'];
    endDate = json['endDate'];
    status = json['status'];
    createdAt = json['createdAt'];
    updatedAt = json['updatedAt'];
    createdByUserDetails = json['createdByUserDetails'] != null
        ? new CreatedByUserDetails.fromJson(json['createdByUserDetails'])
        : null;
    weekoff =
        json['weekoff'] != null ? new Weekoff.fromJson(json['weekoff']) : null;
    weekoffpolicystatus = json['weekoffpolicystatus'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['employeeWeekOffID'] = this.employeeWeekOffID;
    data['userMasterID'] = this.userMasterID;
    data['weekOffPolicyID'] = this.weekOffPolicyID;
    data['applicableDate'] = this.applicableDate;
    data['endDate'] = this.endDate;
    data['status'] = this.status;
    data['createdAt'] = this.createdAt;
    data['updatedAt'] = this.updatedAt;
    if (this.weekoff != null) {
      data['weekoff'] = this.weekoff!.toJson();
    }
    if (this.createdByUserDetails != null) {
      data['createdByUserDetails'] = this.createdByUserDetails!.toJson();
    }
    data['weekoffpolicystatus'] = this.weekoffpolicystatus;
    return data;
  }
}

class Weekoff {
  int? weekOffPolicyID;
  String? weekOffPolicyName;
  String? description;
  int? companyMasterID;
  String? status;

  Weekoff(
      {this.weekOffPolicyID,
      this.weekOffPolicyName,
      this.description,
      this.companyMasterID,
      this.status});

  Weekoff.fromJson(Map<String, dynamic> json) {
    weekOffPolicyID = json['weekOffPolicyID'];
    weekOffPolicyName = json['weekOffPolicyName'];
    description = json['description'];
    companyMasterID = json['companyMasterID'];
    status = json['status'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['weekOffPolicyID'] = this.weekOffPolicyID;
    data['weekOffPolicyName'] = this.weekOffPolicyName;
    data['description'] = this.description;
    data['companyMasterID'] = this.companyMasterID;
    data['status'] = this.status;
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
