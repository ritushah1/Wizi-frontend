class JobApplicationModel {
  int? status;
  List<Data>? data;
  int? totalcount;

  JobApplicationModel({this.status, this.data, this.totalcount});

  JobApplicationModel.fromJson(Map<String, dynamic> json) {
    status = json['status'];
    if (json['data'] != null) {
      data = <Data>[];
      json['data'].forEach((v) {
        data!.add(new Data.fromJson(v));
      });
    }
    totalcount = json['totalcount'];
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
  String? userNumberCountryMasterID;
  int? status;
  String? updateBy;
  String? employeeType;
  String? nationality;
  String? consultancyName;
  String? jobSource;
  String? consultantEmail;
  String? createdAt;
  String? updatedAt;
  int? companyMasterID;
  int? departmentId;
  int? designationId;
  String? jobPostingID;
  CompanyMaster? companyMaster;
  BranchMaster? branchMaster;
  Department? department;
  Designation? designation;
  JobPosting? jobPosting;
  InterviewBranch? interviewBranch;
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
      this.userNumberCountryMasterID,
      this.status,
      this.updateBy,
      this.employeeType,
      this.nationality,
      this.consultancyName,
      this.jobSource,
      this.consultantEmail,
      this.createdAt,
      this.updatedAt,
      this.companyMasterID,
      this.departmentId,
      this.designationId,
      this.jobPostingID,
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
    userNumberCountryMasterID = json['userNumberCountryMasterID'];
    status = json['status'];
    updateBy = json['updateBy'];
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
    jobPostingID = json['jobPostingID'];
    companyMaster = json['companyMaster'] != null ? new CompanyMaster.fromJson(json['companyMaster']) : null;
    branchMaster = json['branchMaster'] != null ? new BranchMaster.fromJson(json['branchMaster']) : null;
    department = json['department'] != null ? new Department.fromJson(json['department']) : null;
    designation = json['designation'] != null ? new Designation.fromJson(json['designation']) : null;
    jobPosting = json['jobPosting'] != null ? new JobPosting.fromJson(json['jobPosting']) : null;
    interviewBranch = json['interviewBranch'] != null ? new InterviewBranch.fromJson(json['interviewBranch']) : null;
    preboardingMaster =
        json['preboardingMaster'] != null ? new PreboardingMaster.fromJson(json['preboardingMaster']) : null;
    countryMaster = json['countryMaster'] != null ? CountryMaster.fromJson(json['countryMaster']) : null;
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
}

class Department {
  int? departmentId;
  String? departmentName;

  Department({this.departmentId, this.departmentName});

  Department.fromJson(Map<String, dynamic> json) {
    departmentId = json['departmentId'];
    departmentName = json['departmentName'];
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
}

class JobPosting {
  String? jobTitle;
  String? employmentType;
  String? jobLocation;

  JobPosting({this.jobTitle, this.employmentType, this.jobLocation});

  JobPosting.fromJson(Map<String, dynamic> json) {
    jobTitle = json['jobTitle'];
    employmentType = json['employmentType'];
    jobLocation = json['jobLocation'];
  }
}

class InterviewBranch {
  int? branchMasterID;
  String? branchName;
  String? branchCode;
  String? branchAddress;

  InterviewBranch({this.branchMasterID, this.branchName, this.branchCode, this.branchAddress});

  InterviewBranch.fromJson(Map<String, dynamic> json) {
    branchMasterID = json['branchMasterID'];
    branchName = json['branchName'];
    branchCode = json['branchCode'];
    branchAddress = json['branchAddress'];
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
}

class CountryMaster {
  String? countryName;
  String? countryCode;

  CountryMaster({this.countryName, this.countryCode});

  CountryMaster.fromJson(Map<String, dynamic> json) {
    countryName = json['countryName'];
    countryCode = json['countryCode'];
  }
}
