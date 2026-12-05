class EditEmpJoiningRequestModel {
  int? status;
  Data? data;

  EditEmpJoiningRequestModel({this.status, this.data});

  EditEmpJoiningRequestModel.fromJson(Map<String, dynamic> json) {
    status = json['status'];
    data = json['data'] != null ? new Data.fromJson(json['data']) : null;
  }
}

class Data {
  int? employeeJoiningRequestID;
  String? mobileNumber;
  String? aadharNumber;
  String? panCardNo;
  String? dateOfJoining;
  String? photo;
  String? firstName;
  String? middleName;
  String? lastName;
  String? nameAsAAdhar;
  String? presentAddress;
  String? permenetAddress;
  String? dob;
  String? maratialStatus;
  String? gender;
  String? shirtSize;
  String? pantSize;
  String? shoesSize;
  String? salary;
  String? bankAccountNumber;
  String? iFSCNumber;
  String? eSICNumber;
  String? uanNumber;
  String? joiningRequestStatus;
  dynamic rejectionRemarks;
  dynamic aadharCardPhoto;
  String? panCardPhoto;
  String? drivingLicensePhoto;
  String? bankPassbookPhoto;
  dynamic declarationFormPhoto;
  String? candidateSignature;
  int? status;
  int? presentAddressCityID;
  int? permenetAddressCityID;
  String? remarks;
  String? createBy;
  String? aadharCardPhoto1;
  bool? isMultiPageAadharCard;
  String? createdAt;
  String? updatedAt;
  int? companyMasterID;
  int? userMasterID;
  int? branchMasterID;
  int? departmentId;
  int? designationId;
  int? bankMasterID;
  CompanyMaster? companyMaster;
  UserMaster? userMaster;
  BranchMaster? branchMaster;
  Department? department;
  Designation? designation;
  BankMaster? bankMaster;
  PresentAddressCity? presentAddressCity;
  PresentAddressCity? permenentAddressCity;
  List<EsicFamilyDetails>? esicFamilyDetails;
  String? skillCategory;

  Data({
    this.employeeJoiningRequestID,
    this.mobileNumber,
    this.aadharNumber,
    this.panCardNo,
    this.dateOfJoining,
    this.photo,
    this.firstName,
    this.middleName,
    this.lastName,
    this.nameAsAAdhar,
    this.presentAddress,
    this.permenetAddress,
    this.dob,
    this.maratialStatus,
    this.gender,
    this.shirtSize,
    this.pantSize,
    this.shoesSize,
    this.salary,
    this.bankAccountNumber,
    this.iFSCNumber,
    this.eSICNumber,
    this.uanNumber,
    this.joiningRequestStatus,
    this.rejectionRemarks,
    this.aadharCardPhoto,
    this.panCardPhoto,
    this.drivingLicensePhoto,
    this.bankPassbookPhoto,
    this.declarationFormPhoto,
    this.candidateSignature,
    this.status,
    this.presentAddressCityID,
    this.permenetAddressCityID,
    this.remarks,
    this.createBy,
    this.aadharCardPhoto1,
    this.isMultiPageAadharCard,
    this.createdAt,
    this.updatedAt,
    this.companyMasterID,
    this.userMasterID,
    this.branchMasterID,
    this.departmentId,
    this.designationId,
    this.bankMasterID,
    this.companyMaster,
    this.userMaster,
    this.branchMaster,
    this.department,
    this.designation,
    this.bankMaster,
    this.presentAddressCity,
    this.permenentAddressCity,
    this.esicFamilyDetails,
    this.skillCategory,
  });

