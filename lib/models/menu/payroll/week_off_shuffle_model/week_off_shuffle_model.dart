class WeekOffShuffleModel {
  int? status;
  List<Data>? data;
  int? totalcount;

  WeekOffShuffleModel({this.status, this.data, this.totalcount});

  WeekOffShuffleModel.fromJson(Map<String, dynamic> json) {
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
  int? weekoffShuffleId;
  int? userMasterID;
  String? weekoffShuffled;
  String? shuffled;
  String? remarks;
  int? status;
  int? createBy;
  String? createdAt;
  String? updatedAt;
  String? userMasterUserNumber;
  String? userMasterDisplayName;
  int? userMasterUserMasterID;
  int? userMasterEmployeeDesignationsEmployeeDesignationID;
  int? userMasterEmployeeDesignationsDesignationID;
  int? userMasterEmployeeDesignationsDesignationDesignationId;
  String? userMasterEmployeeDesignationsDesignationDesignationName;
  int? userMasterEmployeeDepartmentsEmployeeDepartmentID;
  int? userMasterEmployeeDepartmentsDepartmentID;
  int? userMasterEmployeeDepartmentsDepartmentDepartmentId;
  String? userMasterEmployeeDepartmentsDepartmentDepartmentName;
  int? userMasterEmployeeBranchesEmployeeBranchID;
  int? userMasterEmployeeBranchesBranchID;
  int? userMasterEmployeeBranchesBranchMasterBranchMasterID;
  String? userMasterEmployeeBranchesBranchMasterBranchName;
  int? userMasterEmployeeJoiningDetailsEmployeeJoiningDetailId;
  String? userMasterEmployeeJoiningDetailsEmployeeCode;
  int? userMasterEmployeeWorkingAreasId;
  int? userMasterEmployeeWorkingAreasWorkingAreaId;
  String? userMasterEmployeeWorkingAreasWorkingAreaWorkingAreaName;

  Data(
      {this.weekoffShuffleId,
        this.userMasterID,
        this.weekoffShuffled,
        this.shuffled,
        this.remarks,
        this.status,
        this.createBy,
        this.createdAt,
        this.updatedAt,
        this.userMasterUserNumber,
        this.userMasterDisplayName,
        this.userMasterUserMasterID,
        this.userMasterEmployeeDesignationsEmployeeDesignationID,
        this.userMasterEmployeeDesignationsDesignationID,
        this.userMasterEmployeeDesignationsDesignationDesignationId,
        this.userMasterEmployeeDesignationsDesignationDesignationName,
        this.userMasterEmployeeDepartmentsEmployeeDepartmentID,
        this.userMasterEmployeeDepartmentsDepartmentID,
        this.userMasterEmployeeDepartmentsDepartmentDepartmentId,
        this.userMasterEmployeeDepartmentsDepartmentDepartmentName,
        this.userMasterEmployeeBranchesEmployeeBranchID,
        this.userMasterEmployeeBranchesBranchID,
        this.userMasterEmployeeBranchesBranchMasterBranchMasterID,
        this.userMasterEmployeeBranchesBranchMasterBranchName,
        this.userMasterEmployeeJoiningDetailsEmployeeJoiningDetailId,
        this.userMasterEmployeeJoiningDetailsEmployeeCode,
        this.userMasterEmployeeWorkingAreasId,
        this.userMasterEmployeeWorkingAreasWorkingAreaId,
        this.userMasterEmployeeWorkingAreasWorkingAreaWorkingAreaName});

  Data.fromJson(Map<String, dynamic> json) {
    weekoffShuffleId = json['weekoffShuffleId'];
    userMasterID = json['userMasterID'];
    weekoffShuffled = json['weekoffShuffled'];
    shuffled = json['shuffled'];
    remarks = json['remarks'];
    status = json['status'];
    createBy = json['createBy'];
    createdAt = json['createdAt'];
    updatedAt = json['updatedAt'];
    userMasterUserNumber = json['userMaster.userNumber'];
    userMasterDisplayName = json['userMaster.displayName'];
    userMasterUserMasterID = json['userMaster.userMasterID'];
    userMasterEmployeeDesignationsEmployeeDesignationID =
    json['userMaster.employeeDesignations.employeeDesignationID'];
    userMasterEmployeeDesignationsDesignationID =
    json['userMaster.employeeDesignations.designationID'];
    userMasterEmployeeDesignationsDesignationDesignationId =
    json['userMaster.employeeDesignations.designation.designationId'];
    userMasterEmployeeDesignationsDesignationDesignationName =
    json['userMaster.employeeDesignations.designation.designationName'];
    userMasterEmployeeDepartmentsEmployeeDepartmentID =
    json['userMaster.employeeDepartments.employeeDepartmentID'];
    userMasterEmployeeDepartmentsDepartmentID =
    json['userMaster.employeeDepartments.departmentID'];
    userMasterEmployeeDepartmentsDepartmentDepartmentId =
    json['userMaster.employeeDepartments.department.departmentId'];
    userMasterEmployeeDepartmentsDepartmentDepartmentName =
    json['userMaster.employeeDepartments.department.departmentName'];
    userMasterEmployeeBranchesEmployeeBranchID =
    json['userMaster.employeeBranches.employeeBranchID'];
    userMasterEmployeeBranchesBranchID =
    json['userMaster.employeeBranches.branchID'];
    userMasterEmployeeBranchesBranchMasterBranchMasterID =
    json['userMaster.employeeBranches.branchMaster.branchMasterID'];
    userMasterEmployeeBranchesBranchMasterBranchName =
    json['userMaster.employeeBranches.branchMaster.branchName'];
    userMasterEmployeeJoiningDetailsEmployeeJoiningDetailId =
    json['userMaster.employeeJoiningDetails.employeeJoiningDetailId'];
    userMasterEmployeeJoiningDetailsEmployeeCode =
    json['userMaster.employeeJoiningDetails.employeeCode'];
    userMasterEmployeeWorkingAreasId =
    json['userMaster.employeeWorkingAreas.id'];
    userMasterEmployeeWorkingAreasWorkingAreaId =
    json['userMaster.employeeWorkingAreas.workingArea.id'];
    userMasterEmployeeWorkingAreasWorkingAreaWorkingAreaName =
    json['userMaster.employeeWorkingAreas.workingArea.workingAreaName'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['weekoffShuffleId'] = this.weekoffShuffleId;
    data['userMasterID'] = this.userMasterID;
    data['weekoffShuffled'] = this.weekoffShuffled;
    data['shuffled'] = this.shuffled;
    data['remarks'] = this.remarks;
    data['status'] = this.status;
    data['createBy'] = this.createBy;
    data['createdAt'] = this.createdAt;
    data['updatedAt'] = this.updatedAt;
    data['userMaster.userNumber'] = this.userMasterUserNumber;
    data['userMaster.displayName'] = this.userMasterDisplayName;
    data['userMaster.userMasterID'] = this.userMasterUserMasterID;
    data['userMaster.employeeDesignations.employeeDesignationID'] =
        this.userMasterEmployeeDesignationsEmployeeDesignationID;
    data['userMaster.employeeDesignations.designationID'] =
        this.userMasterEmployeeDesignationsDesignationID;
    data['userMaster.employeeDesignations.designation.designationId'] =
        this.userMasterEmployeeDesignationsDesignationDesignationId;
    data['userMaster.employeeDesignations.designation.designationName'] =
        this.userMasterEmployeeDesignationsDesignationDesignationName;
    data['userMaster.employeeDepartments.employeeDepartmentID'] =
        this.userMasterEmployeeDepartmentsEmployeeDepartmentID;
    data['userMaster.employeeDepartments.departmentID'] =
        this.userMasterEmployeeDepartmentsDepartmentID;
    data['userMaster.employeeDepartments.department.departmentId'] =
        this.userMasterEmployeeDepartmentsDepartmentDepartmentId;
    data['userMaster.employeeDepartments.department.departmentName'] =
        this.userMasterEmployeeDepartmentsDepartmentDepartmentName;
    data['userMaster.employeeBranches.employeeBranchID'] =
        this.userMasterEmployeeBranchesEmployeeBranchID;
    data['userMaster.employeeBranches.branchID'] =
        this.userMasterEmployeeBranchesBranchID;
    data['userMaster.employeeBranches.branchMaster.branchMasterID'] =
        this.userMasterEmployeeBranchesBranchMasterBranchMasterID;
    data['userMaster.employeeBranches.branchMaster.branchName'] =
        this.userMasterEmployeeBranchesBranchMasterBranchName;
    data['userMaster.employeeJoiningDetails.employeeJoiningDetailId'] =
        this.userMasterEmployeeJoiningDetailsEmployeeJoiningDetailId;
    data['userMaster.employeeJoiningDetails.employeeCode'] =
        this.userMasterEmployeeJoiningDetailsEmployeeCode;
    data['userMaster.employeeWorkingAreas.id'] =
        this.userMasterEmployeeWorkingAreasId;
    data['userMaster.employeeWorkingAreas.workingArea.id'] =
        this.userMasterEmployeeWorkingAreasWorkingAreaId;
    data['userMaster.employeeWorkingAreas.workingArea.workingAreaName'] =
        this.userMasterEmployeeWorkingAreasWorkingAreaWorkingAreaName;
    return data;
  }
}
