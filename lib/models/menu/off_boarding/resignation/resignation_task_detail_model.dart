class ResignationTaskDetailModel {
  int? status;
  Data? data;

  ResignationTaskDetailModel({this.status, this.data});

  ResignationTaskDetailModel.fromJson(Map<String, dynamic> json) {
    status = json['status'];
    data = json['data'] != null ? new Data.fromJson(json['data']) : null;
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['status'] = this.status;
    if (this.data != null) {
      data['data'] = this.data!.toJson();
    }
    return data;
  }
}

class Data {
  int? resignationID;
  String? employeeComment;
  String? appliedDate;
  String? lastworkingdate;
  String? preferredLWDate;
  int? noticeperiod;
  String? attachment;
  String? relievingDate;
  int? authorizationstatus;
  String? displayName;
  String? designationName;
  String? departmentName;
  String? branchName;
  String? companyName;
  String? employeeCode;
  String? authorizationCriteria;
  List<AuthUserStatus>? authUserStatus;
  String? resigantionReasonID;
  String? reason;
  String? authorizer;
  bool? isAuthorizedBy;
  String? authorizerSuggestedRelievingDate;
  String? authorizerRemark;
  String? createdAt;

  Data(
      {this.resignationID,
      this.employeeComment,
      this.appliedDate,
      this.lastworkingdate,
      this.preferredLWDate,
      this.noticeperiod,
      this.attachment,
      this.relievingDate,
      this.authorizationstatus,
      this.displayName,
      this.designationName,
      this.departmentName,
      this.branchName,
      this.companyName,
      this.employeeCode,
      this.authorizationCriteria,
      this.authUserStatus,
      this.resigantionReasonID,
      this.reason,
      this.authorizer,
      this.isAuthorizedBy,
      this.authorizerSuggestedRelievingDate,
      this.authorizerRemark,
      this.createdAt});

  Data.fromJson(Map<String, dynamic> json) {
    resignationID = json['resignationID'];
    employeeComment = json['employeeComment'];
    appliedDate = json['appliedDate'];
    lastworkingdate = json['lastworkingdate'];
    preferredLWDate = json['preferredLWDate'];
    noticeperiod = json['noticeperiod'];
    attachment = json['attachment'];
    relievingDate = json['relievingDate'];
    authorizationstatus = json['authorizationstatus'];
    displayName = json['displayName'];
    designationName = json['designationName'];
    departmentName = json['departmentName'];
    branchName = json['branchName'];
    companyName = json['companyName'];
    employeeCode = json['employeeCode'];
    authorizationCriteria = json['AuthorizationCriteria'];
    if (json['authUserStatus'] != null) {
      authUserStatus = <AuthUserStatus>[];
      json['authUserStatus'].forEach((v) {
        authUserStatus!.add(new AuthUserStatus.fromJson(v));
      });
    }
    resigantionReasonID = json['resigantionReasonID'];
    reason = json['reason'];
    authorizer = json['authorizer'];
    isAuthorizedBy = json['isAuthorizedBy'];
    authorizerSuggestedRelievingDate = json['authorizerSuggestedRelievingDate'];
    authorizerRemark = json['authorizerRemark'];
    createdAt = json['createdAt'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['resignationID'] = this.resignationID;
    data['employeeComment'] = this.employeeComment;
    data['appliedDate'] = this.appliedDate;
    data['lastworkingdate'] = this.lastworkingdate;
    data['preferredLWDate'] = this.preferredLWDate;
    data['noticeperiod'] = this.noticeperiod;
    data['attachment'] = this.attachment;
    data['relievingDate'] = this.relievingDate;
    data['authorizationstatus'] = this.authorizationstatus;
    data['displayName'] = this.displayName;
    data['designationName'] = this.designationName;
    data['departmentName'] = this.departmentName;
    data['branchName'] = this.branchName;
    data['companyName'] = this.companyName;
    data['employeeCode'] = this.employeeCode;
    data['AuthorizationCriteria'] = this.authorizationCriteria;
    if (this.authUserStatus != null) {
      data['authUserStatus'] = this.authUserStatus!.map((v) => v.toJson()).toList();
    }
    data['resigantionReasonID'] = this.resigantionReasonID;
    data['reason'] = this.reason;
    data['authorizer'] = this.authorizer;
    data['isAuthorizedBy'] = this.isAuthorizedBy;
    data['authorizerSuggestedRelievingDate'] = this.authorizerSuggestedRelievingDate;
    data['authorizerRemark'] = this.authorizerRemark;
    return data;
  }
}

class AuthUserStatus {
  String? userMasterID;
  String? displayName;
  int? authstatus;
  String? remarks;
  String? updatedAt;

  String? suggestedRelievingDate;

  AuthUserStatus(
      {this.userMasterID,
      this.displayName,
      this.authstatus,
      this.remarks,
      this.updatedAt,
      this.suggestedRelievingDate});

  AuthUserStatus.fromJson(Map<String, dynamic> json) {
    userMasterID = json['userMasterID'];
    displayName = json['displayName'];
    authstatus = json['authstatus'];
    remarks = json['remarks'];
    updatedAt = json['updatedAt'];
    suggestedRelievingDate = json['suggestedRelievingDate'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['userMasterID'] = this.userMasterID;
    data['displayName'] = this.displayName;
    data['authstatus'] = this.authstatus;
    data['remarks'] = this.remarks;
    data['updatedAt'] = this.updatedAt;
    data['suggestedRelievingDate'] = this.suggestedRelievingDate;

    return data;
  }
}
