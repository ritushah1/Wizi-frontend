class AuthDetailModel {
  int? status;
  Data? data;

  AuthDetailModel({this.status, this.data});

  AuthDetailModel.fromJson(Map<String, dynamic> json) {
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
  String? authorizationMasterID;
  String? userMasterID;
  List<int>? authorizedByUserMasterId;
  String? authorizationCriteriaID;
  List<dynamic>? requiredAuthorizationMessage;
  int? companyMasterID;
    List<int>? authorizedCompany;

  Data({
    this.authorizationMasterID,
    this.userMasterID,
    this.authorizedByUserMasterId,
    this.authorizationCriteriaID,
    this.requiredAuthorizationMessage,
    this.companyMasterID,
      this.authorizedCompany
  });

  Data.fromJson(Map<String, dynamic> json) {
    authorizationMasterID = json['AuthorizationMasterID'];
    userMasterID = json['userMasterID'];
    authorizedByUserMasterId = json['AuthorizedByUserMasterId']?.cast<int>();
    authorizationCriteriaID = json['AuthorizationCriteriaID'];
    requiredAuthorizationMessage = json['RequiredAuthorizationMessage']?.cast<int>();
    companyMasterID = json['companyMasterID'];
     authorizedCompany = json['authorizedCompany']?.cast<int>();
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['AuthorizationMasterID'] = this.authorizationMasterID;
    data['userMasterID'] = this.userMasterID;
    data['AuthorizedByUserMasterId'] = this.authorizedByUserMasterId;
    data['AuthorizationCriteriaID'] = this.authorizationCriteriaID;
    data['RequiredAuthorizationMessage'] = this.requiredAuthorizationMessage;
    data['companyMasterID'] = this.companyMasterID;
     data['authorizedCompany'] = this.authorizedCompany;
    return data;
  }
}
