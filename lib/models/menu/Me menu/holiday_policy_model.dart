class HolidayPolicyModel {
  int? status;
  List<Data>? data;

  HolidayPolicyModel({this.status, this.data});

  HolidayPolicyModel.fromJson(Map<String, dynamic> json) {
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
  int? employeeholidayPolicyID;
  int? userMasterID;
  int? holidayPolicyID;
  String? applicableDate;
  String? endDate;
  int? status;
  Employee? employee;
  HolidayPolicy? holidayPolicy;
  String? holidaypolicystatus;

  Data(
      {this.employeeholidayPolicyID,
      this.userMasterID,
      this.holidayPolicyID,
      this.applicableDate,
      this.endDate,
      this.status,
      this.employee,
      this.holidayPolicy,
      this.holidaypolicystatus});

  Data.fromJson(Map<String, dynamic> json) {
    employeeholidayPolicyID = json['employeeholidayPolicyID'];
    userMasterID = json['userMasterID'];
    holidayPolicyID = json['holidayPolicyID'];
    applicableDate = json['applicableDate'];
    endDate = json['endDate'];
    status = json['status'];
    employee = json['employee'] != null ? new Employee.fromJson(json['employee']) : null;
    holidayPolicy =
        json['HolidayPolicy'] != null ? new HolidayPolicy.fromJson(json['HolidayPolicy']) : null;
    holidaypolicystatus = json['holidaypolicystatus'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['employeeholidayPolicyID'] = this.employeeholidayPolicyID;
    data['userMasterID'] = this.userMasterID;
    data['holidayPolicyID'] = this.holidayPolicyID;
    data['applicableDate'] = this.applicableDate;
    data['endDate'] = this.endDate;
    data['status'] = this.status;
    if (this.employee != null) {
      data['employee'] = this.employee!.toJson();
    }
    if (this.holidayPolicy != null) {
      data['HolidayPolicy'] = this.holidayPolicy!.toJson();
    }
    data['holidaypolicystatus'] = this.holidaypolicystatus;
    return data;
  }
}

class Employee {
  int? userMasterID;
  String? firstName;
  String? middleName;
  String? lastName;
  String? displayName;
  String? userNumber;
  String? photo;
  String? companyMasterId;
  int? status;

  Employee(
      {this.userMasterID,
      this.firstName,
      this.middleName,
      this.lastName,
      this.displayName,
      this.userNumber,
      this.photo,
      this.companyMasterId,
      this.status});

  Employee.fromJson(Map<String, dynamic> json) {
    userMasterID = json['userMasterID'];
    firstName = json['firstName'];
    middleName = json['middleName'];
    lastName = json['lastName'];
    displayName = json['displayName'];
    userNumber = json['userNumber'];
    photo = json['photo'];
    companyMasterId = json['companyMasterId'];
    status = json['status'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['userMasterID'] = this.userMasterID;
    data['firstName'] = this.firstName;
    data['middleName'] = this.middleName;
    data['lastName'] = this.lastName;
    data['displayName'] = this.displayName;
    data['userNumber'] = this.userNumber;
    data['photo'] = this.photo;
    data['companyMasterId'] = this.companyMasterId;
    data['status'] = this.status;
    return data;
  }
}

class HolidayPolicy {
  int? holidayPolicyID;
  String? holidayPolicyName;
  String? holidayYear;
  int? companyMasterID;
  String? status;

  HolidayPolicy(
      {this.holidayPolicyID,
      this.holidayPolicyName,
      this.holidayYear,
      this.companyMasterID,
      this.status});

  HolidayPolicy.fromJson(Map<String, dynamic> json) {
    holidayPolicyID = json['holidayPolicyID'];
    holidayPolicyName = json['holidayPolicyName'];
    holidayYear = json['holidayYear'];
    companyMasterID = json['companyMasterID'];
    status = json['status'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['holidayPolicyID'] = this.holidayPolicyID;
    data['holidayPolicyName'] = this.holidayPolicyName;
    data['holidayYear'] = this.holidayYear;
    data['companyMasterID'] = this.companyMasterID;
    data['status'] = this.status;
    return data;
  }
}
