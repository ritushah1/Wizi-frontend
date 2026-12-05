class ResignationTaskModel {
  int? status;
  List<Data>? data;
  int? totalcount;

  ResignationTaskModel({this.status, this.data, this.totalcount});

  ResignationTaskModel.fromJson(Map<String, dynamic> json) {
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
  String? resignTaskAssignID;
  String? resignTaskID;
  String? resignationID;
  String? userMasterID;
  dynamic remarks;
  int? status;
  String? createBy;
  dynamic updateBy;
  String? createByIp;
  dynamic updateByIp;
  String? createdAt;
  String? updatedAt;
  Resignation? resignation;
  ResignTask? resignTask;

  Data(
      {this.resignTaskAssignID,
        this.resignTaskID,
        this.resignationID,
        this.userMasterID,
        this.remarks,
        this.status,
        this.createBy,
        this.updateBy,
        this.createByIp,
        this.updateByIp,
        this.createdAt,
        this.updatedAt,
        this.resignation,
        this.resignTask});

  Data.fromJson(Map<String, dynamic> json) {
    resignTaskAssignID = json['resignTaskAssignID'];
    resignTaskID = json['resignTaskID'];
    resignationID = json['resignationID'];
    userMasterID = json['userMasterID'];
    remarks = json['remarks'];
    status = json['status'];
    createBy = json['createBy'];
    updateBy = json['updateBy'];
    createByIp = json['createByIp'];
    updateByIp = json['updateByIp'];
    createdAt = json['createdAt'];
    updatedAt = json['updatedAt'];
    resignation = json['resignation'] != null
        ? new Resignation.fromJson(json['resignation'])
        : null;
    resignTask = json['resignTask'] != null
        ? new ResignTask.fromJson(json['resignTask'])
        : null;
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['resignTaskAssignID'] = this.resignTaskAssignID;
    data['resignTaskID'] = this.resignTaskID;
    data['resignationID'] = this.resignationID;
    data['userMasterID'] = this.userMasterID;
    data['remarks'] = this.remarks;
    data['status'] = this.status;
    data['createBy'] = this.createBy;
    data['updateBy'] = this.updateBy;
    data['createByIp'] = this.createByIp;
    data['updateByIp'] = this.updateByIp;
    data['createdAt'] = this.createdAt;
    data['updatedAt'] = this.updatedAt;
    if (this.resignation != null) {
      data['resignation'] = this.resignation!.toJson();
    }
    if (this.resignTask != null) {
      data['resignTask'] = this.resignTask!.toJson();
    }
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
  dynamic updateBy;
  String? createByIp;
  dynamic updateByIp;
  String? createdAt;
  String? updatedAt;
  Employee? employee;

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
        this.createByIp,
        this.updateByIp,
        this.createdAt,
        this.updatedAt,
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
    createByIp = json['createByIp'];
    updateByIp = json['updateByIp'];
    createdAt = json['createdAt'];
    updatedAt = json['updatedAt'];
    employee = json['employee'] != null
        ? new Employee.fromJson(json['employee'])
        : null;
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
    data['createByIp'] = this.createByIp;
    data['updateByIp'] = this.updateByIp;
    data['createdAt'] = this.createdAt;
    data['updatedAt'] = this.updatedAt;
    if (this.employee != null) {
      data['employee'] = this.employee!.toJson();
    }
    return data;
  }
}

class Employee {
  int? userMasterID;
  String? firstName;
  dynamic middleName;
  String? lastName;
  String? displayName;
  String? userNumber;
  String? photo;
  String? companyMasterId;

  Employee(
      {this.userMasterID,
        this.firstName,
        this.middleName,
        this.lastName,
        this.displayName,
        this.userNumber,
        this.photo,
        this.companyMasterId,});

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

class ResignTask {
  String? resignTaskID;
  String? resignProcessID;
  String? userMasterID;
  String? description;
  String? isMandatory;
  String? attachment;
  int? status;
  String? createBy;
  dynamic updateBy;
  String? createByIp;
  dynamic updateByIp;
  String? createdAt;
  String? updatedAt;

  ResignTask(
      {this.resignTaskID,
        this.resignProcessID,
        this.userMasterID,
        this.description,
        this.isMandatory,
        this.attachment,
        this.status,
        this.createBy,
        this.updateBy,
        this.createByIp,
        this.updateByIp,
        this.createdAt,
        this.updatedAt});

  ResignTask.fromJson(Map<String, dynamic> json) {
    resignTaskID = json['resignTaskID'];
    resignProcessID = json['resignProcessID'];
    userMasterID = json['userMasterID'];
    description = json['description'];
    isMandatory = json['isMandatory'];
    attachment = json['attachment'];
    status = json['status'];
    createBy = json['createBy'];
    updateBy = json['updateBy'];
    createByIp = json['createByIp'];
    updateByIp = json['updateByIp'];
    createdAt = json['createdAt'];
    updatedAt = json['updatedAt'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['resignTaskID'] = this.resignTaskID;
    data['resignProcessID'] = this.resignProcessID;
    data['userMasterID'] = this.userMasterID;
    data['description'] = this.description;
    data['isMandatory'] = this.isMandatory;
    data['attachment'] = this.attachment;
    data['status'] = this.status;
    data['createBy'] = this.createBy;
    data['updateBy'] = this.updateBy;
    data['createByIp'] = this.createByIp;
    data['updateByIp'] = this.updateByIp;
    data['createdAt'] = this.createdAt;
    data['updatedAt'] = this.updatedAt;
    return data;
  }
}
