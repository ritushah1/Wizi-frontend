class ResignationTaskDetailModel {
  int? status;
  List<Data>? data;

  ResignationTaskDetailModel({this.status, this.data});

  ResignationTaskDetailModel.fromJson(Map<String, dynamic> json) {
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
  String? resignTaskAssignID;
  String? resignTaskID;
  String? resignationID;
  String? userMasterID;
  String? remarks;
  String? isApplicable;
  String? isRecovered;
  dynamic amount;
  int? status;
  String? createBy;
  String? updateBy;
  String? createdAt;
  String? updatedAt;
  UserMaster? userMaster;
  ResignTask? resignTask;
  Resignation? resignation;

  Data(
      {this.resignTaskAssignID,
      this.resignTaskID,
      this.resignationID,
      this.userMasterID,
      this.remarks,
      this.isApplicable,
      this.isRecovered,
      this.amount,
      this.status,
      this.createBy,
      this.updateBy,
      this.createdAt,
      this.updatedAt,
      this.userMaster,
      this.resignTask,
      this.resignation});

  Data.fromJson(Map<String, dynamic> json) {
    resignTaskAssignID = json['resignTaskAssignID'];
    resignTaskID = json['resignTaskID'];
    resignationID = json['resignationID'];
    userMasterID = json['userMasterID'];
    remarks = json['remarks'];
    isApplicable = json['isApplicable'];
    isRecovered = json['isRecovered'];
    amount = json['amount'];
    status = json['status'];
    createBy = json['createBy'];
    updateBy = json['updateBy'];
    createdAt = json['createdAt'];
    updatedAt = json['updatedAt'];
    userMaster = json['userMaster'] != null ? new UserMaster.fromJson(json['userMaster']) : null;
    resignTask = json['resignTask'] != null ? new ResignTask.fromJson(json['resignTask']) : null;
    resignation =
        json['resignation'] != null ? new Resignation.fromJson(json['resignation']) : null;
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['resignTaskAssignID'] = this.resignTaskAssignID;
    data['resignTaskID'] = this.resignTaskID;
    data['resignationID'] = this.resignationID;
    data['userMasterID'] = this.userMasterID;
    data['remarks'] = this.remarks;
    data['isApplicable'] = this.isApplicable;
    data['isRecovered'] = this.isRecovered;
    data['amount'] = this.amount;
    data['status'] = this.status;
    data['createBy'] = this.createBy;
    data['updateBy'] = this.updateBy;
    data['createdAt'] = this.createdAt;
    data['updatedAt'] = this.updatedAt;
    if (this.userMaster != null) {
      data['userMaster'] = this.userMaster!.toJson();
    }
    if (this.resignTask != null) {
      data['resignTask'] = this.resignTask!.toJson();
    }
    if (this.resignation != null) {
      data['resignation'] = this.resignation!.toJson();
    }
    return data;
  }
}

class UserMaster {
  int? userMasterID;
  String? displayName;
  String? userNumber;

  UserMaster({this.userMasterID, this.displayName, this.userNumber});

  UserMaster.fromJson(Map<String, dynamic> json) {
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

class ResignTask {
  String? resignTaskID;
  String? resignProcessID;
  String? userMasterID;
  String? description;
  int? status;
  String? updateBy;
  String? createdAt;
  String? updatedAt;

  ResignTask(
      {this.resignTaskID,
      this.resignProcessID,
      this.userMasterID,
      this.description,
      this.status,
      this.updateBy,
      this.createdAt,
      this.updatedAt});

  ResignTask.fromJson(Map<String, dynamic> json) {
    resignTaskID = json['resignTaskID'];
    resignProcessID = json['resignProcessID'];
    userMasterID = json['userMasterID'];
    description = json['description'];
    status = json['status'];
    updateBy = json['updateBy'];
    createdAt = json['createdAt'];
    updatedAt = json['updatedAt'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['resignTaskID'] = this.resignTaskID;
    data['resignProcessID'] = this.resignProcessID;
    data['userMasterID'] = this.userMasterID;
    data['description'] = this.description;
    data['status'] = this.status;
    data['updateBy'] = this.updateBy;
    data['createdAt'] = this.createdAt;
    data['updatedAt'] = this.updatedAt;
    return data;
  }
}

class Resignation {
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
  int? status;
  String? createBy;
  String? updateBy;
  String? createdAt;
  String? updatedAt;
  String? resigantionReasonID;
  UserMaster? employee;

  Resignation(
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
      this.employee});

  Resignation.fromJson(Map<String, dynamic> json) {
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
    employee = json['employee'] != null ? new UserMaster.fromJson(json['employee']) : null;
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
    if (this.employee != null) {
      data['employee'] = this.employee!.toJson();
    }
    return data;
  }
}
