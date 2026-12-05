import 'package:flutter/material.dart';
import 'package:hrms/base/common_methods.dart';

class EmployeeOnboardModel {
  int? status;
  Data? data;
  List<PreboardingCustomize>? preboardingCustomize;

  EmployeeOnboardModel({this.status, this.data, this.preboardingCustomize});

  EmployeeOnboardModel.fromJson(Map<String, dynamic> json) {
    status = json['status'];
    data = json['data'] != null ? new Data.fromJson(json['data']) : null;
    if (json['preboardingCustomize'] != null) {
      preboardingCustomize = <PreboardingCustomize>[];
      json['preboardingCustomize'].forEach((v) {
        preboardingCustomize!.add(new PreboardingCustomize.fromJson(v));
      });
    }
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['status'] = this.status;
    if (this.data != null) {
      data['data'] = this.data!.toJson();
    }
    if (this.preboardingCustomize != null) {
      data['preboardingCustomize'] = this.preboardingCustomize!.map((v) => v.toJson()).toList();
    }
    return data;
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
  String? userNumberCountryMasterID;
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
  String? employeeType;
  String? nationality;
  int? acceptanceStatus;
  int? docUploadStatus;
  String? createdAt;
  String? updatedAt;
  int? companyMasterID;
  int? branchMasterID;
  int? preboardingMasterID;
  CompanyMaster? companyMaster;
  Designation? designation;
  BranchMaster? branchMaster;
  PreboardingMaster? preboardingMaster;

  Data(
      {this.preboardingID,
      this.firstName,
      this.middleName,
      this.lastName,
      this.userNumber,
      this.dob,
      this.designationID,
      this.userNumberCountryMasterID,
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
      this.employeeType,
      this.nationality,
      this.acceptanceStatus,
      this.docUploadStatus,
      this.createdAt,
      this.updatedAt,
      this.companyMasterID,
      this.branchMasterID,
      this.preboardingMasterID,
      this.companyMaster,
      this.designation,
      this.branchMaster,
      this.preboardingMaster});

  Data.fromJson(Map<String, dynamic> json) {
    preboardingID = json['preboardingID'];
    firstName = json['firstName'];
    middleName = json['middleName'];
    lastName = json['lastName'];
    userNumber = json['userNumber'];
    dob = json['dob'];
    designationID = json['designationID'];
    userNumberCountryMasterID = json['userNumberCountryMasterID'];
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
    acceptanceStatus = json['acceptanceStatus'];
    docUploadStatus = json['docUploadStatus'];
    createdAt = json['createdAt'];
    updatedAt = json['updatedAt'];
    companyMasterID = json['companyMasterID'];
    branchMasterID = json['branchMasterID'];
    preboardingMasterID = json['preboardingMasterID'];
    companyMaster = json['companyMaster'] != null ? new CompanyMaster.fromJson(json['companyMaster']) : null;
    designation = json['designation'] != null ? new Designation.fromJson(json['designation']) : null;
    branchMaster = json['branchMaster'] != null ? new BranchMaster.fromJson(json['branchMaster']) : null;
    preboardingMaster =
        json['preboardingMaster'] != null ? new PreboardingMaster.fromJson(json['preboardingMaster']) : null;
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['preboardingID'] = this.preboardingID;
    data['firstName'] = this.firstName;
    data['middleName'] = this.middleName;
    data['lastName'] = this.lastName;
    data['userNumber'] = this.userNumber;
    data['dob'] = this.dob;
    data['designationID'] = this.designationID;
    data['userNumberCountryMasterID'] = this.userNumberCountryMasterID;

    data['preboardingstatus'] = this.preboardingstatus;
    data['status'] = this.status;
    data['createBy'] = this.createBy;
    data['updateBy'] = this.updateBy;
    data['createByIp'] = this.createByIp;
    data['updateByIp'] = this.updateByIp;
    data['joiningDate'] = this.joiningDate;
    data['ctc'] = this.ctc;
    data['email'] = this.email;
    data['address'] = this.address;
    data['offerLetter'] = this.offerLetter;
    data['offerLetterHTML'] = this.offerLetterHTML;
    data['userNumberCountryMasterID'] = this.userNumberCountryMasterID;
    data['employeeType'] = this.employeeType;
    data['nationality'] = this.nationality;
    data['acceptanceStatus'] = this.acceptanceStatus;
    data['docUploadStatus'] = this.docUploadStatus;
    data['createdAt'] = this.createdAt;
    data['updatedAt'] = this.updatedAt;
    data['companyMasterID'] = this.companyMasterID;
    data['branchMasterID'] = this.branchMasterID;
    data['preboardingMasterID'] = this.preboardingMasterID;
    if (this.companyMaster != null) {
      data['companyMaster'] = this.companyMaster!.toJson();
    }
    if (this.designation != null) {
      data['designation'] = this.designation!.toJson();
    }
    if (this.branchMaster != null) {
      data['branchMaster'] = this.branchMaster!.toJson();
    }
    if (this.preboardingMaster != null) {
      data['preboardingMaster'] = this.preboardingMaster!.toJson();
    }
    return data;
  }
}

class CompanyMaster {
  int? companyMasterID;
  String? companyName;
  String? companyAddress;
  String? companyWebsite;
  String? companyEmail;
  String? companyLogo;
  String? cpName;
  String? cpMobileNo;
  String? cpEmail;
  String? parentCompanyMasterID;
  String? subCompanyRequired;
  String? status;
  String? employeeCodePattern;
  dynamic expenseDatePicker;
  String? otp;
  String? createBy;
  String? updateBy;
  String? createByIp;
  String? updateByIp;
  String? panNumber;
  String? tanNumber;
  String? companyDescription;
  String? employeeCodeType;
  dynamic authorizedSignature;
  String? createdAt;
  String? updatedAt;
  int? cityMasterID;
  int? companyTypeid;

