class AttendanceInsightsModel {
  int? status;
  int? totalcount;
  List<Data>? data;

  AttendanceInsightsModel({this.status, this.totalcount, this.data});

  AttendanceInsightsModel.fromJson(Map<String, dynamic> json) {
    status = json['status'];
    totalcount = json['totalcount'];
    if (json['data'] != null) {
      data = <Data>[];
      json['data'].forEach((v) {
        data!.add(new Data.fromJson(v));
      });
    }
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['status'] = this.status;
    data['totalcount'] = this.totalcount;
    if (this.data != null) {
      data['data'] = this.data!.map((v) => v.toJson()).toList();
    }
    return data;
  }
}

class Data {
  int? userMasterID;
  String? firstName;
  String? middleName;
  String? lastName;
  String? displayName;
  String? companyMasterId;
  String? email;
  String? userNumber;
  String? photo;
  String? firebaseToken;
  String? deviceType;
  List<EmployeeJoiningDetails>? employeeJoiningDetails;
  CompanyMaster? companyMaster;
  List<EmployeeDesignations>? employeeDesignations;
  List<EmployeeDepartments>? employeeDepartments;
  List<EmployeeBranches>? employeeBranches;
  List<AttendanceTransactions>? attendanceTransactions;
  List<EmployeeAttendancePolicies>? employeeAttendancePolicies;
  List<Trackings>? trackings;
  List<UserTracking>? userTracking;
  List<AssignVisit>? assignVisit;
  bool? isTrackingUser;
  String? trackStatusLabel;
  bool? isHoliday;
  bool? isWeekoff;
  String? weekoffName;
  String? holidayName;
  bool? isWorkFromHome;
  String? workFromHomeName;
  bool? isLeave;
  String? leaveNames;

  Data(
      {this.userMasterID,
      this.firstName,
      this.middleName,
      this.lastName,
      this.displayName,
      this.companyMasterId,
      this.email,
      this.userNumber,
      this.photo,
      this.firebaseToken,
      this.deviceType,
      this.employeeJoiningDetails,
      this.companyMaster,
      this.employeeDesignations,
      this.employeeDepartments,
      this.employeeBranches,
      this.attendanceTransactions,
      this.employeeAttendancePolicies,
      this.trackings,
      this.userTracking,
      this.assignVisit,
      this.isTrackingUser,
      this.trackStatusLabel,
      this.isHoliday,
      this.isWeekoff,
      this.weekoffName,
      this.holidayName,
      this.isWorkFromHome,
      this.workFromHomeName,
      this.isLeave,
      this.leaveNames});

