class SalaryBasedOnDaysModel {
  int? status;
  String? message;
  SalaryBasedOnDaysData? data;
  HrSalaryField? hrsalaryField;

  SalaryBasedOnDaysModel({this.status, this.message, this.data, this.hrsalaryField});

  SalaryBasedOnDaysModel.fromJson(Map<String, dynamic> json) {
    status = json['status'];
    message = json['message'];
    data = json['data'] != null ? SalaryBasedOnDaysData.fromJson(json['data']) : null;
    hrsalaryField = json['hrsalaryField'] != null ? HrSalaryField.fromJson(json['hrsalaryField']) : null;
  }
}

class SalaryBasedOnDaysData {
  int? id;
  int? gradeStructureID;
  int? salaryFieldID;
  dynamic maxPresentDays;
  dynamic amount;
  dynamic maxPresentDays1;
  dynamic amount1;
  int? status;
  HrSalaryField? hrSalaryField;
  CreatedBy? createdBy;

  SalaryBasedOnDaysData({
    this.id,
    this.gradeStructureID,
    this.salaryFieldID,
    this.maxPresentDays,
    this.amount,
    this.maxPresentDays1,
    this.amount1,
    this.status,
    this.hrSalaryField,
    this.createdBy,
  });

  SalaryBasedOnDaysData.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    gradeStructureID = json['gradeStructureID'];
    salaryFieldID = json['salaryFieldID'];
    maxPresentDays = json['maxPresentDays'];
    amount = json['amount'];
    maxPresentDays1 = json['maxPresentDays1'];
    amount1 = json['amount1'];
    status = json['status'];
    hrSalaryField = json['hrSalaryField'] != null ? HrSalaryField.fromJson(json['hrSalaryField']) : null;
    createdBy = json['createdBy'] != null ? CreatedBy.fromJson(json['createdBy']) : null;
  }
}

class HrSalaryField {
  int? salaryFieldID;
  Payheadmaster? payheadmaster;

  HrSalaryField({this.salaryFieldID, this.payheadmaster});

  HrSalaryField.fromJson(Map<String, dynamic> json) {
    salaryFieldID = json['salaryFieldID'];
    payheadmaster = json['Payheadmaster'] != null ? Payheadmaster.fromJson(json['Payheadmaster']) : null;
  }
}

class Payheadmaster {
  String? payheadName;

  Payheadmaster({this.payheadName});

  Payheadmaster.fromJson(Map<String, dynamic> json) {
    payheadName = json['payheadName'];
  }
}

class CreatedBy {
  String? displayName;

  CreatedBy({this.displayName});

  CreatedBy.fromJson(Map<String, dynamic> json) {
    displayName = json['displayName'];
  }
}