  CompanyMaster(
      {this.companyMasterID,
      this.companyName,
      this.companyAddress,
      this.companyWebsite,
      this.companyEmail,
      this.companyLogo,
      this.cpName,
      this.cpMobileNo,
      this.cpEmail,
      this.parentCompanyMasterID,
      this.subCompanyRequired,
      this.status,
      this.employeeCodePattern,
      this.expenseDatePicker,
      this.otp,
      this.createBy,
      this.updateBy,
      this.createByIp,
      this.updateByIp,
      this.panNumber,
      this.tanNumber,
      this.companyDescription,
      this.employeeCodeType,
      this.authorizedSignature,
      this.createdAt,
      this.updatedAt,
      this.cityMasterID,
      this.companyTypeid});

  CompanyMaster.fromJson(Map<String, dynamic> json) {
    companyMasterID = json['companyMasterID'];
    companyName = json['companyName'];
    companyAddress = json['companyAddress'];
    companyWebsite = json['companyWebsite'];
    companyEmail = json['companyEmail'];
    companyLogo = json['companyLogo'];
    cpName = json['cpName'];
    cpMobileNo = json['cpMobileNo'];
    cpEmail = json['cpEmail'];
    parentCompanyMasterID = json['parentCompanyMasterID'];
    subCompanyRequired = json['subCompanyRequired'];
    status = json['status'];
    employeeCodePattern = json['employeeCodePattern'];
    expenseDatePicker = json['expenseDatePicker'];
    otp = json['otp'];
    createBy = json['createBy'];
    updateBy = json['updateBy'];
    createByIp = json['createByIp'];
    updateByIp = json['updateByIp'];
    panNumber = json['panNumber'];
    tanNumber = json['tanNumber'];
    companyDescription = json['companyDescription'];
    employeeCodeType = json['employeeCodeType'];
    authorizedSignature = json['authorizedSignature'];
    createdAt = json['createdAt'];
    updatedAt = json['updatedAt'];
    cityMasterID = json['cityMasterID'];
    companyTypeid = json['companyTypeid'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['companyMasterID'] = this.companyMasterID;
    data['companyName'] = this.companyName;
    data['companyAddress'] = this.companyAddress;
    data['companyWebsite'] = this.companyWebsite;
    data['companyEmail'] = this.companyEmail;
    data['companyLogo'] = this.companyLogo;
    data['cpName'] = this.cpName;
    data['cpMobileNo'] = this.cpMobileNo;
    data['cpEmail'] = this.cpEmail;
    data['parentCompanyMasterID'] = this.parentCompanyMasterID;
    data['subCompanyRequired'] = this.subCompanyRequired;
    data['status'] = this.status;
    data['employeeCodePattern'] = this.employeeCodePattern;
    data['expenseDatePicker'] = this.expenseDatePicker;
    data['otp'] = this.otp;
    data['createBy'] = this.createBy;
    data['updateBy'] = this.updateBy;
    data['createByIp'] = this.createByIp;
    data['updateByIp'] = this.updateByIp;
    data['panNumber'] = this.panNumber;
    data['tanNumber'] = this.tanNumber;
    data['companyDescription'] = this.companyDescription;
    data['employeeCodeType'] = this.employeeCodeType;
    data['authorizedSignature'] = this.authorizedSignature;
    data['createdAt'] = this.createdAt;
    data['updatedAt'] = this.updatedAt;
    data['cityMasterID'] = this.cityMasterID;
    data['companyTypeid'] = this.companyTypeid;
    return data;
  }
}

class Designation {
  int? designationId;
  String? designationName;
  int? companyMasterID;
  String? jobdescription;
  String? status;

