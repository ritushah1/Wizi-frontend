class PenaltyListModel {
  int? status;
  List<PenaltyListData>? data;
  int? totalcount;

  PenaltyListModel({this.status, this.data, this.totalcount});

  PenaltyListModel.fromJson(Map<String, dynamic> json) {
    status = json['status'];
    if (json['data'] != null) {
      data = <PenaltyListData>[];
      json['data'].forEach((v) {
        data!.add(new PenaltyListData.fromJson(v));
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

class PenaltyListData {
  int? employeePenaltyID;
  int? userMasterID;
  int? penaltyID;
  String? penaltyDate;
  String? penaltyAmount;
  String? description;
  int? status;
  String? refrenceId;
  String? tableName;
  Employee? employee;
  Penalty? penalty;
  String? attachment;

  PenaltyListData(
      {this.employeePenaltyID,
      this.userMasterID,
      this.penaltyID,
      this.penaltyDate,
      this.penaltyAmount,
      this.description,
      this.status,
      this.refrenceId,
      this.tableName,
      this.employee,
      this.attachment,
      this.penalty});

  PenaltyListData.fromJson(Map<String, dynamic> json) {
    employeePenaltyID = json['employeePenaltyID'];
    userMasterID = json['userMasterID'];
    penaltyID = json['penaltyID'];
    penaltyDate = json['penaltyDate'];
    penaltyAmount = json['penaltyAmount'];
    description = json['description'];
    status = json['status'];
    refrenceId = json['RefrenceId'];
    tableName = json['TableName'];
    attachment = json['attachment'];
    employee = json['employee'] != null ? new Employee.fromJson(json['employee']) : null;
    penalty = json['penalty'] != null ? new Penalty.fromJson(json['penalty']) : null;
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['employeePenaltyID'] = this.employeePenaltyID;
    data['userMasterID'] = this.userMasterID;
    data['penaltyID'] = this.penaltyID;
    data['penaltyDate'] = this.penaltyDate;
    data['penaltyAmount'] = this.penaltyAmount;
    data['description'] = this.description;
    data['status'] = this.status;
    data['RefrenceId'] = this.refrenceId;
    data['attachment'] = this.attachment;
    data['TableName'] = this.tableName;
    if (this.employee != null) {
      data['employee'] = this.employee!.toJson();
    }
    if (this.penalty != null) {
      data['penalty'] = this.penalty!.toJson();
    }
    return data;
  }
}

class Employee {
  int? userMasterID;
  String? displayName;

  Employee({this.userMasterID, this.displayName});

  Employee.fromJson(Map<String, dynamic> json) {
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

class Penalty {
  int? penaltyID;
  String? penaltyName;
  dynamic penaltyAmount;
  bool? deductionFromSalary;

  Penalty({this.penaltyID, this.penaltyName, this.penaltyAmount, this.deductionFromSalary});

  Penalty.fromJson(Map<String, dynamic> json) {
    penaltyID = json['penaltyID'];
    penaltyName = json['penaltyName'];
    penaltyAmount = json['penaltyAmount'];
    deductionFromSalary = json['deductionFromSalary'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['penaltyID'] = this.penaltyID;
    data['penaltyName'] = this.penaltyName;
    data['penaltyAmount'] = this.penaltyAmount;
    data['deductionFromSalary'] = this.deductionFromSalary;
    return data;
  }
}
