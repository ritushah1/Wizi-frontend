class ViewDataLateEarlyGoPolicyModel {
  int? status;
  List<Data>? data;

  ViewDataLateEarlyGoPolicyModel({this.status, this.data});

  ViewDataLateEarlyGoPolicyModel.fromJson(Map<String, dynamic> json) {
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
  int? employeeLateEarlyPolicyID;
  String? startDate;
  String? endDate;
  int? status;
  int? userMasterID;
  int? lateEarlyPolicyMasterID;
  Employee? employee;
  LateEarlyPolicy? lateEarlyPolicy;
  String? policystatus;
  int? deleteshow;
  String? createdAt;
  String? updatedAt;
  CreatedByUserDetails? createdByUserDetails;

  Data(
      {this.employeeLateEarlyPolicyID,
      this.startDate,
      this.endDate,
      this.status,
      this.userMasterID,
      this.lateEarlyPolicyMasterID,
      this.employee,
      this.createdAt,
      this.updatedAt,
      this.createdByUserDetails,
      this.lateEarlyPolicy,
      this.policystatus,
      this.deleteshow});

  Data.fromJson(Map<String, dynamic> json) {
    employeeLateEarlyPolicyID = json['employeeLateEarlyPolicyID'];
    startDate = json['startDate'];
    endDate = json['endDate'];
    status = json['status'];
    createdAt = json['createdAt'];
    updatedAt = json['updatedAt'];
    userMasterID = json['userMasterID'];
    lateEarlyPolicyMasterID = json['lateEarlyPolicyMasterID'];
    employee = json['employee'] != null
        ? new Employee.fromJson(json['employee'])
        : null;
    lateEarlyPolicy = json['lateEarlyPolicy'] != null
        ? new LateEarlyPolicy.fromJson(json['lateEarlyPolicy'])
        : null;
    policystatus = json['policystatus'];
    deleteshow = json['deleteshow'];
    createdByUserDetails = json['createdByUserDetails'] != null
        ? new CreatedByUserDetails.fromJson(json['createdByUserDetails'])
        : null;
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['employeeLateEarlyPolicyID'] = this.employeeLateEarlyPolicyID;
    data['startDate'] = this.startDate;
    data['endDate'] = this.endDate;
    data['status'] = this.status;
    data['userMasterID'] = this.userMasterID;
    data['lateEarlyPolicyMasterID'] = this.lateEarlyPolicyMasterID;
    if (this.employee != null) {
      data['employee'] = this.employee!.toJson();
    }
    if (this.lateEarlyPolicy != null) {
      data['lateEarlyPolicy'] = this.lateEarlyPolicy!.toJson();
    }
    data['policystatus'] = this.policystatus;
    data['deleteshow'] = this.deleteshow;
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

  Employee({
    this.userMasterID,
    this.firstName,
    this.middleName,
    this.lastName,
    this.displayName,
    this.userNumber,
  });

  Employee.fromJson(Map<String, dynamic> json) {
    userMasterID = json['userMasterID'];
    firstName = json['firstName'];
    middleName = json['middleName'];
    lastName = json['lastName'];
    displayName = json['displayName'];
    userNumber = json['userNumber'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['userMasterID'] = this.userMasterID;
    data['firstName'] = this.firstName;
    data['middleName'] = this.middleName;
    data['lastName'] = this.lastName;
    data['displayName'] = this.displayName;
    data['userNumber'] = this.userNumber;
    return data;
  }
}

class LateEarlyPolicy {
  int? lateEarlyPolicyMasterID;
  String? lateEarlyPolicyName;
  String? lateEarlyPolicyType;
  String? latedeductionfrom;
  String? latedeductioncycle;
  String? latedeductioncategory;
  String? latenoof;
  String? latemaxminute;
  String? latedeductiontype;
  String? latevalue;
  int? graceInTime;
  String? earlydeductionfrom;
  String? earlydeductioncycle;
  String? earlydeductioncategory;
  String? earlynoof;
  String? earlymaxminute;
  String? earlydeductiontype;
  String? earlyvalue;
  int? status;
  String? createBy;
  String? updateBy;
  String? createByIp;
  String? updateByIp;
  String? createdAt;
  String? updatedAt;
  int? companyMasterID;
  CreatedByUserDetails? createdByUserDetails;
  CreatedByUserDetails? updatedByUserDetails;

  LateEarlyPolicy(
      {this.lateEarlyPolicyMasterID,
      this.lateEarlyPolicyName,
      this.lateEarlyPolicyType,
      this.latedeductionfrom,
      this.latedeductioncycle,
      this.latedeductioncategory,
      this.latenoof,
      this.latemaxminute,
      this.latedeductiontype,
      this.latevalue,
      this.graceInTime,
      this.earlydeductionfrom,
      this.earlydeductioncycle,
      this.earlydeductioncategory,
      this.earlynoof,
      this.earlymaxminute,
      this.earlydeductiontype,
      this.earlyvalue,
      this.status,
      this.createBy,
      this.updateBy,
      this.createByIp,
      this.updateByIp,
      this.createdAt,
      this.updatedAt,
      this.createdByUserDetails,
      this.updatedByUserDetails,
      this.companyMasterID});

  LateEarlyPolicy.fromJson(Map<String, dynamic> json) {
    lateEarlyPolicyMasterID = json['lateEarlyPolicyMasterID'];
    lateEarlyPolicyName = json['lateEarlyPolicyName'];
    lateEarlyPolicyType = json['lateEarlyPolicyType'];
    latedeductionfrom = json['latedeductionfrom'];
    latedeductioncycle = json['latedeductioncycle'];
    latedeductioncategory = json['latedeductioncategory'];
    latenoof = json['latenoof'];
    latemaxminute = json['latemaxminute'];
    latedeductiontype = json['latedeductiontype'];
    latevalue = json['latevalue'];
    graceInTime = json['graceInTime'];
    earlydeductionfrom = json['earlydeductionfrom'];
    earlydeductioncycle = json['earlydeductioncycle'];
    earlydeductioncategory = json['earlydeductioncategory'];
    earlynoof = json['earlynoof'];
    earlymaxminute = json['earlymaxminute'];
    earlydeductiontype = json['earlydeductiontype'];
    earlyvalue = json['earlyvalue'];
    status = json['status'];
    createBy = json['createBy'];
    updateBy = json['updateBy'];
    createByIp = json['createByIp'];
    updateByIp = json['updateByIp'];
    createdAt = json['createdAt'];
    updatedAt = json['updatedAt'];
    companyMasterID = json['companyMasterID'];
    createdByUserDetails = json['createdByUserDetails'] != null
        ? new CreatedByUserDetails.fromJson(json['createdByUserDetails'])
        : null;
    updatedByUserDetails = json['updatedByUserDetails'] != null
        ? new CreatedByUserDetails.fromJson(json['updatedByUserDetails'])
        : null;
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['lateEarlyPolicyMasterID'] = this.lateEarlyPolicyMasterID;
    data['lateEarlyPolicyName'] = this.lateEarlyPolicyName;
    data['lateEarlyPolicyType'] = this.lateEarlyPolicyType;
    data['latedeductionfrom'] = this.latedeductionfrom;
    data['latedeductioncycle'] = this.latedeductioncycle;
    data['latedeductioncategory'] = this.latedeductioncategory;
    data['latenoof'] = this.latenoof;
    data['latemaxminute'] = this.latemaxminute;
    data['latedeductiontype'] = this.latedeductiontype;
    data['latevalue'] = this.latevalue;
    data['graceInTime'] = this.graceInTime;
    data['earlydeductionfrom'] = this.earlydeductionfrom;
    data['earlydeductioncycle'] = this.earlydeductioncycle;
    data['earlydeductioncategory'] = this.earlydeductioncategory;
    data['earlynoof'] = this.earlynoof;
    data['earlymaxminute'] = this.earlymaxminute;
    data['earlydeductiontype'] = this.earlydeductiontype;
    data['earlyvalue'] = this.earlyvalue;
    data['status'] = this.status;
    data['createBy'] = this.createBy;
    data['updateBy'] = this.updateBy;
    data['createByIp'] = this.createByIp;
    data['updateByIp'] = this.updateByIp;
    data['createdAt'] = this.createdAt;
    data['updatedAt'] = this.updatedAt;
    data['companyMasterID'] = this.companyMasterID;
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
