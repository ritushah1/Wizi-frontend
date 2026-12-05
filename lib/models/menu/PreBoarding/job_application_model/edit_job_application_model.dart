class EditJobApplicationModel {
  int? status;
  Data? data;

  EditJobApplicationModel({this.status, this.data});

  EditJobApplicationModel.fromJson(Map<String, dynamic> json) {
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
  String? jobApplicationID;
  String? firstName;
  String? middleName;
  String? lastName;
  String? userNumber;
  String? email;
  int? jobApplicationStatus;
  String? interViewType;
  String? interViewDate;
  String? interViewTime;
  String? interViewLink;
  String? acceptRemarks;
  String? rejectionRemarks;
  String? resumeAttachment;
  String? candidateComment;
  String? branchMasterID;
  String? interViewBranchMasterID;
  int? preboardingMasterID;
  int? status;
  String? updateBy;
  String? createdAt;
  String? updatedAt;
  int? companyMasterID;
  int? departmentId;
  int? designationId;
  String? jobPostingID;
  String? userNumberCountryMasterID;
  String? employeeType;
  String? nationality;
  String? consultancyName;
  String? jobSource;
  String? consultantEmail;
  CompanyMaster? companyMaster;
  BranchMaster? branchMaster;
  Department? department;
  Designation? designation;
  JobPosting? jobPosting;
  BranchMaster? interviewBranch;
  PreboardingMaster? preboardingMaster;
  CountryMaster? countryMaster;

  Data(
      {this.jobApplicationID,
      this.firstName,
      this.middleName,
      this.lastName,
      this.userNumber,
      this.email,
      this.jobApplicationStatus,
      this.interViewType,
      this.interViewDate,
      this.interViewTime,
      this.interViewLink,
      this.acceptRemarks,
      this.rejectionRemarks,
      this.resumeAttachment,
      this.candidateComment,
      this.branchMasterID,
      this.interViewBranchMasterID,
      this.preboardingMasterID,
      this.status,
      this.updateBy,
      this.createdAt,
      this.updatedAt,
      this.companyMasterID,
      this.departmentId,
      this.designationId,
      this.jobPostingID,
      this.userNumberCountryMasterID,
      this.employeeType,
      this.nationality,
      this.consultancyName,
      this.jobSource,
      this.consultantEmail,
      this.companyMaster,
      this.branchMaster,
      this.department,
      this.designation,
      this.jobPosting,
      this.interviewBranch,
      this.preboardingMaster,
      this.countryMaster});

  Data.fromJson(Map<String, dynamic> json) {
    jobApplicationID = json['jobApplicationID'];
    firstName = json['firstName'];
    middleName = json['middleName'];
    lastName = json['lastName'];
    userNumber = json['userNumber'];
    email = json['email'];
    jobApplicationStatus = json['jobApplicationStatus'];
    interViewType = json['interViewType'];
    interViewDate = json['interViewDate'];
    interViewTime = json['interViewTime'];
    interViewLink = json['interViewLink'];
    acceptRemarks = json['acceptRemarks'];
    rejectionRemarks = json['rejectionRemarks'];
    resumeAttachment = json['resumeAttachment'];
    candidateComment = json['candidateComment'];
    branchMasterID = json['branchMasterID'];
    interViewBranchMasterID = json['interViewBranchMasterID'];
    preboardingMasterID = json['preboardingMasterID'];
    userNumberCountryMasterID = json['userNumberCountryMasterID']?.toString();
    status = json['status'];
    updateBy = json['updateBy']?.toString();
    employeeType = json['employeeType'];
    nationality = json['nationality'];
    consultancyName = json['consultancy_name'];
    jobSource = json['job_source'];
    consultantEmail = json['consultantEmail'];
    createdAt = json['createdAt'];
    updatedAt = json['updatedAt'];
    companyMasterID = json['companyMasterID'];
    departmentId = json['departmentId'];
    designationId = json['designationId'];
    jobPostingID = json['jobPostingID']?.toString();
    companyMaster =
        json['companyMaster'] != null ? new CompanyMaster.fromJson(json['companyMaster']) : null;
    branchMaster =
        json['branchMaster'] != null ? new BranchMaster.fromJson(json['branchMaster']) : null;
    department = json['department'] != null ? new Department.fromJson(json['department']) : null;
    designation =
        json['designation'] != null ? new Designation.fromJson(json['designation']) : null;
    jobPosting = json['jobPosting'] != null ? new JobPosting.fromJson(json['jobPosting']) : null;
    interviewBranch =
        json['interviewBranch'] != null ? new BranchMaster.fromJson(json['interviewBranch']) : null;
    preboardingMaster = json['preboardingMaster'] != null
        ? new PreboardingMaster.fromJson(json['preboardingMaster'])
        : null;
    countryMaster = json['countryMaster'] != null
        ? new CountryMaster.fromJson(json['countryMaster'])
        : null;
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['jobApplicationID'] = this.jobApplicationID;
    data['firstName'] = this.firstName;
    data['middleName'] = this.middleName;
    data['lastName'] = this.lastName;
    data['userNumber'] = this.userNumber;
    data['email'] = this.email;
    data['jobApplicationStatus'] = this.jobApplicationStatus;
    data['interViewType'] = this.interViewType;
    data['interViewDate'] = this.interViewDate;
    data['interViewTime'] = this.interViewTime;
    data['interViewLink'] = this.interViewLink;
    data['acceptRemarks'] = this.acceptRemarks;
    data['rejectionRemarks'] = this.rejectionRemarks;
    data['resumeAttachment'] = this.resumeAttachment;
    data['candidateComment'] = this.candidateComment;
    data['branchMasterID'] = this.branchMasterID;
    data['interViewBranchMasterID'] = this.interViewBranchMasterID;
    data['preboardingMasterID'] = this.preboardingMasterID;
    data['userNumberCountryMasterID'] = this.userNumberCountryMasterID;
    data['status'] = this.status;
    data['updateBy'] = this.updateBy;
    data['employeeType'] = this.employeeType;
    data['nationality'] = this.nationality;
    data['consultancy_name'] = this.consultancyName;
    data['job_source'] = this.jobSource;
    data['consultantEmail'] = this.consultantEmail;
    data['createdAt'] = this.createdAt;
    data['updatedAt'] = this.updatedAt;
    data['companyMasterID'] = this.companyMasterID;
    data['departmentId'] = this.departmentId;
    data['designationId'] = this.designationId;
    data['jobPostingID'] = this.jobPostingID;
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
    if (this.jobPosting != null) {
      data['jobPosting'] = this.jobPosting!.toJson();
    }
    if (this.interviewBranch != null) {
      data['interviewBranch'] = this.interviewBranch!.toJson();
    }
    if (this.preboardingMaster != null) {
      data['preboardingMaster'] = this.preboardingMaster!.toJson();
    }
    if (this.countryMaster != null) {
      data['countryMaster'] = this.countryMaster!.toJson();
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
  String? branchAddress;

  BranchMaster({this.branchMasterID, this.branchName, this.branchCode, this.branchAddress});

  BranchMaster.fromJson(Map<String, dynamic> json) {
    branchMasterID = json['branchMasterID'];
    branchName = json['branchName'];
    branchCode = json['branchCode'];
    branchAddress = json['branchAddress'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['branchMasterID'] = this.branchMasterID;
    data['branchName'] = this.branchName;
    data['branchCode'] = this.branchCode;
    data['branchAddress'] = this.branchAddress;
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

class JobPosting {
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
  int? jobRoleClassificationID;
  JobRoleClassification? jobRoleClassification;

  JobPosting(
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
      this.jobRoleClassificationID,
      this.jobRoleClassification});

  JobPosting.fromJson(Map<String, dynamic> json) {
    jobPostingID = json['jobPostingID']?.toString();
    jobTitle = json['jobTitle'];
    employmentType = json['employmentType'] ?? json['jobType'];
    jobDescription = json['jobDescription'];
    jobLocation = json['jobLocation'];
    requirements = json['requirements'];
    lastApplicableDate = json['lastApplicableDate'];
    minSalary = json['minSalary']?.toString();
    maxSalary = json['maxSalary']?.toString();
    noOfPosition = json['noOfPosition']?.toString();
    jobRoleClassificationID = json['jobRoleClassificationID'];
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
    data['jobRoleClassificationID'] = this.jobRoleClassificationID;
    if (this.jobRoleClassification != null) {
      data['jobRoleClassification'] = this.jobRoleClassification!.toJson();
    }
    return data;
  }
}

class JobRoleClassification {
  int? jobRoleClassificationID;
  String? jobRoleClassificationName;

  JobRoleClassification({this.jobRoleClassificationID, this.jobRoleClassificationName});

  JobRoleClassification.fromJson(Map<String, dynamic> json) {
    jobRoleClassificationID = json['jobRoleClassificationID'];
    jobRoleClassificationName = json['jobRoleClassificationName'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['jobRoleClassificationID'] = this.jobRoleClassificationID;
    data['jobRoleClassificationName'] = this.jobRoleClassificationName;
    return data;
  }
}

class CountryMaster {
  String? countryName;
  String? countryCode;

  CountryMaster({this.countryName, this.countryCode});

  CountryMaster.fromJson(Map<String, dynamic> json) {
    countryName = json['countryName'];
    countryCode = json['countryCode'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['countryName'] = this.countryName;
    data['countryCode'] = this.countryCode;
    return data;
  }
}

class PreboardingMaster {
  int? preboardingMasterID;
  String? preboardingMasterName;
  int? companyMasterID;

  PreboardingMaster({this.preboardingMasterID, this.preboardingMasterName, this.companyMasterID});

  PreboardingMaster.fromJson(Map<String, dynamic> json) {
    preboardingMasterID = json['preboardingMasterID'];
    preboardingMasterName = json['preboardingMasterName'];
    companyMasterID = json['companyMasterID'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['preboardingMasterID'] = this.preboardingMasterID;
    data['preboardingMasterName'] = this.preboardingMasterName;
    data['companyMasterID'] = this.companyMasterID;
    return data;
  }
}
