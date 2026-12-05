class leaveauthorizationRequest_Model {
  int? status;
  Data? data;

  leaveauthorizationRequest_Model({this.status, this.data});

  leaveauthorizationRequest_Model.fromJson(Map<String, dynamic> json) {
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
  AuthCriteria? authCriteria;
  List<AuthPerson>? authPerson;

  Data({this.authCriteria, this.authPerson});

  Data.fromJson(Map<String, dynamic> json) {
    authCriteria =
        json['Auth_Criteria'] != null ? new AuthCriteria.fromJson(json['Auth_Criteria']) : null;
    if (json['Auth_person'] != null) {
      authPerson = <AuthPerson>[];
      json['Auth_person'].forEach((v) {
        authPerson!.add(new AuthPerson.fromJson(v));
      });
    }
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    if (this.authCriteria != null) {
      data['Auth_Criteria'] = this.authCriteria!.toJson();
    }
    if (this.authPerson != null) {
      data['Auth_person'] = this.authPerson!.map((v) => v.toJson()).toList();
    }
    return data;
  }
}

class AuthCriteria {
  String? criteria;

  AuthCriteria({this.criteria});

  AuthCriteria.fromJson(Map<String, dynamic> json) {
    criteria = json['Criteria'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['Criteria'] = this.criteria;
    return data;
  }
}

class AuthPerson {
  int? userMasterID;
  String? userName;
  String? number;
  String? picture;
  CompanyMaster? companyMaster;

  AuthPerson({this.userMasterID, this.userName, this.number, this.picture, this.companyMaster});

  AuthPerson.fromJson(Map<String, dynamic> json) {
    userMasterID = json['userMasterID'];
    userName = json['userName'];
    number = json['Number'];
    picture = json['picture'];
    companyMaster =
        json['companyMaster'] != null ? new CompanyMaster.fromJson(json['companyMaster']) : null;
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['userMasterID'] = this.userMasterID;
    data['userName'] = this.userName;
    data['Number'] = this.number;
    data['picture'] = this.picture;
    if (this.companyMaster != null) {
      data['companyMaster'] = this.companyMaster!.toJson();
    }
    return data;
  }
}

class CompanyMaster {
  String? companyName;

  CompanyMaster({this.companyName});

  CompanyMaster.fromJson(Map<String, dynamic> json) {
    companyName = json['companyName'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['companyName'] = this.companyName;
    return data;
  }
}
