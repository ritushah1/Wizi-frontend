class getuserWiseGatePassModel {
  int? status;
  List<Data>? data;
  int? totalcount;

  getuserWiseGatePassModel({this.status, this.data, this.totalcount});

  getuserWiseGatePassModel.fromJson(Map<String, dynamic> json) {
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
  int? gatePassid;
  int? visitorsid;
  int? companyMasterID;
  int? userMasterID;
  String? date;
  String? inTime;
  String? outTime;
  String? fromTime;
  String? toTime;
  int? meetingPlaceID;
  String? remarks;
  int? status;
  String? attachment;
  String? visitortype;
  String? vehicleNo;
  int? noofperson;
  String? checkINattachment;
  String? checkOUTattachment;
  List<String>? personName;
  List<String>? personNumber;
  String? createBy;
  String? updateBy;
  String? createdAt;
  CompanyMaster? companyMaster;
  Visitor? visitor;
  UserMaster? userMaster;
  MeetingPlace? meetingPlace;

  Data(
      {this.gatePassid,
      this.visitorsid,
      this.companyMasterID,
      this.userMasterID,
      this.date,
      this.inTime,
      this.outTime,
      this.fromTime,
      this.toTime,
      this.meetingPlaceID,
      this.remarks,
      this.status,
      this.attachment,
      this.visitortype,
      this.vehicleNo,
      this.noofperson,
      this.personName,
      this.personNumber,
      this.checkINattachment,
      this.checkOUTattachment,
      this.createBy,
      this.updateBy,
      this.createdAt,
      this.companyMaster,
      this.visitor,
      this.userMaster,
      this.meetingPlace});

  Data.fromJson(Map<String, dynamic> json) {
    gatePassid = json['gatePassid'];
    visitorsid = json['visitorsid'];
    companyMasterID = json['companyMasterID'];
    userMasterID = json['userMasterID'];
    date = json['date'];
    inTime = json['inTime'] == null ? "" : json['inTime'];
    outTime = json['outTime'] == null ? "" : json['outTime'];
    fromTime = json['fromTime'] == null ? "" : json['fromTime'];
    toTime = json['toTime'] == null ? "" : json['toTime'];
    meetingPlaceID = json['meetingPlaceID'];
    remarks = json['remarks'];
    status = json['status'];
    attachment = json['attachment'];
    visitortype = json['visitortype'];
    vehicleNo = json['vehicleNo'];
    noofperson = json['noofperson'];
    checkINattachment = json['checkINattachment'];
    personName =
        json['personName'] == null ? [] : json['personName']?.cast<String>();
    personNumber =
        json['personNumber'] == null ? [] : json['personNumber']?.cast<String>();
    checkOUTattachment = json['checkOUTattachment'];
    createBy = json['createBy'];
    updateBy = json['updateBy'];
    createdAt = json['createdAt'];
    companyMaster = json['companyMaster'] != null
        ? new CompanyMaster.fromJson(json['companyMaster'])
        : null;
    visitor =
        json['visitor'] != null ? new Visitor.fromJson(json['visitor']) : null;
    userMaster = json['userMaster'] != null
        ? new UserMaster.fromJson(json['userMaster'])
        : null;
    meetingPlace = json['meetingPlace'] != null
        ? new MeetingPlace.fromJson(json['meetingPlace'])
        : null;
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['gatePassid'] = this.gatePassid;
    data['visitorsid'] = this.visitorsid;
    data['companyMasterID'] = this.companyMasterID;
    data['userMasterID'] = this.userMasterID;
    data['date'] = this.date;
    data['inTime'] = this.inTime;
    data['outTime'] = this.outTime;
    data['fromTime'] = this.fromTime;
    data['toTime'] = this.toTime;
    data['meetingPlaceID'] = this.meetingPlaceID;
    data['remarks'] = this.remarks;
    data['status'] = this.status;
    data['attachment'] = this.attachment;
    data['visitortype'] = this.visitortype;
    data['vehicleNo'] = this.vehicleNo;
    data['noofperson'] = this.noofperson;
    data['checkINattachment'] = this.checkINattachment;
    data['checkOUTattachment'] = this.checkOUTattachment;
    data['createBy'] = this.createBy;
    data['updateBy'] = this.updateBy;
    data['personName'] = this.personName;
    data['personNumber'] = this.personNumber;
    data['createdAt'] = this.createdAt;
    if (this.companyMaster != null) {
      data['companyMaster'] = this.companyMaster!.toJson();
    }
    if (this.visitor != null) {
      data['visitor'] = this.visitor!.toJson();
    }
    if (this.userMaster != null) {
      data['userMaster'] = this.userMaster!.toJson();
    }
    if (this.meetingPlace != null) {
      data['meetingPlace'] = this.meetingPlace!.toJson();
    }
    return data;
  }
}

class CompanyMaster {
  int? companyMasterID;
  String? companyName;
  String? companyAddress;

  CompanyMaster({this.companyMasterID, this.companyName, this.companyAddress});

  CompanyMaster.fromJson(Map<String, dynamic> json) {
    companyMasterID = json['companyMasterID'];
    companyName = json['companyName'];
    companyAddress = json['companyAddress'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['companyMasterID'] = this.companyMasterID;
    data['companyName'] = this.companyName;
    data['companyAddress'] = this.companyAddress;
    return data;
  }
}

class Visitor {
  int? visitorsid;
  String? visitorsFirstName;
  String? visitorsLastName;
  String? visitorsPhone;
  String? visitorsComapny;
  int? companyMasterID;

  Visitor({
    this.visitorsid,
    this.visitorsFirstName,
    this.visitorsLastName,
    this.visitorsPhone,
    this.visitorsComapny,
    this.companyMasterID,
  });

  Visitor.fromJson(Map<String, dynamic> json) {
    visitorsid = json['visitorsid'];
    visitorsFirstName = json['visitorsFirstName'];
    visitorsLastName = json['visitorsLastName'];
    visitorsPhone = json['visitorsPhone'];
    visitorsComapny = json['visitorsComapny'];
    companyMasterID = json['companyMasterID'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['visitorsid'] = this.visitorsid;
    data['visitorsFirstName'] = this.visitorsFirstName;
    data['visitorsLastName'] = this.visitorsLastName;
    data['visitorsPhone'] = this.visitorsPhone;
    data['visitorsComapny'] = this.visitorsComapny;
    data['companyMasterID'] = this.companyMasterID;
    return data;
  }
}

class UserMaster {
  int? userMasterID;
  String? firstName;
  String? middleName;
  String? lastName;
  String? displayName;
  String? userNumber;

  UserMaster({
    this.userMasterID,
    this.firstName,
    this.middleName,
    this.lastName,
    this.displayName,
    this.userNumber,
  });

  UserMaster.fromJson(Map<String, dynamic> json) {
    userMasterID = json['userMasterID'];
    firstName = json['firstName'];
    middleName = json['middleName'];
    lastName = json['lastName'];
    displayName = json['displayName'];
    userNumber = json['userNumber'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['userMasterID'] = this.userMasterID;
    data['firstName'] = this.firstName;
    data['middleName'] = this.middleName;
    data['lastName'] = this.lastName;
    data['displayName'] = this.displayName;
    data['userNumber'] = this.userNumber;
    return data;
  }
}

class MeetingPlace {
  int? meetingPlaceid;
  String? meetingPlaceName;

  MeetingPlace({
    this.meetingPlaceid,
    this.meetingPlaceName,
  });

  MeetingPlace.fromJson(Map<String, dynamic> json) {
    meetingPlaceid = json['meetingPlaceid'];
    meetingPlaceName = json['meetingPlaceName'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['meetingPlaceid'] = this.meetingPlaceid;
    data['meetingPlaceName'] = this.meetingPlaceName;
    return data;
  }
}
