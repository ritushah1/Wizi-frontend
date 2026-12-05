class Designation_Model {
  int? status;
  List<Data>? data;

  Designation_Model({this.status, this.data});

  Designation_Model.fromJson(Map<String, dynamic> json) {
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
  int? employeeDesignationID;
  int? userMasterID;
  int? designationID;
  String? applicableDate;
  String? endDate;
  int? status;
  Employee? employee;
  Designation? designation;
  String? designationstatus;
  bool? showDelete;
  CreatedByUserDetails? createdByUserDetails;
  String? createdAt;
  String? updatedAt;

  Data(
      {this.employeeDesignationID,
      this.userMasterID,
      this.designationID,
      this.applicableDate,
      this.endDate,
      this.status,
      this.employee,
      this.designation,
      this.createdAt,
      this.updatedAt,
      this.createdByUserDetails,
      this.designationstatus,
      this.showDelete});

  Data.fromJson(Map<String, dynamic> json) {
    employeeDesignationID = json['employeeDesignationID'];
    userMasterID = json['userMasterID'];
    designationID = json['designationID'];
    applicableDate = json['applicableDate'];
    endDate = json['endDate'];
    status = json['status'];
    employee = json['employee'] != null
        ? new Employee.fromJson(json['employee'])
        : null;
    designation = json['designation'] != null
        ? new Designation.fromJson(json['designation'])
        : null;
    designationstatus = json['designationstatus'];
    showDelete = json['showDelete'];
    createdAt = json['createdAt'];
    updatedAt = json['updatedAt'];
    createdByUserDetails = json['createdByUserDetails'] != null
        ? new CreatedByUserDetails.fromJson(json['createdByUserDetails'])
        : null;
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['employeeDesignationID'] = this.employeeDesignationID;
    data['userMasterID'] = this.userMasterID;
    data['designationID'] = this.designationID;
    data['applicableDate'] = this.applicableDate;
    data['endDate'] = this.endDate;
    data['status'] = this.status;
    if (this.employee != null) {
      data['employee'] = this.employee!.toJson();
    }
    if (this.designation != null) {
      data['designation'] = this.designation!.toJson();
    }
    data['designationstatus'] = this.designationstatus;
    data['showDelete'] = this.showDelete;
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

  Employee({
    this.userMasterID,
    this.firstName,
    this.middleName,
    this.lastName,
    this.displayName,
    this.userNumber,
    this.photo,
    this.companyMasterId,
  });

  Employee.fromJson(Map<String, dynamic> json) {
    userMasterID = json['userMasterID'];
    firstName = json['firstName'];
    middleName = json['middleName'];
    lastName = json['lastName'];
    displayName = json['displayName'];
    userNumber = json['userNumber'];
    photo = json['photo'];
    companyMasterId = json['companyMasterId'];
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
    return data;
  }
}

class Designation {
  int? designationId;
  String? designationName;
  int? companyMasterID;
  String? status;
  String? createBy;
  String? updateBy;
  String? createByIp;
  dynamic jobdescription;
  String? updateByIp;
  String? createdAt;
  String? updatedAt;
  CreatedByUserDetails? createdByUserDetails;
  CreatedByUserDetails? updatedByUserDetails;

  Designation(
      {this.designationId,
      this.designationName,
      this.companyMasterID,
      this.status,
      this.createBy,
      this.updateBy,
      this.createByIp,
      this.jobdescription,
      this.updateByIp,
      this.createdAt,
      this.updatedAt,
      this.createdByUserDetails,
      this.updatedByUserDetails});

  Designation.fromJson(Map<String, dynamic> json) {
    designationId = json['designationId'];
    designationName = json['designationName'];
    companyMasterID = json['companyMasterID'];
    status = json['status'];
    jobdescription =
        json['jobdescription'] == null ? "" : json['jobdescription'];
    createBy = json['createBy'];
    updateBy = json['updateBy'];
    createByIp = json['createByIp'];
    updateByIp = json['updateByIp'];
    createdAt = json['createdAt'];
    updatedAt = json['updatedAt'];
    createdByUserDetails = json['createdByUserDetails'] != null
        ? new CreatedByUserDetails.fromJson(json['createdByUserDetails'])
        : null;
    updatedByUserDetails = json['updatedByUserDetails'] != null
        ? new CreatedByUserDetails.fromJson(json['updatedByUserDetails'])
        : null;
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['designationId'] = this.designationId;
    data['designationName'] = this.designationName;
    data['companyMasterID'] = this.companyMasterID;
    data['status'] = this.status;
    data['createBy'] = this.createBy;
    data['jobdescription'] = this.jobdescription;
    data['updateBy'] = this.updateBy;
    data['createByIp'] = this.createByIp;
    data['updateByIp'] = this.updateByIp;
    data['createdAt'] = this.createdAt;
    data['updatedAt'] = this.updatedAt;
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
