class AddAuthModel {
  int? status;
  String? message;
  Data? data;

  AddAuthModel({this.status, this.message, this.data});

  AddAuthModel.fromJson(Map<String, dynamic> json) {
    status = json['status'];
    message = json['message'];
    data = json['data'] != null ? new Data.fromJson(json['data']) : null;
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['status'] = this.status;
    data['message'] = this.message;
    if (this.data != null) {
      data['data'] = this.data!.toJson();
    }
    return data;
  }
}

class Data {
  int? status;
  String? authorizationDetailsId;
  String? authorizationMasterID;
  List<int>? authorizedByUserMasterId;
  String? authorizationCriteriaID;
  String? userMasterID;
  List<dynamic>? fromAmount;
  List<dynamic>? toAmount;
  List<int>? sequenceNo;
  List<int>? requiredAuthorizationMessage;
  int? companyMasterID;
  String? createBy;
  String? createByIp;
  String? updatedAt;
  String? createdAt;
  Data({
    this.status,
    this.authorizationDetailsId,
    this.authorizationMasterID,
    this.authorizedByUserMasterId,
    this.authorizationCriteriaID,
    this.userMasterID,
    this.fromAmount,
    this.toAmount,
    this.sequenceNo,
    this.requiredAuthorizationMessage,
    this.companyMasterID,
    this.createBy,
    this.createByIp,
    this.updatedAt,
    this.createdAt,
  });

  Data.fromJson(Map<String, dynamic> json) {
    status = json['status'];
    authorizationDetailsId = json['AuthorizationDetailsId'];
    authorizationMasterID = json['AuthorizationMasterID'];
    authorizedByUserMasterId = json['AuthorizedByUserMasterId']?.cast<int>();
    authorizationCriteriaID = json['AuthorizationCriteriaID'];
    userMasterID = json['userMasterID'];
    fromAmount = json['FromAmount']?.cast<int>();
    toAmount = json['ToAmount']?.cast<int>();
    sequenceNo = json['SequenceNo']?.cast<int>();
    requiredAuthorizationMessage = json['RequiredAuthorizationMessage']?.cast<int>();
    companyMasterID = json['companyMasterID'];
    createBy = json['createBy'];
    createByIp = json['createByIp'];
    updatedAt = json['updatedAt'];
    createdAt = json['createdAt'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['status'] = this.status;
    data['AuthorizationDetailsId'] = this.authorizationDetailsId;
    data['AuthorizationMasterID'] = this.authorizationMasterID;
    data['AuthorizedByUserMasterId'] = this.authorizedByUserMasterId;
    data['AuthorizationCriteriaID'] = this.authorizationCriteriaID;
    data['userMasterID'] = this.userMasterID;
    data['FromAmount'] = this.fromAmount;
    data['ToAmount'] = this.toAmount;
    data['SequenceNo'] = this.sequenceNo;
    data['RequiredAuthorizationMessage'] = this.requiredAuthorizationMessage;
    data['companyMasterID'] = this.companyMasterID;
    data['createBy'] = this.createBy;
    data['createByIp'] = this.createByIp;
    data['updatedAt'] = this.updatedAt;
    data['createdAt'] = this.createdAt;
    return data;
  }
}
