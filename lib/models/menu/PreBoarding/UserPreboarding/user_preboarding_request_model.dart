class UserPreboardingRequestModel {
  int? status;
  List<Data>? data;
  int? totalcount;

  UserPreboardingRequestModel({this.status, this.data, this.totalcount});

  UserPreboardingRequestModel.fromJson(Map<String, dynamic> json) {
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
  int? preboardingRequestID;
  int? preboardingID;
  String? requeststatus;
  String? createdAt;
  String? interViewDate;
  String? interViewTime;
  Preboarding? preboarding;

  Data({
    this.preboardingRequestID,
    this.preboardingID,
    this.requeststatus,
    this.createdAt,
    this.interViewDate,
    this.interViewTime,
    this.preboarding,
  });

  Data.fromJson(Map<String, dynamic> json) {
    preboardingRequestID = json['preboardingRequestID'];
    preboardingID = json['preboardingID'];
    requeststatus = json['requeststatus'];
    createdAt = json['createdAt'];
    interViewDate = json['interViewDate'];
    interViewTime = json['interViewTime'];
    preboarding =
        json['preboarding'] != null ? new Preboarding.fromJson(json['preboarding']) : null;
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['preboardingRequestID'] = this.preboardingRequestID;
    data['preboardingID'] = this.preboardingID;
    data['requeststatus'] = this.requeststatus;
    data['createdAt'] = this.createdAt;
    data['interViewDate'] = this.interViewDate;
    data['interViewTime'] = this.interViewTime;
    if (this.preboarding != null) {
      data['preboarding'] = this.preboarding!.toJson();
    }
    return data;
  }
}

class Preboarding {
  String? firstName;
  String? middleName;
  String? lastName;
  String? userNumber;
  String? dob;
  int? designationID;
  String? preboardingstatus;
  String? email;
  String? address;
  int? companyMasterID;
  dynamic branchMasterID;
  int? preboardingMasterID;

  String? userNumberCountryMasterID;
  String? employeeType;
  String? nationality;
  CompanyMaster? companyMaster;
  BranchMaster? branchMaster;
  Designation? designation;
  CountryMaster? countryMaster;

  Preboarding(
      {this.firstName,
      this.middleName,
      this.lastName,
      this.userNumber,
      this.dob,
      this.designationID,
      this.preboardingstatus,
      this.email,
      this.address,
      this.userNumberCountryMasterID,
      this.employeeType,
      this.nationality,
      this.companyMasterID,
      this.branchMasterID,
      this.preboardingMasterID,
      this.companyMaster,
      this.branchMaster,
      this.designation,
      this.countryMaster});

  Preboarding.fromJson(Map<String, dynamic> json) {
    firstName = json['firstName'];
    middleName = json['middleName'] == null ? '' : json['middleName'];
    lastName = json['lastName'];
    userNumber = json['userNumber'];
    dob = json['dob'];
    designationID = json['designationID'];
    preboardingstatus = json['preboardingstatus'];
    companyMasterID = json['companyMasterID'];
    branchMasterID = json['branchMasterID'];
    preboardingMasterID = json['preboardingMasterID'];
    email = json['email'];
    address = json['address'];
    userNumberCountryMasterID = json['userNumberCountryMasterID'];
    employeeType = json['employeeType'];
    nationality = json['nationality'];
    companyMaster =
        json['companyMaster'] != null ? new CompanyMaster.fromJson(json['companyMaster']) : null;
    branchMaster =
        json['branchMaster'] != null ? new BranchMaster.fromJson(json['branchMaster']) : null;
    designation =
        json['designation'] != null ? new Designation.fromJson(json['designation']) : null;
    countryMaster =
        json['countryMaster'] != null ? new CountryMaster.fromJson(json['countryMaster']) : null;
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['firstName'] = this.firstName;
    data['middleName'] = this.middleName;
    data['lastName'] = this.lastName;
    data['userNumber'] = this.userNumber;
    data['dob'] = this.dob;
    data['designationID'] = this.designationID;
    data['preboardingstatus'] = this.preboardingstatus;
    data['userNumberCountryMasterID'] = this.userNumberCountryMasterID;
    data['employeeType'] = this.employeeType;
    data['nationality'] = this.nationality;
    data['companyMasterID'] = this.companyMasterID;
    data['branchMasterID'] = this.branchMasterID;
    data['preboardingMasterID'] = this.preboardingMasterID;
    data['email'] = this.email;
    data['address'] = this.address;
    if (this.companyMaster != null) {
      data['companyMaster'] = this.companyMaster!.toJson();
    }
    if (this.branchMaster != null) {
      data['branchMaster'] = this.branchMaster!.toJson();
    }
    if (this.designation != null) {
      data['designation'] = this.designation!.toJson();
    }
    if (this.countryMaster != null) {
      data['countryMaster'] = this.countryMaster!.toJson();
    }
    return data;
  }
}

class CompanyMaster {
  String? companyName;

  CompanyMaster({
    this.companyName,
  });

  CompanyMaster.fromJson(Map<String, dynamic> json) {
    companyName = json['companyName'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();

    data['companyName'] = this.companyName;

    return data;
  }
}

class BranchMaster {
  String? branchName;

  BranchMaster({this.branchName});

  BranchMaster.fromJson(Map<String, dynamic> json) {
    branchName = json['branchName'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['branchName'] = this.branchName;
    return data;
  }
}

class Designation {
  String? designationName;

  Designation({this.designationName});

  Designation.fromJson(Map<String, dynamic> json) {
    designationName = json['designationName'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['designationName'] = this.designationName;
    return data;
  }
}

class CountryMaster {
  String? countryName;
  String? countryCode;

  CountryMaster({this.countryName, this.countryCode});

  CountryMaster.fromJson(Map<String, dynamic> json) {
    countryName = json['countryName'];
    countryCode = json['countryCode'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['countryName'] = this.countryName;
    data['countryCode'] = this.countryCode;
    return data;
  }
}

class UserMaster {
  int? userMasterID;
  String? displayName;

  UserMaster({this.userMasterID, this.displayName});

  UserMaster.fromJson(Map<String, dynamic> json) {
    userMasterID = json['userMasterID'];
    displayName = json['displayName'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['userMasterID'] = this.userMasterID;
    data['displayName'] = this.displayName;
    return data;
  }
}
