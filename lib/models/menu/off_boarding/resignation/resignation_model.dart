class ResignationModel {
  int? status;
  List<Data>? data;

  ResignationModel({this.status, this.data});

  ResignationModel.fromJson(Map<String, dynamic> json) {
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
  int? resignationID;
  int? userMasterID;
  String? employeeComment;
  String? appliedDate;
  String? lastworkingdate;
  String? preferredLWDate;
  String? relievingDate;
  String? attachment;
  int? noticeperiod;
  int? authorizationstatus;
  bool? status;
  String? createBy;
  String? updateBy;
  String? createdAt;
  String? updatedAt;
  String? resigantionReasonID;
  ResigantionReason? resigantionReason;
  Employee? employee;
  List<ResignationAuthorizations>? resignationAuthorizations;
  bool? hasResignTask;

  Data(
      {this.resignationID,
        this.userMasterID,
      this.employeeComment,
        this.appliedDate,
        this.lastworkingdate,
        this.preferredLWDate,
      this.relievingDate,
        this.attachment,
        this.noticeperiod,
        this.authorizationstatus,
        this.status,
        this.createBy,
        this.updateBy,
        this.createdAt,
        this.updatedAt,
      this.resigantionReasonID,
      this.resigantionReason,
      this.employee,
      this.resignationAuthorizations,
      this.hasResignTask});

  Data.fromJson(Map<String, dynamic> json) {
    resignationID = json['resignationID'];
    userMasterID = json['userMasterID'];
    employeeComment = json['employeeComment'];
    appliedDate = json['appliedDate'];
    lastworkingdate = json['lastworkingdate'];
    preferredLWDate = json['preferredLWDate'];
    relievingDate = json['relievingDate'];
    attachment = json['attachment'];
    noticeperiod = json['noticeperiod'];
    authorizationstatus = json['authorizationstatus'];
    status = json['status'];
    createBy = json['createBy'];
    updateBy = json['updateBy'];
    createdAt = json['createdAt'];
    updatedAt = json['updatedAt'];
    resigantionReasonID = json['resigantionReasonID'];
    resigantionReason = json['resigantionReason'] != null
        ? new ResigantionReason.fromJson(json['resigantionReason'])
        : null;
    employee = json['employee'] != null
        ? new Employee.fromJson(json['employee'])
        : null;
    if (json['resignationAuthorizations'] != null) {
      resignationAuthorizations = <ResignationAuthorizations>[];
      json['resignationAuthorizations'].forEach((v) {
        resignationAuthorizations!
            .add(new ResignationAuthorizations.fromJson(v));
      });
    }
    hasResignTask = json['hasResignTask'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['resignationID'] = this.resignationID;
    data['userMasterID'] = this.userMasterID;
    data['employeeComment'] = this.employeeComment;
    data['appliedDate'] = this.appliedDate;
    data['lastworkingdate'] = this.lastworkingdate;
    data['preferredLWDate'] = this.preferredLWDate;
    data['relievingDate'] = this.relievingDate;
    data['attachment'] = this.attachment;
    data['noticeperiod'] = this.noticeperiod;
    data['authorizationstatus'] = this.authorizationstatus;
    data['status'] = this.status;
    data['createBy'] = this.createBy;
    data['updateBy'] = this.updateBy;
    data['createdAt'] = this.createdAt;
    data['updatedAt'] = this.updatedAt;
    data['resigantionReasonID'] = this.resigantionReasonID;
    if (this.resigantionReason != null) {
      data['resigantionReason'] = this.resigantionReason!.toJson();
    }
    if (this.employee != null) {
      data['employee'] = this.employee!.toJson();
    }
    if (this.resignationAuthorizations != null) {
      data['resignationAuthorizations'] =
          this.resignationAuthorizations!.map((v) => v.toJson()).toList();
    }
    data['hasResignTask'] = this.hasResignTask;
    return data;
  }
}

class ResigantionReason {
  String? resigantionReasonID;
  String? reason;

  ResigantionReason({this.resigantionReasonID, this.reason});

  ResigantionReason.fromJson(Map<String, dynamic> json) {
    resigantionReasonID = json['resigantionReasonID'];
    reason = json['reason'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['resigantionReasonID'] = this.resigantionReasonID;
    data['reason'] = this.reason;
    return data;
  }
}

class Employee {
  int? userMasterID;
  String? displayName;
  String? userNumber;
  List<EmployeeJoiningDetails>? employeeJoiningDetails;

  Employee(
      {this.userMasterID,
      this.displayName,
      this.userNumber,
      this.employeeJoiningDetails});

  Employee.fromJson(Map<String, dynamic> json) {
    userMasterID = json['userMasterID'];
    displayName = json['displayName'];
    userNumber = json['userNumber'];
    if (json['employeeJoiningDetails'] != null) {
      employeeJoiningDetails = <EmployeeJoiningDetails>[];
      json['employeeJoiningDetails'].forEach((v) {
        employeeJoiningDetails!.add(new EmployeeJoiningDetails.fromJson(v));
      });
    }
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['userMasterID'] = this.userMasterID;
    data['displayName'] = this.displayName;
    data['userNumber'] = this.userNumber;
    if (this.employeeJoiningDetails != null) {
      data['employeeJoiningDetails'] =
          this.employeeJoiningDetails!.map((v) => v.toJson()).toList();
    }
    return data;
  }
}

class EmployeeJoiningDetails {
  String? employeeCode;

  EmployeeJoiningDetails({this.employeeCode});

  EmployeeJoiningDetails.fromJson(Map<String, dynamic> json) {
    employeeCode = json['employeeCode'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['employeeCode'] = this.employeeCode;
    return data;
  }
}

class ResignationAuthorizations {
  String? authorizationRequestId;
  int? status;
  int? authstatus;
  String? remarks;

  ResignationAuthorizations(
      {this.authorizationRequestId,
      this.status,
      this.authstatus,
      this.remarks});

  ResignationAuthorizations.fromJson(Map<String, dynamic> json) {
    authorizationRequestId = json['AuthorizationRequestId'];
    status = json['status'];
    authstatus = json['authstatus'];
    remarks = json['remarks'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['AuthorizationRequestId'] = this.authorizationRequestId;
    data['status'] = this.status;
    data['authstatus'] = this.authstatus;
    data['remarks'] = this.remarks;
    return data;
  }
}
