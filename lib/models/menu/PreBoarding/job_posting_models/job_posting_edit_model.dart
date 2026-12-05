class JobPostingEditDataModel {
  int? status;
  Data? data;

  JobPostingEditDataModel({this.status, this.data});

  JobPostingEditDataModel.fromJson(Map<String, dynamic> json) {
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
  String? jobPostingID;
  String? jobTitle;
  String? employmentType;
  String? jobDescription;
  String? jobLocation;
  String? requirements;
  String? lastApplicableDate;
  String? minSalary;
  String? maxSalary;
  String? noOfPosition;
  String? secretKey;
  int? status;
  int? createBy;
  int? updateBy;
  String? createdAt;
  String? updatedAt;
  int? companyMasterID;
  int? branchMasterID;
  int? departmentId;
  int? designationId;
  int? jobRoleClassificationID;
  CompanyMaster? companyMaster;
  BranchMaster? branchMaster;
  Department? department;
  Designation? designation;
  JobRoleClassification? jobRoleClassification;

  Data(
      {this.jobPostingID,
      this.jobTitle,
      this.employmentType,
      this.jobDescription,
      this.jobLocation,
      this.requirements,
      this.lastApplicableDate,
      this.minSalary,
      this.maxSalary,
      this.noOfPosition,
      this.secretKey,
      this.status,
      this.createBy,
      this.updateBy,
      this.createdAt,
      this.updatedAt,
      this.companyMasterID,
      this.branchMasterID,
      this.departmentId,
      this.designationId,
      this.jobRoleClassificationID,
      this.companyMaster,
      this.branchMaster,
      this.department,
      this.designation,
      this.jobRoleClassification});

  Data.fromJson(Map<String, dynamic> json) {
    jobPostingID = json['jobPostingID'];
    jobTitle = json['jobTitle'];
    employmentType = json['employmentType'];
    jobDescription = json['jobDescription'];
    jobLocation = json['jobLocation'];
    requirements = json['requirements'];
    lastApplicableDate = json['lastApplicableDate'];
    minSalary = json['minSalary'];
    maxSalary = json['maxSalary'];
    noOfPosition = json['noOfPosition'];
    secretKey = json['secretKey'];
    status = json['status'];
    createBy = json['createBy'];
    updateBy = json['updateBy'];
    createdAt = json['createdAt'];
    updatedAt = json['updatedAt'];
    companyMasterID = json['companyMasterID'];
    branchMasterID = json['branchMasterID'];
    departmentId = json['departmentId'];
    designationId = json['designationId'];
    jobRoleClassificationID = json['jobRoleClassificationID'];
    companyMaster = json['companyMaster'] != null
        ? new CompanyMaster.fromJson(json['companyMaster'])
        : null;
    branchMaster = json['branchMaster'] != null
        ? new BranchMaster.fromJson(json['branchMaster'])
        : null;
    department = json['department'] != null
        ? new Department.fromJson(json['department'])
        : null;
    designation = json['designation'] != null
        ? new Designation.fromJson(json['designation'])
        : null;
    jobRoleClassification = json['jobRoleClassification'] != null
        ? new JobRoleClassification.fromJson(json['jobRoleClassification'])
        : null;
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['jobPostingID'] = this.jobPostingID;
    data['jobTitle'] = this.jobTitle;
    data['employmentType'] = this.employmentType;
    data['jobDescription'] = this.jobDescription;
    data['jobLocation'] = this.jobLocation;
    data['requirements'] = this.requirements;
    data['lastApplicableDate'] = this.lastApplicableDate;
    data['minSalary'] = this.minSalary;
    data['maxSalary'] = this.maxSalary;
    data['noOfPosition'] = this.noOfPosition;
    data['secretKey'] = this.secretKey;
    data['status'] = this.status;
    data['createBy'] = this.createBy;
    data['updateBy'] = this.updateBy;
    data['createdAt'] = this.createdAt;
    data['updatedAt'] = this.updatedAt;
    data['companyMasterID'] = this.companyMasterID;
    data['branchMasterID'] = this.branchMasterID;
    data['departmentId'] = this.departmentId;
    data['designationId'] = this.designationId;
    data['jobRoleClassificationID'] = this.jobRoleClassificationID;
    if (this.companyMaster != null) {
      data['companyMaster'] = this.companyMaster!.toJson();
    }
    if (this.branchMaster != null) {
      data['branchMaster'] = this.branchMaster!.toJson();
    }
    if (this.department != null) {
      data['department'] = this.department!.toJson();
    }
    if (this.designation != null) {
      data['designation'] = this.designation!.toJson();
    }
    if (this.jobRoleClassification != null) {
      data['jobRoleClassification'] = this.jobRoleClassification!.toJson();
    }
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

class BranchMaster {
  int? branchMasterID;
  String? branchName;
  String? branchCode;

  BranchMaster({this.branchMasterID, this.branchName, this.branchCode});

  BranchMaster.fromJson(Map<String, dynamic> json) {
    branchMasterID = json['branchMasterID'];
    branchName = json['branchName'];
    branchCode = json['branchCode'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['branchMasterID'] = this.branchMasterID;
    data['branchName'] = this.branchName;
    data['branchCode'] = this.branchCode;
    return data;
  }
}

class Department {
  int? departmentId;
  String? departmentName;

  Department({this.departmentId, this.departmentName});

  Department.fromJson(Map<String, dynamic> json) {
    departmentId = json['departmentId'];
    departmentName = json['departmentName'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['departmentId'] = this.departmentId;
    data['departmentName'] = this.departmentName;
    return data;
  }
}

class Designation {
  int? designationId;
  String? designationName;

  Designation({this.designationId, this.designationName});

  Designation.fromJson(Map<String, dynamic> json) {
    designationId = json['designationId'];
    designationName = json['designationName'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['designationId'] = this.designationId;
    data['designationName'] = this.designationName;
    return data;
  }
}

class JobRoleClassification {
  int? jobRoleClassificationID;
  String? jobRoleClassificationName;
  String? jobRoleClassificationDescription;

  JobRoleClassification(
      {this.jobRoleClassificationID,
      this.jobRoleClassificationName,
      this.jobRoleClassificationDescription});

  JobRoleClassification.fromJson(Map<String, dynamic> json) {
    jobRoleClassificationID = json['jobRoleClassificationID'];
    jobRoleClassificationName = json['jobRoleClassificationName'];
    jobRoleClassificationDescription = json['jobRoleClassificationDescription'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['jobRoleClassificationID'] = this.jobRoleClassificationID;
    data['jobRoleClassificationName'] = this.jobRoleClassificationName;
    data['jobRoleClassificationDescription'] =
        this.jobRoleClassificationDescription;
    return data;
  }
}
