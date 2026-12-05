class UserExpenseModel {
  int? status;
  List<Data>? data;
  int? totalcount;

  UserExpenseModel({this.status, this.data, this.totalcount});

  UserExpenseModel.fromJson(Map<String, dynamic> json) {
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
  List<int>? authorizedByUserMasterId;
  AuthorizationCriteriaMaster? authorizationCriteriaMaster;
  AuthorizationMaster? authorizationMaster;
  String? authorizedPersonName;

  Data(
      {this.authorizedByUserMasterId,
      this.authorizationCriteriaMaster,
      this.authorizationMaster,
      this.authorizedPersonName});

  Data.fromJson(Map<String, dynamic> json) {
    authorizedByUserMasterId = json['AuthorizedByUserMasterId']?.cast<int>();
    authorizationCriteriaMaster = json['AuthorizationCriteriaMaster'] != null
        ? new AuthorizationCriteriaMaster.fromJson(json['AuthorizationCriteriaMaster'])
        : null;
    authorizationMaster = json['authorizationMaster'] != null
        ? new AuthorizationMaster.fromJson(json['authorizationMaster'])
        : null;
    authorizedPersonName = json['AuthorizedPersonName'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['AuthorizedByUserMasterId'] = this.authorizedByUserMasterId;
    if (this.authorizationCriteriaMaster != null) {
      data['AuthorizationCriteriaMaster'] = this.authorizationCriteriaMaster!.toJson();
    }
    if (this.authorizationMaster != null) {
      data['authorizationMaster'] = this.authorizationMaster!.toJson();
    }
    data['AuthorizedPersonName'] = this.authorizedPersonName;
    return data;
  }
}

class AuthorizationCriteriaMaster {
  String? authorizationCriteria;
  AuthorizationCriteriaMaster({this.authorizationCriteria});

  AuthorizationCriteriaMaster.fromJson(Map<String, dynamic> json) {
    authorizationCriteria = json['AuthorizationCriteria'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['AuthorizationCriteria'] = this.authorizationCriteria;
    return data;
  }
}

class AuthorizationMaster {
  String? authorizationMasterName;

  AuthorizationMaster({this.authorizationMasterName});

  AuthorizationMaster.fromJson(Map<String, dynamic> json) {
    authorizationMasterName = json['authorizationMasterName'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['authorizationMasterName'] = this.authorizationMasterName;
    return data;
  }
}
