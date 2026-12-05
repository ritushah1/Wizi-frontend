class EmpSalaryPolicyModel {
  int? status;
  List<Data>? data;

  EmpSalaryPolicyModel({this.status, this.data});

  EmpSalaryPolicyModel.fromJson(Map<String, dynamic> json) {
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
  int? employeeSalaryPolicyID;
  int? userMasterID;
  int? salaryPolicyID;
  String? startDate;
  String? endDate;
  int? status;
  Employee? employee;
  SalaryPolicy? salaryPolicy;
  String? salarypolicystatus;
  int? deleteshow;
  String? createdAt;
  String? updatedAt;
  CreatedByUserDetails? createdByUserDetails;

  Data(
      {this.employeeSalaryPolicyID,
      this.userMasterID,
      this.salaryPolicyID,
      this.startDate,
      this.endDate,
      this.status,
      this.employee,
      this.salaryPolicy,
      this.salarypolicystatus,
      this.deleteshow,
      this.createdAt,
      this.updatedAt,
      this.createdByUserDetails});

  Data.fromJson(Map<String, dynamic> json) {
    employeeSalaryPolicyID = json['employeeSalaryPolicyID'];
    userMasterID = json['userMasterID'];
    salaryPolicyID = json['salaryPolicyID'];
    startDate = json['startDate'];
    endDate = json['endDate'];
    status = json['status'];
    employee = json['employee'] != null
        ? new Employee.fromJson(json['employee'])
        : null;
    salaryPolicy = json['salaryPolicy'] != null
        ? new SalaryPolicy.fromJson(json['salaryPolicy'])
        : null;
    salarypolicystatus = json['salarypolicystatus'];
    deleteshow = json['deleteshow'];
    createdAt = json['createdAt'];
    updatedAt = json['updatedAt'];
    createdByUserDetails = json['createdByUserDetails'] != null
        ? new CreatedByUserDetails.fromJson(json['createdByUserDetails'])
        : null;
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['employeeSalaryPolicyID'] = this.employeeSalaryPolicyID;
    data['userMasterID'] = this.userMasterID;
    data['salaryPolicyID'] = this.salaryPolicyID;
    data['startDate'] = this.startDate;
    data['endDate'] = this.endDate;
    data['status'] = this.status;
    if (this.employee != null) {
      data['employee'] = this.employee!.toJson();
    }
    if (this.salaryPolicy != null) {
      data['salaryPolicy'] = this.salaryPolicy!.toJson();
    }
    data['salarypolicystatus'] = this.salarypolicystatus;
    data['deleteshow'] = this.deleteshow;
    return data;
  }
}

class Employee {
  int? userMasterID;
  String? displayName;
  String? userNumber;

  Employee({
    this.userMasterID,
    this.displayName,
    this.userNumber,
  });

  Employee.fromJson(Map<String, dynamic> json) {
    userMasterID = json['userMasterID'];
    displayName = json['displayName'];
    userNumber = json['userNumber'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['userMasterID'] = this.userMasterID;
    data['displayName'] = this.displayName;
    data['userNumber'] = this.userNumber;
    return data;
  }
}

class SalaryPolicy {
  int? salaryPolicyID;
  String? salaryPolicyName;
  int? salaryCycleDate;
  int? salaryCalculationDays;
  int? status;
  String? createBy;
  String? salarycalculationBasedon;
  String? createdAt;
  String? updatedAt;
  int? companyMasterID;
  CreatedByUserDetails? createdByUserDetails;
  CreatedByUserDetails? updatedByUserDetails;

  SalaryPolicy(
      {this.salaryPolicyID,
      this.salaryPolicyName,
      this.salaryCycleDate,
      this.salaryCalculationDays,
      this.status,
      this.createBy,
      this.salarycalculationBasedon,
      this.createdAt,
      this.updatedAt,
      this.companyMasterID,
      this.createdByUserDetails,
      this.updatedByUserDetails});

  SalaryPolicy.fromJson(Map<String, dynamic> json) {
    salaryPolicyID = json['salaryPolicyID'];
    salaryPolicyName = json['salaryPolicyName'];
    salaryCycleDate = json['salaryCycleDate'];
    salaryCalculationDays = json['salaryCalculationDays'];
    status = json['status'];
    createBy = json['createBy'];
    salarycalculationBasedon = json['salarycalculationBasedon'];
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
    data['salaryPolicyID'] = this.salaryPolicyID;
    data['salaryPolicyName'] = this.salaryPolicyName;
    data['salaryCycleDate'] = this.salaryCycleDate;
    data['salaryCalculationDays'] = this.salaryCalculationDays;
    data['status'] = this.status;
    data['createBy'] = this.createBy;
    data['salarycalculationBasedon'] = this.salarycalculationBasedon;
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