  Data.fromJson(Map<String, dynamic> json) {
    userMasterID = json['userMasterID'];
    firstName = json['firstName'];
    middleName = json['middleName'];
    lastName = json['lastName'];
    displayName = json['displayName'];
    companyMasterId = json['companyMasterId'];
    email = json['email'];
    userNumber = json['userNumber'];
    photo = json['photo'];
    firebaseToken = json['firebaseToken'];
    deviceType = json['deviceType'];
    if (json['employeeJoiningDetails'] != null) {
      employeeJoiningDetails = <EmployeeJoiningDetails>[];
      json['employeeJoiningDetails'].forEach((v) {
        employeeJoiningDetails!.add(new EmployeeJoiningDetails.fromJson(v));
      });
    }
    companyMaster = json['companyMaster'] != null ? new CompanyMaster.fromJson(json['companyMaster']) : null;
    if (json['employeeDesignations'] != null) {
      employeeDesignations = <EmployeeDesignations>[];
      json['employeeDesignations'].forEach((v) {
        employeeDesignations!.add(new EmployeeDesignations.fromJson(v));
      });
    }
    if (json['employeeDepartments'] != null) {
      employeeDepartments = <EmployeeDepartments>[];
      json['employeeDepartments'].forEach((v) {
        employeeDepartments!.add(new EmployeeDepartments.fromJson(v));
      });
    }
    if (json['employeeBranches'] != null) {
      employeeBranches = <EmployeeBranches>[];
      json['employeeBranches'].forEach((v) {
        employeeBranches!.add(new EmployeeBranches.fromJson(v));
      });
    }
    if (json['attendanceTransactions'] != null) {
      attendanceTransactions = <AttendanceTransactions>[];
      json['attendanceTransactions'].forEach((v) {
        attendanceTransactions!.add(new AttendanceTransactions.fromJson(v));
      });
    }
    if (json['employeeAttendancePolicies'] != null) {
      employeeAttendancePolicies = <EmployeeAttendancePolicies>[];
      json['employeeAttendancePolicies'].forEach((v) {
        employeeAttendancePolicies!.add(new EmployeeAttendancePolicies.fromJson(v));
      });
    }
    if (json['trackings'] != null) {
      trackings = <Trackings>[];
      json['trackings'].forEach((v) {
        trackings!.add(new Trackings.fromJson(v));
      });
    }
    if (json['userTracking'] != null) {
      userTracking = <UserTracking>[];
      json['userTracking'].forEach((v) {
        userTracking!.add(new UserTracking.fromJson(v));
      });
    }
    if (json['assignVisit'] != null) {
      assignVisit = <AssignVisit>[];
      json['assignVisit'].forEach((v) {
        assignVisit!.add(new AssignVisit.fromJson(v));
      });
    }
    isTrackingUser = json['isTrackingUser'];
    trackStatusLabel = json['trackStatusLabel'];
    isHoliday = json['isHoliday'];
    isWeekoff = json['isWeekoff'];
    weekoffName = json['weekoffName'];
    holidayName = json['holidayName'];
    isWorkFromHome = json['isWorkFromHome'];
    workFromHomeName = json['workFromHomeName'];
    isLeave = json['isLeave'];
    leaveNames = json['leaveNames'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['userMasterID'] = this.userMasterID;
    data['firstName'] = this.firstName;
    data['middleName'] = this.middleName;
    data['lastName'] = this.lastName;
    data['displayName'] = this.displayName;
    data['companyMasterId'] = this.companyMasterId;
    data['email'] = this.email;
    data['userNumber'] = this.userNumber;
    data['photo'] = this.photo;
    data['firebaseToken'] = this.firebaseToken;
    data['deviceType'] = this.deviceType;
    if (this.employeeJoiningDetails != null) {
      data['employeeJoiningDetails'] = this.employeeJoiningDetails!.map((v) => v.toJson()).toList();
    }
    if (this.companyMaster != null) {
      data['companyMaster'] = this.companyMaster!.toJson();
    }
    if (this.employeeDesignations != null) {
      data['employeeDesignations'] = this.employeeDesignations!.map((v) => v.toJson()).toList();
    }
    if (this.employeeDepartments != null) {
      data['employeeDepartments'] = this.employeeDepartments!.map((v) => v.toJson()).toList();
    }
    if (this.employeeBranches != null) {
      data['employeeBranches'] = this.employeeBranches!.map((v) => v.toJson()).toList();
    }
    if (this.attendanceTransactions != null) {
      data['attendanceTransactions'] = this.attendanceTransactions!.map((v) => v.toJson()).toList();
    }
    if (this.employeeAttendancePolicies != null) {
      data['employeeAttendancePolicies'] = this.employeeAttendancePolicies!.map((v) => v.toJson()).toList();
    }
    if (this.trackings != null) {
      data['trackings'] = this.trackings!.map((v) => v.toJson()).toList();
    }
    if (this.userTracking != null) {
      data['userTracking'] = this.userTracking!.map((v) => v.toJson()).toList();
    }
    if (this.assignVisit != null) {
      data['assignVisit'] = this.assignVisit!.map((v) => v.toJson()).toList();
    }
    data['isTrackingUser'] = this.isTrackingUser;
    data['trackStatusLabel'] = this.trackStatusLabel;
    data['isHoliday'] = this.isHoliday;
    data['isWeekoff'] = this.isWeekoff;
    data['weekoffName'] = this.weekoffName;
    data['holidayName'] = this.holidayName;
    data['isWorkFromHome'] = this.isWorkFromHome;
    data['workFromHomeName'] = this.workFromHomeName;
    data['isLeave'] = this.isLeave;
    data['leaveNames'] = this.leaveNames;
    return data;
  }
}

class EmployeeJoiningDetails {
  String? employeeCode;

  EmployeeJoiningDetails({this.employeeCode});

