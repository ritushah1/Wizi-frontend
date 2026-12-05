class PunchInPunchOutReportModel {
  int? status;
  String? message;
  List<Data>? data;
  int? totalcount;

  PunchInPunchOutReportModel({this.status, this.message, this.data, this.totalcount});

  PunchInPunchOutReportModel.fromJson(Map<String, dynamic> json) {
    status = json['status'];
    message = json['message'];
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
    data['message'] = this.message;
    if (this.data != null) {
      data['data'] = this.data!.map((v) => v.toJson()).toList();
    }
    data['totalcount'] = this.totalcount;
    return data;
  }
}

class Data {
  String? attendanceLogID;
  String? userMasterID;
  String? logDateTime;
  String? direction;
  String? photo;
  String? attendnaceFrom;
  String? longitude;
  String? latitude;
  String? address;
  String? attendanceTransID;
  bool? isS3Upload;
  String? signedUrl;
  UserMaster? userMaster;
  AttendanceTransaction? attendanceTransaction;

  Data(
      {this.attendanceLogID,
      this.userMasterID,
      this.logDateTime,
      this.direction,
      this.photo,
      this.attendnaceFrom,
      this.longitude,
      this.latitude,
      this.address,
      this.attendanceTransID,
      this.isS3Upload,
      this.signedUrl,
      this.userMaster,
      this.attendanceTransaction});

  Data.fromJson(Map<String, dynamic> json) {
    attendanceLogID = json['attendanceLogID'];
    userMasterID = json['userMasterID'];
    logDateTime = json['logDateTime'];
    direction = json['direction'];
    photo = json['photo'];
    attendnaceFrom = json['attendnaceFrom'];
    longitude = json['longitude'];
    latitude = json['latitude'];
    address = json['address'];
    attendanceTransID = json['AttendanceTransID'];
    isS3Upload = json['isS3Upload'];

    userMaster = json['userMaster'] != null ? new UserMaster.fromJson(json['userMaster']) : null;
    attendanceTransaction = json['attendanceTransaction'] != null
        ? new AttendanceTransaction.fromJson(json['attendanceTransaction'])
        : null;
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['attendanceLogID'] = this.attendanceLogID;
    data['userMasterID'] = this.userMasterID;
    data['logDateTime'] = this.logDateTime;
    data['direction'] = this.direction;
    data['photo'] = this.photo;
    data['attendnaceFrom'] = this.attendnaceFrom;
    data['longitude'] = this.longitude;
    data['latitude'] = this.latitude;
    data['address'] = this.address;
    data['AttendanceTransID'] = this.attendanceTransID;
    data['isS3Upload'] = this.isS3Upload;

    if (this.userMaster != null) {
      data['userMaster'] = this.userMaster!.toJson();
    }
    if (this.attendanceTransaction != null) {
      data['attendanceTransaction'] = this.attendanceTransaction!.toJson();
    }
    return data;
  }
}

class UserMaster {
  String? displayName;
  String? userNumber;

  UserMaster({this.displayName, this.userNumber});

  UserMaster.fromJson(Map<String, dynamic> json) {
    displayName = json['displayName'];
    userNumber = json['userNumber'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['displayName'] = this.displayName;
    data['userNumber'] = this.userNumber;
    return data;
  }
}

class AttendanceTransaction {
  String? branchID;
  String? attendanceDate;
  BranchMaster? branchMaster;
  Department? department;
  Designation? designation;

  AttendanceTransaction({this.branchID, this.attendanceDate, this.branchMaster, this.department, this.designation});

  AttendanceTransaction.fromJson(Map<String, dynamic> json) {
    branchID = json['branchID'];
    attendanceDate = json['AttendanceDate'];
    branchMaster = json['branchMaster'] != null ? new BranchMaster.fromJson(json['branchMaster']) : null;
    department = json['department'] != null ? new Department.fromJson(json['department']) : null;
    designation = json['designation'] != null ? new Designation.fromJson(json['designation']) : null;
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['branchID'] = this.branchID;
    data['AttendanceDate'] = this.attendanceDate;
    if (this.branchMaster != null) {
      data['branchMaster'] = this.branchMaster!.toJson();
    }
    if (this.department != null) {
      data['department'] = this.department!.toJson();
    }
    if (this.designation != null) {
      data['designation'] = this.designation!.toJson();
    }
    return data;
  }
}

class BranchMaster {
  String? branchName;

  BranchMaster({this.branchName});

  BranchMaster.fromJson(Map<String, dynamic> json) {
    branchName = json['branchName'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['branchName'] = this.branchName;
    return data;
  }
}

class Department {
  String? departmentName;

  Department({this.departmentName});

  Department.fromJson(Map<String, dynamic> json) {
    departmentName = json['departmentName'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['departmentName'] = this.departmentName;
    return data;
  }
}

class Designation {
  String? designationName;

  Designation({this.designationName});

  Designation.fromJson(Map<String, dynamic> json) {
    designationName = json['designationName'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['designationName'] = this.designationName;
    return data;
  }
}
