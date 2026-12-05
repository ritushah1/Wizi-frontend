class EmpJoiningRequestListModel {
  int? status;
  List<Data>? data;
  int? totalcount;

  EmpJoiningRequestListModel({this.status, this.data, this.totalcount});

  EmpJoiningRequestListModel.fromJson(Map<String, dynamic> json) {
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
  int? employeeJoiningRequestID;
  String? mobileNumber;
  String? aadharNumber;
  String? panCardNo;
  String? dateOfJoining;
  String? photo;
  String? firstName;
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
  String? rejectionRemarks;
  int? status;
  int? presentAddressCityID;
  int? permenetAddressCityID;
  String? createBy;
  String? updateBy;
  String? createByIp;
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
  List<EsicFamilyDetails>? esicFamilyDetails;
  PresentAddressCity? presentAddressCity;
  PresentAddressCity? permenentAddressCity;

  Data(
      {this.employeeJoiningRequestID,
        this.mobileNumber,
        this.aadharNumber,
        this.panCardNo,
        this.dateOfJoining,
        this.photo,
        this.firstName,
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
        this.status,
        this.presentAddressCityID,
        this.permenetAddressCityID,
        this.createBy,
        this.updateBy,
        this.createByIp,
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
        this.esicFamilyDetails,
        this.presentAddressCity,
        this.permenentAddressCity});

  Data.fromJson(Map<String, dynamic> json) {
    employeeJoiningRequestID = json['employeeJoiningRequestID'];
    mobileNumber = json['mobileNumber'];
    aadharNumber = json['aadharNumber'];
    panCardNo = json['panCardNo'];
    dateOfJoining = json['dateOfJoining'];
    photo = json['photo'];
    firstName = json['firstName'];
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
    status = json['status'];
    presentAddressCityID = json['presentAddressCityID'];
    permenetAddressCityID = json['permenetAddressCityID'];
    createBy = json['createBy'];
    updateBy = json['updateBy'];
    createByIp = json['createByIp'];
    createdAt = json['createdAt'];
    updatedAt = json['updatedAt'];
    companyMasterID = json['companyMasterID'];
    userMasterID = json['userMasterID'];
    branchMasterID = json['branchMasterID'];
    departmentId = json['departmentId'];
    designationId = json['designationId'];
    bankMasterID = json['bankMasterID'];
    companyMaster = json['companyMaster'] != null
        ? new CompanyMaster.fromJson(json['companyMaster'])
        : null;
    userMaster = json['userMaster'] != null
        ? new UserMaster.fromJson(json['userMaster'])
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
    bankMaster = json['bankMaster'] != null
        ? new BankMaster.fromJson(json['bankMaster'])
        : null;
    if (json['esicFamilyDetails'] != null) {
      esicFamilyDetails = <EsicFamilyDetails>[];
      json['esicFamilyDetails'].forEach((v) {
        esicFamilyDetails!.add(new EsicFamilyDetails.fromJson(v));
      });
    }
    presentAddressCity = json['presentAddressCity'] != null
        ? new PresentAddressCity.fromJson(json['presentAddressCity'])
        : null;
    permenentAddressCity = json['permenentAddressCity'] != null
        ? new PresentAddressCity.fromJson(json['permenentAddressCity'])
        : null;
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['employeeJoiningRequestID'] = this.employeeJoiningRequestID;
    data['mobileNumber'] = this.mobileNumber;
    data['aadharNumber'] = this.aadharNumber;
    data['panCardNo'] = this.panCardNo;
    data['dateOfJoining'] = this.dateOfJoining;
    data['photo'] = this.photo;
    data['firstName'] = this.firstName;
    data['lastName'] = this.lastName;
    data['nameAsAAdhar'] = this.nameAsAAdhar;
    data['presentAddress'] = this.presentAddress;
    data['permenetAddress'] = this.permenetAddress;
    data['dob'] = this.dob;
    data['maratialStatus'] = this.maratialStatus;
    data['gender'] = this.gender;
    data['shirtSize'] = this.shirtSize;
    data['pantSize'] = this.pantSize;
    data['shoesSize'] = this.shoesSize;
    data['salary'] = this.salary;
    data['bankAccountNumber'] = this.bankAccountNumber;
    data['IFSCNumber'] = this.iFSCNumber;
    data['ESICNumber'] = this.eSICNumber;
    data['uanNumber'] = this.uanNumber;
    data['JoiningRequestStatus'] = this.joiningRequestStatus;
    data['rejectionRemarks'] = this.rejectionRemarks;
    data['status'] = this.status;
    data['presentAddressCityID'] = this.presentAddressCityID;
    data['permenetAddressCityID'] = this.permenetAddressCityID;
    data['createBy'] = this.createBy;
    data['updateBy'] = this.updateBy;
    data['createByIp'] = this.createByIp;
    data['createdAt'] = this.createdAt;
    data['updatedAt'] = this.updatedAt;
    data['companyMasterID'] = this.companyMasterID;
    data['userMasterID'] = this.userMasterID;
    data['branchMasterID'] = this.branchMasterID;
    data['departmentId'] = this.departmentId;
    data['designationId'] = this.designationId;
    data['bankMasterID'] = this.bankMasterID;
    if (this.companyMaster != null) {
      data['companyMaster'] = this.companyMaster!.toJson();
    }
    if (this.userMaster != null) {
      data['userMaster'] = this.userMaster!.toJson();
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
    if (this.bankMaster != null) {
      data['bankMaster'] = this.bankMaster!.toJson();
    }
    if (this.esicFamilyDetails != null) {
      data['esicFamilyDetails'] =
          this.esicFamilyDetails!.map((v) => v.toJson()).toList();
    }
    if (this.presentAddressCity != null) {
      data['presentAddressCity'] = this.presentAddressCity!.toJson();
    }
    if (this.permenentAddressCity != null) {
      data['permenentAddressCity'] = this.permenentAddressCity!.toJson();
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

class UserMaster {
  int? userMasterID;
  String? displayName;
  String? userNumber;

  UserMaster({this.userMasterID, this.displayName, this.userNumber});

  UserMaster.fromJson(Map<String, dynamic> json) {
    userMasterID = json['userMasterID'];
    displayName = json['displayName'];
    userNumber = json['userNumber'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['userMasterID'] = this.userMasterID;
    data['displayName'] = this.displayName;
    data['userNumber'] = this.userNumber;
    return data;
  }
}

class BranchMaster {
  int? branchMasterID;
  String? branchName;

  BranchMaster({this.branchMasterID, this.branchName});

  BranchMaster.fromJson(Map<String, dynamic> json) {
    branchMasterID = json['branchMasterID'];
    branchName = json['branchName'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['branchMasterID'] = this.branchMasterID;
    data['branchName'] = this.branchName;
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

class BankMaster {
  int? bankMasterID;
  String? bankName;

  BankMaster({this.bankMasterID, this.bankName});

  BankMaster.fromJson(Map<String, dynamic> json) {
    bankMasterID = json['bankMasterID'];
    bankName = json['bankName'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['bankMasterID'] = this.bankMasterID;
    data['bankName'] = this.bankName;
    return data;
  }
}

class EsicFamilyDetails {
  String? familyMemberName;
  String? dob;
  String? relation;

  EsicFamilyDetails({this.familyMemberName, this.dob, this.relation});

  EsicFamilyDetails.fromJson(Map<String, dynamic> json) {
    familyMemberName = json['familyMemberName'];
    dob = json['dob'];
    relation = json['relation'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['familyMemberName'] = this.familyMemberName;
    data['dob'] = this.dob;
    data['relation'] = this.relation;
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
    stateMaster = json['stateMaster'] != null
        ? new StateMaster.fromJson(json['stateMaster'])
        : null;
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
    countryMaster = json['countryMaster'] != null
        ? new CountryMaster.fromJson(json['countryMaster'])
        : null;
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