  EmployeeJoiningDetails.fromJson(Map<String, dynamic> json) {
    employeeCode = json['employeeCode'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['employeeCode'] = this.employeeCode;
    return data;
  }
}

class CompanyMaster {
  int? companyMasterID;
  String? companyName;

  CompanyMaster({this.companyMasterID, this.companyName});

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

class EmployeeDesignations {
  int? designationID;
  String? applicableDate;
  Designation? designation;

  EmployeeDesignations({this.designationID, this.applicableDate, this.designation});

  EmployeeDesignations.fromJson(Map<String, dynamic> json) {
    designationID = json['designationID'];
    applicableDate = json['applicableDate'];
    designation = json['designation'] != null ? new Designation.fromJson(json['designation']) : null;
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['designationID'] = this.designationID;
    data['applicableDate'] = this.applicableDate;
    if (this.designation != null) {
      data['designation'] = this.designation!.toJson();
    }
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

class EmployeeDepartments {
  int? departmentID;
  String? applicableDate;
  Department? department;

  EmployeeDepartments({this.departmentID, this.applicableDate, this.department});

  EmployeeDepartments.fromJson(Map<String, dynamic> json) {
    departmentID = json['departmentID'];
    applicableDate = json['applicableDate'];
    department = json['department'] != null ? new Department.fromJson(json['department']) : null;
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['departmentID'] = this.departmentID;
    data['applicableDate'] = this.applicableDate;
    if (this.department != null) {
      data['department'] = this.department!.toJson();
    }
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

class EmployeeBranches {
  int? branchID;
  String? applicableDate;
  BranchMaster? branchMaster;

  EmployeeBranches({this.branchID, this.applicableDate, this.branchMaster});

  EmployeeBranches.fromJson(Map<String, dynamic> json) {
    branchID = json['branchID'];
    applicableDate = json['applicableDate'];
    branchMaster = json['branchMaster'] != null ? new BranchMaster.fromJson(json['branchMaster']) : null;
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['branchID'] = this.branchID;
    data['applicableDate'] = this.applicableDate;
    if (this.branchMaster != null) {
      data['branchMaster'] = this.branchMaster!.toJson();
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

class AttendanceTransactions {
  String? attendanceTransID;
  String? inDatetime;
  String? outDateTime;
  dynamic fulldayhalfday;
  String? shifthrs;
  String? shiftIntime;
  String? shiftoutTime;
  Shift? shift;

  AttendanceTransactions(
      {this.attendanceTransID,
      this.inDatetime,
      this.outDateTime,
      this.fulldayhalfday,
      this.shifthrs,
      this.shiftIntime,
      this.shiftoutTime,
      this.shift});

  AttendanceTransactions.fromJson(Map<String, dynamic> json) {
    attendanceTransID = json['AttendanceTransID'];
    inDatetime = json['InDatetime'];
    outDateTime = json['OutDateTime'];
    fulldayhalfday = json['fulldayhalfday'];
    shifthrs = json['Shifthrs'];
    shiftIntime = json['ShiftIntime'];
    shiftoutTime = json['ShiftoutTime'];
    shift = json['shift'] != null ? new Shift.fromJson(json['shift']) : null;
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['AttendanceTransID'] = this.attendanceTransID;
    data['InDatetime'] = this.inDatetime;
    data['OutDateTime'] = this.outDateTime;
    data['fulldayhalfday'] = this.fulldayhalfday;
    data['Shift'] = this.shift;
    data['Shifthrs'] = this.shifthrs;
    data['ShiftIntime'] = this.shiftIntime;
    data['ShiftoutTime'] = this.shiftoutTime;
    if (this.shift != null) {
      data['shift'] = this.shift!.toJson();
    }
    return data;
  }
}

class Shift {
  int? shiftID;
  String? shiftName;

  Shift({this.shiftID, this.shiftName});

  Shift.fromJson(Map<String, dynamic> json) {
    shiftID = json['shiftID'];
    shiftName = json['shiftName'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['shiftID'] = this.shiftID;
    data['shiftName'] = this.shiftName;
    return data;
  }
}

class EmployeeAttendancePolicies {
  int? attendancePolicyID;
  AttendancePolicy? attendancePolicy;

  EmployeeAttendancePolicies({this.attendancePolicyID, this.attendancePolicy});

  EmployeeAttendancePolicies.fromJson(Map<String, dynamic> json) {
    attendancePolicyID = json['attendancePolicyID'];
    attendancePolicy =
        json['attendancePolicy'] != null ? new AttendancePolicy.fromJson(json['attendancePolicy']) : null;
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['attendancePolicyID'] = this.attendancePolicyID;
    if (this.attendancePolicy != null) {
      data['attendancePolicy'] = this.attendancePolicy!.toJson();
    }
    return data;
  }
}

class AttendancePolicy {
  String? wHPHPriority;

  AttendancePolicy({this.wHPHPriority});

  AttendancePolicy.fromJson(Map<String, dynamic> json) {
    wHPHPriority = json['WHPHPriority'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['WHPHPriority'] = this.wHPHPriority;
    return data;
  }
}

class Trackings {
  String? userTrackingID;
  String? userMasterID;
  String? lattitude;
  String? longitude;
  String? address;
  String? trackDatetime;
  String? battery;
  String? gps;
  String? wifi;
  String? mobileName;
  String? type;
  int? status;
  String? developerMode;
  String? geofence;

  Trackings(
      {this.userTrackingID,
      this.userMasterID,
      this.lattitude,
      this.longitude,
      this.address,
      this.trackDatetime,
      this.battery,
      this.gps,
      this.wifi,
      this.mobileName,
      this.type,
      this.status,
      this.developerMode,
      this.geofence});

  Trackings.fromJson(Map<String, dynamic> json) {
    userTrackingID = json['UserTrackingID'];
    userMasterID = json['userMasterID'];
    lattitude = json['Lattitude'];
    longitude = json['Longitude'];
    address = json['Address'];
    trackDatetime = json['Track_datetime'];
    battery = json['Battery'];
    gps = json['Gps'];
    wifi = json['Wifi'];
    mobileName = json['Mobile_name'];
    type = json['type'];
    status = json['Status'];
    developerMode = json['developerMode'];
    geofence = json['geofence'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['UserTrackingID'] = this.userTrackingID;
    data['userMasterID'] = this.userMasterID;
    data['Lattitude'] = this.lattitude;
    data['Longitude'] = this.longitude;
    data['Address'] = this.address;
    data['Track_datetime'] = this.trackDatetime;
    data['Battery'] = this.battery;
    data['Gps'] = this.gps;
    data['Wifi'] = this.wifi;
    data['Mobile_name'] = this.mobileName;
    data['type'] = this.type;
    data['Status'] = this.status;
    data['developerMode'] = this.developerMode;
    data['geofence'] = this.geofence;
    return data;
  }
}

class UserTracking {
  int? userTrackingID;

  UserTracking({this.userTrackingID});

  UserTracking.fromJson(Map<String, dynamic> json) {
    userTrackingID = json['userTrackingID'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['userTrackingID'] = this.userTrackingID;
    return data;
  }
}

class AssignVisit {
  int? visitID;
  int? customerID;
  String? checkInDateTime;
  String? visitDate;
  String? checkOutDateTime;
  Customer? customer;

  AssignVisit(
      {this.visitID, this.customerID, this.checkInDateTime, this.visitDate, this.checkOutDateTime, this.customer});

  AssignVisit.fromJson(Map<String, dynamic> json) {
    visitID = json['visitID'];
    customerID = json['customerID'];
    checkInDateTime = json['checkInDateTime'];
    visitDate = json['visitDate'];
    checkOutDateTime = json['checkOutDateTime'];
    customer = json['customer'] != null ? new Customer.fromJson(json['customer']) : null;
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['visitID'] = this.visitID;
    data['customerID'] = this.customerID;
    data['checkInDateTime'] = this.checkInDateTime;
    data['visitDate'] = this.visitDate;
    data['checkOutDateTime'] = this.checkOutDateTime;
    if (this.customer != null) {
      data['customer'] = this.customer!.toJson();
    }
    return data;
  }
}

class Customer {
  String? companyName;
  String? customerName;

  Customer({this.companyName, this.customerName});

  Customer.fromJson(Map<String, dynamic> json) {
    companyName = json['companyName'];
    customerName = json['customerName'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['companyName'] = this.companyName;
    data['customerName'] = this.customerName;
    return data;
  }
}
