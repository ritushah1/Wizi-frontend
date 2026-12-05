class EditEmpAuthorizationModel {
  int? status;
  Data? data;

  EditEmpAuthorizationModel({this.status, this.data});

  EditEmpAuthorizationModel.fromJson(Map<String, dynamic> json) {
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
  String? authorizationDetailsId;
  String? authorizationMasterID;
  String? userMasterID;
  List<int>? authorizedByUserMasterId;
  String? authorizationCriteriaID;
  List<dynamic>? fromAmount;
  List<dynamic>? toAmount;
  List<dynamic>? sequenceNo;
  List<dynamic>? requiredAuthorizationMessage;
  int? status;
  int? companyMasterID;
  AuthorizationMaster? authorizationMaster;
  AuthorizationCriteriaMaster? authorizationCriteriaMaster;
  CompanyMaster? companyMaster;
  UserMaster? userMaster;
  List<int>? authorizedCompany;

  Data(
      {this.authorizationDetailsId,
      this.authorizationMasterID,
      this.userMasterID,
      this.authorizedByUserMasterId,
      this.authorizationCriteriaID,
      this.fromAmount,
      this.toAmount,
      this.sequenceNo,
      this.requiredAuthorizationMessage,
      this.status,
      this.companyMasterID,
      this.authorizationMaster,
      this.authorizationCriteriaMaster,
      this.companyMaster,
      this.userMaster,
      this.authorizedCompany});

  Data.fromJson(Map<String, dynamic> json) {
    authorizationDetailsId = json['AuthorizationDetailsId'];
    authorizationMasterID = json['AuthorizationMasterID'];
    userMasterID = json['userMasterID'];
    authorizedByUserMasterId = json['AuthorizedByUserMasterId']?.cast<int>();
    authorizationCriteriaID = json['AuthorizationCriteriaID'];
    fromAmount =
        json['FromAmount'] != null ? json['FromAmount'] : null;
    toAmount = json['ToAmount'] != null ? json['ToAmount'] : null;
    sequenceNo = json['SequenceNo']?.cast<int>();
    requiredAuthorizationMessage = json['RequiredAuthorizationMessage'] != null
        ? json['RequiredAuthorizationMessage']
        : null;
    status = json['status'];
    companyMasterID = json['companyMasterID'];
    authorizationMaster = json['authorizationMaster'] != null
        ? new AuthorizationMaster.fromJson(json['authorizationMaster'])
        : null;
    authorizationCriteriaMaster = json['AuthorizationCriteriaMaster'] != null
        ? new AuthorizationCriteriaMaster.fromJson(
            json['AuthorizationCriteriaMaster'])
        : null;
    companyMaster = json['companyMaster'] != null
        ? new CompanyMaster.fromJson(json['companyMaster'])
        : null;
    userMaster = json['userMaster'] != null
        ? new UserMaster.fromJson(json['userMaster'])
        : null;
    authorizedCompany = json['authorizedCompany']?.cast<int>();
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['AuthorizationDetailsId'] = this.authorizationDetailsId;
    data['AuthorizationMasterID'] = this.authorizationMasterID;
    data['userMasterID'] = this.userMasterID;
    data['AuthorizedByUserMasterId'] = this.authorizedByUserMasterId;
    data['AuthorizationCriteriaID'] = this.authorizationCriteriaID;
    data['FromAmount'] = this.fromAmount;
    data['ToAmount'] = this.toAmount;
    data['SequenceNo'] = this.sequenceNo;
    data['RequiredAuthorizationMessage'] = this.requiredAuthorizationMessage;
    data['status'] = this.status;
    data['companyMasterID'] = this.companyMasterID;
    if (this.authorizationMaster != null) {
      data['authorizationMaster'] = this.authorizationMaster!.toJson();
    }
    if (this.authorizationCriteriaMaster != null) {
      data['AuthorizationCriteriaMaster'] =
          this.authorizationCriteriaMaster!.toJson();
    }
    if (this.companyMaster != null) {
      data['companyMaster'] = this.companyMaster!.toJson();
    }
    if (this.userMaster != null) {
      data['userMaster'] = this.userMaster!.toJson();
    }
    data['authorizedCompany'] = this.authorizedCompany;
    return data;
  }
}

class AuthorizationMaster {
  int? authorizationMasterID;
  String? authorizationMasterName;
  int? status;

  AuthorizationMaster({
    this.authorizationMasterID,
    this.authorizationMasterName,
    this.status,
  });

  AuthorizationMaster.fromJson(Map<String, dynamic> json) {
    authorizationMasterID = json['authorizationMasterID'];
    authorizationMasterName = json['authorizationMasterName'];
    status = json['status'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['authorizationMasterID'] = this.authorizationMasterID;
    data['authorizationMasterName'] = this.authorizationMasterName;
    data['status'] = this.status;
    return data;
  }
}

class AuthorizationCriteriaMaster {
  String? authorizationCriteriaID;
  String? authorizationCriteria;
  int? status;

  AuthorizationCriteriaMaster({
    this.authorizationCriteriaID,
    this.authorizationCriteria,
    this.status,
  });

  AuthorizationCriteriaMaster.fromJson(Map<String, dynamic> json) {
    authorizationCriteriaID = json['AuthorizationCriteriaID'];
    authorizationCriteria = json['AuthorizationCriteria'];
    status = json['status'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['AuthorizationCriteriaID'] = this.authorizationCriteriaID;
    data['AuthorizationCriteria'] = this.authorizationCriteria;
    data['status'] = this.status;
    return data;
  }
}

class CompanyMaster {
  int? companyMasterID;
  String? companyName;

  CompanyMaster({
    this.companyMasterID,
    this.companyName,
  });

  CompanyMaster.fromJson(Map<String, dynamic> json) {
    companyMasterID = json['companyMasterID'];
    companyName = json['companyName'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['companyMasterID'] = this.companyMasterID;
    data['companyName'] = this.companyName;
    return data;
  }
}

class UserMaster {
  int? userMasterID;
  String? displayName;

  UserMaster({
    this.userMasterID,
    this.displayName,
  });

  UserMaster.fromJson(Map<String, dynamic> json) {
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
