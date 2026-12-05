class HrPreBoardingModel {
  int? status;
  List<Data>? data;
  int? totalcount;

  HrPreBoardingModel({this.status, this.data, this.totalcount});

  HrPreBoardingModel.fromJson(Map<String, dynamic> json) {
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
  int? preboardingID;
  String? firstName;
  String? middleName;
  String? lastName;
  String? userNumber;
  String? dob;
  int? designationID;
  String? preboardingstatus;
  String? status;
  dynamic createBy;
  String? updateBy;
  String? createByIp;
  String? updateByIp;
  String? joiningDate;
  String? ctc;
  String? email;
  String? address;
  String? offerLetter;
  String? offerLetterHTML;
  String? userNumberCountryMasterID;
  String? employeeType;
  String? nationality;
  dynamic jobApplicationID;
  int? acceptanceStatus;
  String? gender;
  int? docUploadStatus;
  String? createdAt;
  String? updatedAt;
  int? companyMasterID;
  int? branchMasterID;
  int? preboardingMasterID;
  int? companyMasterCompanyMasterID;
  String? companyMasterCompanyName;
  String? branchMasterBranchName;
  String? designationDesignationName;
  String? countryMasterCountryName;
  String? countryMasterCountryCode;
  int? updatedByUserDetailsUserMasterID;
  String? updatedByUserDetailsFirstName;
  String? updatedByUserDetailsLastName;
  String? updatedByUserDetailsDisplayName;
  String? updatedByUserDetailsCompanyMasterId;
  String? updatedByUserDetailsEmail;
  String? updatedByUserDetailsUserNumber;
  String? updatedByUserDetailsPhoto;
  String? updatedByUserDetailsDeviceType;
  String? jobApplicationJobApplicationID;
  String? jobApplicationFirstName;
  String? jobApplicationMiddleName;
  String? jobApplicationLastName;
  String? jobApplicationUserNumber;
  String? jobApplicationEmail;
  int? jobApplicationJobApplicationStatus;
  String? jobApplicationInterViewType;
  String? jobApplicationInterViewDate;
  String? jobApplicationInterViewTime;
  String? jobApplicationInterViewLink;
  String? jobApplicationAcceptRemarks;
  String? jobApplicationResumeAttachment;
  String? jobApplicationCandidateComment;
  String? jobApplicationBranchMasterID;
  String? jobApplicationInterViewBranchMasterID;
  int? jobApplicationPreboardingMasterID;
  String? jobApplicationUserNumberCountryMasterID;
  int? jobApplicationStatus;
  String? jobApplicationUpdateBy;
  String? jobApplicationEmployeeType;
  String? jobApplicationNationality;
  String? jobApplicationConsultancyName;
  String? jobApplicationJobSource;
  String? jobApplicationConsultantEmail;
  String? jobApplicationCreatedAt;
  String? jobApplicationUpdatedAt;
  int? jobApplicationCompanyMasterID;
  int? jobApplicationDepartmentId;
  int? jobApplicationDesignationId;
  String? jobApplicationJobPostingID;

  Data(
      {this.preboardingID,
      this.firstName,
      this.middleName,
      this.lastName,
      this.userNumber,
      this.dob,
      this.designationID,
      this.preboardingstatus,
      this.status,
      this.createBy,
      this.updateBy,
      this.createByIp,
      this.updateByIp,
      this.joiningDate,
      this.ctc,
      this.email,
      this.address,
      this.offerLetter,
      this.offerLetterHTML,
      this.userNumberCountryMasterID,
      this.employeeType,
      this.nationality,
      this.jobApplicationID,
      this.acceptanceStatus,
      this.gender,
      this.docUploadStatus,
      this.createdAt,
      this.updatedAt,
      this.companyMasterID,
      this.branchMasterID,
      this.preboardingMasterID,
      this.companyMasterCompanyMasterID,
      this.companyMasterCompanyName,
      this.branchMasterBranchName,
      this.designationDesignationName,
      this.countryMasterCountryName,
      this.countryMasterCountryCode,
      this.updatedByUserDetailsUserMasterID,
      this.updatedByUserDetailsFirstName,
      this.updatedByUserDetailsLastName,
      this.updatedByUserDetailsDisplayName,
      this.updatedByUserDetailsCompanyMasterId,
      this.updatedByUserDetailsEmail,
      this.updatedByUserDetailsUserNumber,
      this.updatedByUserDetailsPhoto,
      this.updatedByUserDetailsDeviceType,
      this.jobApplicationJobApplicationID,
      this.jobApplicationFirstName,
      this.jobApplicationMiddleName,
      this.jobApplicationLastName,
      this.jobApplicationUserNumber,
      this.jobApplicationEmail,
      this.jobApplicationJobApplicationStatus,
      this.jobApplicationInterViewType,
      this.jobApplicationInterViewDate,
      this.jobApplicationInterViewTime,
      this.jobApplicationInterViewLink,
      this.jobApplicationAcceptRemarks,
      this.jobApplicationResumeAttachment,
      this.jobApplicationCandidateComment,
      this.jobApplicationBranchMasterID,
      this.jobApplicationInterViewBranchMasterID,
      this.jobApplicationPreboardingMasterID,
      this.jobApplicationUserNumberCountryMasterID,
      this.jobApplicationStatus,
      this.jobApplicationUpdateBy,
      this.jobApplicationEmployeeType,
      this.jobApplicationNationality,
      this.jobApplicationConsultancyName,
      this.jobApplicationJobSource,
      this.jobApplicationConsultantEmail,
      this.jobApplicationCreatedAt,
      this.jobApplicationUpdatedAt,
      this.jobApplicationCompanyMasterID,
      this.jobApplicationDepartmentId,
      this.jobApplicationDesignationId,
      this.jobApplicationJobPostingID});

  Data.fromJson(Map<String, dynamic> json) {
    preboardingID = json['preboardingID'];
    firstName = json['firstName'];
    middleName = json['middleName'];
    lastName = json['lastName'];
    userNumber = json['userNumber'];
    dob = json['dob'];
    designationID = json['designationID'];
    preboardingstatus = json['preboardingstatus'];
    status = json['status'];
    createBy = json['createBy'];
    updateBy = json['updateBy'];
    createByIp = json['createByIp'];
    updateByIp = json['updateByIp'];
    joiningDate = json['joiningDate'];
    ctc = json['ctc'];
    email = json['email'];
    address = json['address'];
    offerLetter = json['offerLetter'];
    offerLetterHTML = json['offerLetterHTML'];
    userNumberCountryMasterID = json['userNumberCountryMasterID'];
    employeeType = json['employeeType'];
    nationality = json['nationality'];
    jobApplicationID = json['jobApplicationID'];
    acceptanceStatus = json['acceptanceStatus'];
    docUploadStatus = json['docUploadStatus'];
    createdAt = json['createdAt'];
    updatedAt = json['updatedAt'];
    companyMasterID = json['companyMasterID'];
    branchMasterID = json['branchMasterID'];
    preboardingMasterID = json['preboardingMasterID'];
    companyMasterCompanyMasterID = json['companyMaster.companyMasterID'];
    companyMasterCompanyName = json['companyMaster.companyName'];
    branchMasterBranchName = json['branchMaster.branchName'];
    designationDesignationName = json['designation.designationName'];
    countryMasterCountryName = json['countryMaster.countryName'];
    countryMasterCountryCode = json['countryMaster.countryCode'];

    updatedByUserDetailsUserMasterID = json['updatedByUserDetails.userMasterID'];
    updatedByUserDetailsFirstName = json['updatedByUserDetails.firstName'];
    updatedByUserDetailsLastName = json['updatedByUserDetails.lastName'];
    updatedByUserDetailsDisplayName = json['updatedByUserDetails.displayName'];
    updatedByUserDetailsCompanyMasterId = json['updatedByUserDetails.companyMasterId'];
    updatedByUserDetailsEmail = json['updatedByUserDetails.email'];
    updatedByUserDetailsUserNumber = json['updatedByUserDetails.userNumber'];
    updatedByUserDetailsPhoto = json['updatedByUserDetails.photo'];
    updatedByUserDetailsDeviceType = json['updatedByUserDetails.deviceType'];
    jobApplicationJobApplicationID = json['jobApplication.jobApplicationID'];
    jobApplicationFirstName = json['jobApplication.firstName'];
    jobApplicationMiddleName = json['jobApplication.middleName'];
    jobApplicationLastName = json['jobApplication.lastName'];
    jobApplicationUserNumber = json['jobApplication.userNumber'];
    jobApplicationEmail = json['jobApplication.email'];
    jobApplicationJobApplicationStatus = json['jobApplication.jobApplicationStatus'];
    jobApplicationInterViewType = json['jobApplication.interViewType'];
    jobApplicationInterViewDate = json['jobApplication.interViewDate'];
    jobApplicationInterViewTime = json['jobApplication.interViewTime'];
    jobApplicationInterViewLink = json['jobApplication.interViewLink'];
    jobApplicationAcceptRemarks = json['jobApplication.acceptRemarks'];
    jobApplicationResumeAttachment = json['jobApplication.resumeAttachment'];
    jobApplicationCandidateComment = json['jobApplication.candidateComment'];
    jobApplicationBranchMasterID = json['jobApplication.branchMasterID'];
    jobApplicationInterViewBranchMasterID = json['jobApplication.interViewBranchMasterID'];
    jobApplicationPreboardingMasterID = json['jobApplication.preboardingMasterID'];
    jobApplicationUserNumberCountryMasterID = json['jobApplication.userNumberCountryMasterID'];
    jobApplicationStatus = json['jobApplication.status'];
    jobApplicationUpdateBy = json['jobApplication.updateBy'];

    jobApplicationEmployeeType = json['jobApplication.employeeType'];
    jobApplicationNationality = json['jobApplication.nationality'];
    jobApplicationConsultancyName = json['jobApplication.consultancy_name'];
    jobApplicationJobSource = json['jobApplication.job_source'];
    jobApplicationConsultantEmail = json['jobApplication.consultantEmail'];
    jobApplicationCreatedAt = json['jobApplication.createdAt'];
    jobApplicationUpdatedAt = json['jobApplication.updatedAt'];
    jobApplicationCompanyMasterID = json['jobApplication.companyMasterID'];
    jobApplicationDepartmentId = json['jobApplication.departmentId'];
    jobApplicationDesignationId = json['jobApplication.designationId'];
    jobApplicationJobPostingID = json['jobApplication.jobPostingID'];
  }
}