  Designation({
    this.designationId,
    this.designationName,
    this.companyMasterID,
    this.jobdescription,
    this.status,
  });

  Designation.fromJson(Map<String, dynamic> json) {
    designationId = json['designationId'];
    designationName = json['designationName'];
    companyMasterID = json['companyMasterID'];
    jobdescription = json['jobdescription'];
    status = json['status'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['designationId'] = this.designationId;
    data['designationName'] = this.designationName;
    data['companyMasterID'] = this.companyMasterID;
    data['jobdescription'] = this.jobdescription;
    data['status'] = this.status;
    return data;
  }
}

class BranchMaster {
  int? branchMasterID;
  String? branchName;
  String? branchCode;
  String? branchAddress;
  String? latitude;
  String? longitude;
  dynamic radius;
  int? status;
  String? createBy;
  dynamic updateBy;
  dynamic createByIp;
  dynamic updateByIp;
  String? gstNumber;
  String? lwfNumber;
  String? professionaltaxNumber;
  String? pfNumber;
  String? esicNumber;
  String? createdAt;
  String? updatedAt;
  int? cityMasterID;
  int? companyMasterID;

  BranchMaster(
      {this.branchMasterID,
      this.branchName,
      this.branchCode,
      this.branchAddress,
      this.latitude,
      this.longitude,
      this.radius,
      this.status,
      this.createBy,
      this.updateBy,
      this.createByIp,
      this.updateByIp,
      this.gstNumber,
      this.lwfNumber,
      this.professionaltaxNumber,
      this.pfNumber,
      this.esicNumber,
      this.createdAt,
      this.updatedAt,
      this.cityMasterID,
      this.companyMasterID});

  BranchMaster.fromJson(Map<String, dynamic> json) {
    branchMasterID = json['branchMasterID'];
    branchName = json['branchName'];
    branchCode = json['branchCode'];
    branchAddress = json['branchAddress'];
    latitude = json['latitude'];
    longitude = json['longitude'];
    radius = json['radius'];
    status = json['status'];
    createBy = json['createBy'];
    updateBy = json['updateBy'];
    createByIp = json['createByIp'];
    updateByIp = json['updateByIp'];
    gstNumber = json['gstNumber'];
    lwfNumber = json['lwfNumber'];
    professionaltaxNumber = json['professionaltaxNumber'];
    pfNumber = json['pfNumber'];
    esicNumber = json['esicNumber'];
    createdAt = json['createdAt'];
    updatedAt = json['updatedAt'];
    cityMasterID = json['cityMasterID'];
    companyMasterID = json['companyMasterID'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['branchMasterID'] = this.branchMasterID;
    data['branchName'] = this.branchName;
    data['branchCode'] = this.branchCode;
    data['branchAddress'] = this.branchAddress;
    data['latitude'] = this.latitude;
    data['longitude'] = this.longitude;
    data['radius'] = this.radius;
    data['status'] = this.status;
    data['createBy'] = this.createBy;
    data['updateBy'] = this.updateBy;
    data['createByIp'] = this.createByIp;
    data['updateByIp'] = this.updateByIp;
    data['gstNumber'] = this.gstNumber;
    data['lwfNumber'] = this.lwfNumber;
    data['professionaltaxNumber'] = this.professionaltaxNumber;
    data['pfNumber'] = this.pfNumber;
    data['esicNumber'] = this.esicNumber;
    data['createdAt'] = this.createdAt;
    data['updatedAt'] = this.updatedAt;
    data['cityMasterID'] = this.cityMasterID;
    data['companyMasterID'] = this.companyMasterID;
    return data;
  }
}

class PreboardingMaster {
  int? preboardingMasterID;
  String? preboardingMasterName;
  dynamic preboardingMasterDescription;
  dynamic jobDescription;
  String? status;
  String? createBy;
  String? updateBy;
  String? createByIp;
  String? updateByIp;
  String? createdAt;
  String? updatedAt;
  int? companyMasterID;

