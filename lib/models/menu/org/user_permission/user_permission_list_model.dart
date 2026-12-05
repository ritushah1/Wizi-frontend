class UserPermissionListModel {
  int? status;
  List<Data>? data;
  int? totalcount;

  UserPermissionListModel({this.status, this.data, this.totalcount});

  UserPermissionListModel.fromJson(Map<String, dynamic> json) {
    status = json['status'];
    if (json['data'] != null) {
      data = <Data>[];
      json['data'].forEach((v) {
        data!.add(Data.fromJson(v));
      });
    }
    totalcount = json['totalcount'];
  }
}

class Data {
  int? userMasterID;
  String? displayName;
  String? userNumber;
  String? photo;
  String? firebaseToken;
  String? deviceType;
  List<UserRoles>? userRoles;
  List<EmpDesig>? empDesig;
  List<EmpDept>? empDept;
  List<EmpBranch>? empBranch;
  List<EmpJoin>? empJoin;

  Data(
      {this.userMasterID,
      this.displayName,
      this.userNumber,
      this.photo,
      this.firebaseToken,
      this.deviceType,
      this.userRoles,
      this.empDesig,
      this.empDept,
      this.empBranch,
      this.empJoin});

  Data.fromJson(Map<String, dynamic> json) {
    userMasterID = json['userMasterID'];
    displayName = json['displayName'];
    userNumber = json['userNumber'];
    photo = json['photo'];
    firebaseToken = json['firebaseToken'];
    deviceType = json['deviceType'];
    if (json['userRoles'] != null) {
      userRoles = <UserRoles>[];
      json['userRoles'].forEach((v) {
        userRoles!.add(UserRoles.fromJson(v));
      });
    }
    if (json['emp_desig'] != null) {
      empDesig = <EmpDesig>[];
      json['emp_desig'].forEach((v) {
        empDesig!.add(EmpDesig.fromJson(v));
      });
    }
    if (json['emp_dept'] != null) {
      empDept = <EmpDept>[];
      json['emp_dept'].forEach((v) {
        empDept!.add(EmpDept.fromJson(v));
      });
    }
    if (json['emp_branch'] != null) {
      empBranch = <EmpBranch>[];
      json['emp_branch'].forEach((v) {
        empBranch!.add(EmpBranch.fromJson(v));
      });
    }
    if (json['emp_join'] != null) {
      empJoin = <EmpJoin>[];
      json['emp_join'].forEach((v) {
        empJoin!.add(EmpJoin.fromJson(v));
      });
    }
  }
}

class UserRoles {
  int? roleMasterID;
  RoleMaster? roleMaster;
  CreateByUser? createByUser;

  UserRoles({this.roleMasterID, this.roleMaster, this.createByUser});

  UserRoles.fromJson(Map<String, dynamic> json) {
    roleMasterID = json['roleMasterID'];
    roleMaster = json['roleMaster'] != null
        ? RoleMaster.fromJson(json['roleMaster'])
        : null;
    createByUser = json['createByUser'] != null
        ? CreateByUser.fromJson(json['createByUser'])
        : null;
  }
}

class RoleMaster {
  String? roleName;

  RoleMaster({this.roleName});

  RoleMaster.fromJson(Map<String, dynamic> json) {
    roleName = json['roleName'];
  }
}

class CreateByUser {
  String? displayName;

  CreateByUser({this.displayName});

  CreateByUser.fromJson(Map<String, dynamic> json) {
    displayName = json['displayName'];
  }
}

class EmpDesig {
  int? designationID;
  Designation? designation;

  EmpDesig({this.designationID, this.designation});

  EmpDesig.fromJson(Map<String, dynamic> json) {
    designationID = json['designationID'];
    designation = json['designation'] != null
        ? Designation.fromJson(json['designation'])
        : null;
  }
}

class Designation {
  String? designationName;

  Designation({this.designationName});

  Designation.fromJson(Map<String, dynamic> json) {
    designationName = json['designationName'];
  }
}

class EmpDept {
  int? departmentID;
  Department? department;

  EmpDept({this.departmentID, this.department});

  EmpDept.fromJson(Map<String, dynamic> json) {
    departmentID = json['departmentID'];
    department = json['department'] != null
        ? Department.fromJson(json['department'])
        : null;
  }
}

class Department {
  String? departmentName;

  Department({this.departmentName});

  Department.fromJson(Map<String, dynamic> json) {
    departmentName = json['departmentName'];
  }
}

class EmpBranch {
  int? branchID;
  BranchMaster? branchMaster;

  EmpBranch({this.branchID, this.branchMaster});

  EmpBranch.fromJson(Map<String, dynamic> json) {
    branchID = json['branchID'];
    branchMaster = json['branchMaster'] != null
        ? BranchMaster.fromJson(json['branchMaster'])
        : null;
  }
}

class BranchMaster {
  String? branchName;

  BranchMaster({this.branchName});

  BranchMaster.fromJson(Map<String, dynamic> json) {
    branchName = json['branchName'];
  }
}

class EmpJoin {
  String? employeeCode;

  EmpJoin({this.employeeCode});

  EmpJoin.fromJson(Map<String, dynamic> json) {
    employeeCode = json['employeeCode'];
  }
}
