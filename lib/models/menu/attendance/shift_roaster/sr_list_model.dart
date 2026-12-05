class shiftRoasterListModel {
  int? status;
  String? message;
  List<Data>? data;
  List<String>? datesArray;
  List<Allshift>? allshift;
  List<int>? rosterUserIDs;

  shiftRoasterListModel(
      {this.status, this.message, this.data, this.datesArray, this.allshift, this.rosterUserIDs});

  shiftRoasterListModel.fromJson(Map<String, dynamic> json) {
    status = json['status'];
    message = json['message'];
    if (json['data'] != null) {
      data = <Data>[];
      json['data'].forEach((v) {
        data!.add(new Data.fromJson(v));
      });
    }
    datesArray = json['datesArray']?.cast<String>();
    if (json['allshift'] != null) {
      allshift = <Allshift>[];
      json['allshift'].forEach((v) {
        allshift!.add(new Allshift.fromJson(v));
      });
    }
    rosterUserIDs = json['rosterUserIDs']?.cast<int>();
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['status'] = this.status;
    data['message'] = this.message;
    if (this.data != null) {
      data['data'] = this.data!.map((v) => v.toJson()).toList();
    }
    data['datesArray'] = this.datesArray;
    if (this.allshift != null) {
      data['allshift'] = this.allshift!.map((v) => v.toJson()).toList();
    }
    data['rosterUserIDs'] = this.rosterUserIDs;
    return data;
  }
}

class Data {
  bool isValidated = false;
  int? userMasterID;
  String? displayName;
  String? userNumber;
  String? emplyeeCode;
  String? companyName;
  String? branchName;
  String? departmentName;
  String? designationName;
  List<RosterData>? rosterData;

  Data(
      {this.userMasterID,
      this.displayName,
      this.userNumber,
      this.emplyeeCode,
      this.companyName,
      this.branchName,
      this.departmentName,
      this.designationName,
      this.rosterData});

  Data.fromJson(Map<String, dynamic> json) {
    userMasterID = json['userMasterID'];
    displayName = json['displayName'];
    userNumber = json['userNumber'];
    emplyeeCode = json['emplyeeCode'];
    companyName = json['companyName'];
    branchName = json['branchName'];
    departmentName = json['departmentName'];
    designationName = json['designationName'];
    if (json['rosterData'] != null) {
      rosterData = <RosterData>[];
      json['rosterData'].forEach((v) {
        rosterData!.add(new RosterData.fromJson(v));
      });
    }
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['userMasterID'] = this.userMasterID;
    data['displayName'] = this.displayName;
    data['userNumber'] = this.userNumber;
    data['emplyeeCode'] = this.emplyeeCode;
    data['companyName'] = this.companyName;
    data['branchName'] = this.branchName;
    data['departmentName'] = this.departmentName;
    data['designationName'] = this.designationName;
    if (this.rosterData != null) {
      data['rosterData'] = this.rosterData!.map((v) => v.toJson()).toList();
    }
    return data;
  }
}

class RosterData {
  String? shiftRosterID;
  int? userMasterID;
  int? shiftID;
  String? shiftName;
  var selectedShift;
  String? shiftRosterDate;
  bool isWeekOff = false;

  RosterData(
      {this.shiftRosterID,
      this.userMasterID,
      this.shiftID,
      this.shiftRosterDate,
      required this.isWeekOff});

  RosterData.fromJson(Map<String, dynamic> json) {
    shiftRosterID = json['shiftRosterID'];
    userMasterID = json['userMasterID'];
    shiftID = json['shiftID'];
    shiftRosterDate = json['shiftRosterDate'];
    isWeekOff = json['isWeekOff'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['shiftRosterID'] = this.shiftRosterID;
    data['userMasterID'] = this.userMasterID;
    data['shiftID'] = this.shiftID;
    data['shiftRosterDate'] = this.shiftRosterDate;
    data['isWeekOff'] = this.isWeekOff;
    return data;
  }
}

class Allshift {
  int? shiftID;
  String? shiftName;
  String? shiftCode;

  Allshift({this.shiftID, this.shiftName, this.shiftCode});

  Allshift.fromJson(Map<String, dynamic> json) {
    shiftID = json['shiftID'];
    shiftName = json['shiftName'];
    shiftCode = json['shiftCode'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['shiftID'] = this.shiftID;
    data['shiftName'] = this.shiftName;
    data['shiftCode'] = this.shiftCode;
    return data;
  }
}
