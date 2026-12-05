class ViewLeaveApplicationModel {
  int? status;
  List<Data>? data;
  String? message;

  ViewLeaveApplicationModel({this.status, this.data, this.message});

  ViewLeaveApplicationModel.fromJson(Map<String, dynamic> json) {
    status = json['status'];
    if (json['data'] != null) {
      data = <Data>[];
      json['data'].forEach((v) {
        data!.add(new Data.fromJson(v));
      });
    }
    message = json['message'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['status'] = this.status;
    if (this.data != null) {
      data['data'] = this.data!.map((v) => v.toJson()).toList();
    }
    data['message'] = this.message;
    return data;
  }
}

class Data {
  String? authCriteria;
  List<AuthUser>? authUser;
  List<Leavedata>? leavedata;

  Data({this.authCriteria, this.authUser, this.leavedata});

  Data.fromJson(Map<String, dynamic> json) {
    authCriteria = json['Auth_Criteria'];
    if (json['AuthUser'] != null) {
      authUser = <AuthUser>[];
      json['AuthUser'].forEach((v) {
        authUser!.add(new AuthUser.fromJson(v));
      });
    }
    if (json['leavedata'] != null) {
      leavedata = <Leavedata>[];
      json['leavedata'].forEach((v) {
        leavedata!.add(new Leavedata.fromJson(v));
      });
    }
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['Auth_Criteria'] = this.authCriteria;
    if (this.authUser != null) {
      data['AuthUser'] = this.authUser!.map((v) => v.toJson()).toList();
    }
    if (this.leavedata != null) {
      data['leavedata'] = this.leavedata!.map((v) => v.toJson()).toList();
    }
    return data;
  }
}

class AuthUser {
  String? userMasterID;
  String? displayName;
  int? authstatus;

  AuthUser({this.userMasterID, this.displayName, this.authstatus});

  AuthUser.fromJson(Map<String, dynamic> json) {
    userMasterID = json['userMasterID'];
    displayName = json['displayName'];
    authstatus = json['authstatus'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['userMasterID'] = this.userMasterID;
    data['displayName'] = this.displayName;
    data['authstatus'] = this.authstatus;
    return data;
  }
}

class Leavedata {
  int? leaveTranId;
  String? date;
  int? issandwichleave;
  String? leaveName;
  dynamic days;

  Leavedata({this.leaveTranId, this.date, this.issandwichleave, this.leaveName, this.days});

  Leavedata.fromJson(Map<String, dynamic> json) {
    leaveTranId = json['LeaveTranId'];
    date = json['date'];
    issandwichleave = json['issandwichleave'];
    leaveName = json['LeaveName'];
    days = json['days'].toString();
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['LeaveTranId'] = this.leaveTranId;
    data['date'] = this.date;
    data['issandwichleave'] = this.issandwichleave;
    data['LeaveName'] = this.leaveName;
    data['days'] = this.days;
    return data;
  }
}
