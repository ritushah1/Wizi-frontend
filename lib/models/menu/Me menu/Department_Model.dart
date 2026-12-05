class Department_Model {
  int? status;
  List<Data>? data;

  Department_Model({this.status, this.data});

  Department_Model.fromJson(Map<String, dynamic> json) {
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
  int? employeeDepartmentID;
  int? userMasterID;
  int? departmentID;
  String? applicableDate;
  String? endDate;
  int? status;
  Employee? employee;
  String? createdAt;
  String? updatedAt;
  CreatedByUserDetails? createdByUserDetails;
  Department? department;
  String? departmentstatus;
  bool? showDelete;

  Data(
      {this.employeeDepartmentID,
      this.userMasterID,
      this.departmentID,
      this.applicableDate,
      this.endDate,
      this.status,
      this.employee,
      this.department,
      this.departmentstatus,
      this.createdAt,
      this.updatedAt,
      this.createdByUserDetails,
      this.showDelete});

  Data.fromJson(Map<String, dynamic> json) {
    employeeDepartmentID = json['employeeDepartmentID'];
    userMasterID = json['userMasterID'];
    departmentID = json['departmentID'];
    applicableDate = json['applicableDate'];
    endDate = json['endDate'];
    status = json['status'];
    createdAt = json['createdAt'];
    updatedAt = json['updatedAt'];
    createdByUserDetails = json['createdByUserDetails'] != null
        ? new CreatedByUserDetails.fromJson(json['createdByUserDetails'])
        : null;
    employee = json['employee'] != null
        ? new Employee.fromJson(json['employee'])
        : null;
    department = json['department'] != null
        ? new Department.fromJson(json['department'])
        : null;
    departmentstatus = json['departmentstatus'];
    showDelete = json['showDelete'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['employeeDepartmentID'] = this.employeeDepartmentID;
    data['userMasterID'] = this.userMasterID;
    data['departmentID'] = this.departmentID;
    data['applicableDate'] = this.applicableDate;
    data['endDate'] = this.endDate;
    data['status'] = this.status;
    if (this.employee != null) {
      data['employee'] = this.employee!.toJson();
    }
    if (this.department != null) {
      data['department'] = this.department!.toJson();
    }
    data['departmentstatus'] = this.departmentstatus;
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
  int? status;

  Employee({
    this.userMasterID,
    this.firstName,
    this.middleName,
    this.lastName,
    this.displayName,
    this.userNumber,
    this.photo,
    this.companyMasterId,
    this.status,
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

class Department {
  int? departmentId;
  String? departmentName;
  int? companyMasterID;
  String? status;
  dynamic authorizationStatus;
  String? createdAt;
  String? updatedAt;
  CreatedByUserDetails? createdByUserDetails;
  CreatedByUserDetails? updatedByUserDetails;

  Department(
      {this.departmentId,
      this.departmentName,
      this.companyMasterID,
      this.status,
      this.authorizationStatus,
      this.createdAt,
      this.updatedAt,
      this.createdByUserDetails,
      this.updatedByUserDetails});

  Department.fromJson(Map<String, dynamic> json) {
    departmentId = json['departmentId'];
    departmentName = json['departmentName'];
    companyMasterID = json['companyMasterID'];
    status = json['status'];
    authorizationStatus = json['authorizationStatus'];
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
    data['departmentId'] = this.departmentId;
    data['departmentName'] = this.departmentName;
    data['companyMasterID'] = this.companyMasterID;
    data['status'] = this.status;
    data['authorizationStatus'] = this.authorizationStatus;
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