  PreboardingMaster(
      {this.preboardingMasterID,
      this.preboardingMasterName,
      this.preboardingMasterDescription,
      this.jobDescription,
      this.status,
      this.createBy,
      this.updateBy,
      this.createByIp,
      this.updateByIp,
      this.createdAt,
      this.updatedAt,
      this.companyMasterID});

  PreboardingMaster.fromJson(Map<String, dynamic> json) {
    preboardingMasterID = json['preboardingMasterID'];
    preboardingMasterName = json['preboardingMasterName'];
    preboardingMasterDescription = json['preboardingMasterDescription'];
    jobDescription = json['jobDescription'];
    status = json['status'];
    createBy = json['createBy'];
    updateBy = json['updateBy'];
    createByIp = json['createByIp'];
    updateByIp = json['updateByIp'];
    createdAt = json['createdAt'];
    updatedAt = json['updatedAt'];
    companyMasterID = json['companyMasterID'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['preboardingMasterID'] = this.preboardingMasterID;
    data['preboardingMasterName'] = this.preboardingMasterName;
    data['preboardingMasterDescription'] = this.preboardingMasterDescription;
    data['jobDescription'] = this.jobDescription;
    data['status'] = this.status;
    data['createBy'] = this.createBy;
    data['updateBy'] = this.updateBy;
    data['createByIp'] = this.createByIp;
    data['updateByIp'] = this.updateByIp;
    data['createdAt'] = this.createdAt;
    data['updatedAt'] = this.updatedAt;
    data['companyMasterID'] = this.companyMasterID;
    return data;
  }
}

class PreboardingCustomize {
  final TextEditingController docNumber = TextEditingController();
  final TextEditingController docName = TextEditingController();
  AttachmentsToSend? attachmentFront;
  AttachmentsToSend? attachmentBack;
  String? value;
  String? documentNumber;
  String? docFrontPhoto;
  String? docBackPhoto;
  String? preboardingFormCustomizeInputType;
  bool? preboardingFormCustomizeIsRequired;

  PreboardingCustomize({
    this.value,
    this.documentNumber,
    this.docFrontPhoto,
    this.docBackPhoto,
    this.preboardingFormCustomizeInputType,
    this.preboardingFormCustomizeIsRequired,
  });

  PreboardingCustomize.fromJson(Map<String, dynamic> json) {
    value = json['value'];
    documentNumber = json['documentNumber'];
    docFrontPhoto = json['docFrontPhoto'];
    docBackPhoto = json['docBackPhoto'];
    preboardingFormCustomizeInputType = json['preboardingFormCustomize.inputType'];
    preboardingFormCustomizeIsRequired = json['preboardingFormCustomize.isRequired'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['value'] = this.value;
    data['documentNumber'] = this.documentNumber;
    data['docFrontPhoto'] = this.docFrontPhoto;
    data['docBackPhoto'] = this.docBackPhoto;
    data['preboardingFormCustomize.inputType'] = this.preboardingFormCustomizeInputType;
    data['preboardingFormCustomize.isRequired'] = this.preboardingFormCustomizeIsRequired;
    return data;
  }
}