  Data.fromJson(Map<String, dynamic> json) {
    employeeJoiningRequestID = json['employeeJoiningRequestID'];
    mobileNumber = json['mobileNumber'];
    aadharNumber = json['aadharNumber'];
    panCardNo = json['panCardNo'];
    dateOfJoining = json['dateOfJoining'];
    photo = json['photo'];
    firstName = json['firstName'];
    middleName = json['middleName'];
    lastName = json['lastName'];
    nameAsAAdhar = json['nameAsAAdhar'];
    presentAddress = json['presentAddress'];
    permenetAddress = json['permenetAddress'];
    dob = json['dob'];
    maratialStatus = json['maratialStatus'];
    gender = json['gender'];
    shirtSize = json['shirtSize'];
    pantSize = json['pantSize'];
    shoesSize = json['shoesSize'];
    salary = json['salary'];
    bankAccountNumber = json['bankAccountNumber'];
    iFSCNumber = json['IFSCNumber'];
    eSICNumber = json['ESICNumber'];
    uanNumber = json['uanNumber'];
    joiningRequestStatus = json['JoiningRequestStatus'];
    rejectionRemarks = json['rejectionRemarks'];
    aadharCardPhoto = json['aadharCardPhoto'];
    panCardPhoto = json['panCardPhoto'];
    drivingLicensePhoto = json['drivingLicensePhoto'];
    bankPassbookPhoto = json['bankPassbookPhoto'];
    declarationFormPhoto = json['declarationFormPhoto'];
    candidateSignature = json['candidateSignature'];
    status = json['status'];
    presentAddressCityID = json['presentAddressCityID'];
    permenetAddressCityID = json['permenetAddressCityID'];
    remarks = json['remarks'];
    createBy = json['createBy'];
    aadharCardPhoto1 = json['aadharCardPhoto1'];
    isMultiPageAadharCard = json['isMultiPageAadharCard'];
    createdAt = json['createdAt'];
    updatedAt = json['updatedAt'];
    companyMasterID = json['companyMasterID'];
    userMasterID = json['userMasterID'];
    branchMasterID = json['branchMasterID'];
    departmentId = json['departmentId'];
    designationId = json['designationId'];
    bankMasterID = json['bankMasterID'];
    companyMaster = json['companyMaster'] != null ? new CompanyMaster.fromJson(json['companyMaster']) : null;
    userMaster = json['userMaster'] != null ? new UserMaster.fromJson(json['userMaster']) : null;
    branchMaster = json['branchMaster'] != null ? new BranchMaster.fromJson(json['branchMaster']) : null;
    department = json['department'] != null ? new Department.fromJson(json['department']) : null;
    designation = json['designation'] != null ? new Designation.fromJson(json['designation']) : null;
    bankMaster = json['bankMaster'] != null ? new BankMaster.fromJson(json['bankMaster']) : null;
    presentAddressCity =
        json['presentAddressCity'] != null ? new PresentAddressCity.fromJson(json['presentAddressCity']) : null;
    permenentAddressCity =
        json['permenentAddressCity'] != null ? new PresentAddressCity.fromJson(json['permenentAddressCity']) : null;

    if (json['esicFamilyDetails'] != null) {
      esicFamilyDetails = <EsicFamilyDetails>[];
      json['esicFamilyDetails'].forEach((v) {
        esicFamilyDetails!.add(new EsicFamilyDetails.fromJson(v));
      });
    }
    skillCategory = json['skillCategory'];
  }
}

class CompanyMaster {
  String? companyName;

  CompanyMaster({this.companyName});

  CompanyMaster.fromJson(Map<String, dynamic> json) {
    companyName = json['companyName'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['companyName'] = this.companyName;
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

class BankMaster {
  String? bankName;

  BankMaster({this.bankName});

  BankMaster.fromJson(Map<String, dynamic> json) {
    bankName = json['bankName'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['bankName'] = this.bankName;
    return data;
  }
}

class PresentAddressCity {
  int? cityMasterID;
  String? cityName;
  StateMaster? stateMaster;

  PresentAddressCity({this.cityMasterID, this.cityName, this.stateMaster});

  PresentAddressCity.fromJson(Map<String, dynamic> json) {
    cityMasterID = json['cityMasterID'];
    cityName = json['cityName'];
    stateMaster = json['stateMaster'] != null ? new StateMaster.fromJson(json['stateMaster']) : null;
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['cityMasterID'] = this.cityMasterID;
    data['cityName'] = this.cityName;
    if (this.stateMaster != null) {
      data['stateMaster'] = this.stateMaster!.toJson();
    }
    return data;
  }
}

class StateMaster {
  int? stateMasterID;
  String? stateName;
  CountryMaster? countryMaster;

  StateMaster({this.stateMasterID, this.stateName, this.countryMaster});

  StateMaster.fromJson(Map<String, dynamic> json) {
    stateMasterID = json['stateMasterID'];
    stateName = json['stateName'];
    countryMaster = json['countryMaster'] != null ? new CountryMaster.fromJson(json['countryMaster']) : null;
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['stateMasterID'] = this.stateMasterID;
    data['stateName'] = this.stateName;
    if (this.countryMaster != null) {
      data['countryMaster'] = this.countryMaster!.toJson();
    }
    return data;
  }
}

class CountryMaster {
  int? countryMasterID;
  String? countryName;

  CountryMaster({this.countryMasterID, this.countryName});

  CountryMaster.fromJson(Map<String, dynamic> json) {
    countryMasterID = json['countryMasterID'];
    countryName = json['countryName'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['countryMasterID'] = this.countryMasterID;
    data['countryName'] = this.countryName;
    return data;
  }
}

class EsicFamilyDetails {
  int? esicFamilyDetailsID;
  String? familyMemberName;
  String? dob;
  String? relation;
  String? gender;

  EsicFamilyDetails({this.esicFamilyDetailsID, this.familyMemberName, this.dob, this.relation, this.gender});

  EsicFamilyDetails.fromJson(Map<String, dynamic> json) {
    esicFamilyDetailsID = json['esicFamilyDetailsID'];
    familyMemberName = json['familyMemberName'];
    dob = json['dob'];
    relation = json['relation'];
    gender = json['gender'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['esicFamilyDetailsID'] = this.esicFamilyDetailsID;
    data['familyMemberName'] = this.familyMemberName;
    data['dob'] = this.dob;
    data['relation'] = this.relation;
    data['gender'] = this.gender;
    return data;
  }
}
