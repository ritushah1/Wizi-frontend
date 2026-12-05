class empJoingModel {
  int? status;
  Data? data;
  String? skillCategory;
  String? currentSkillCategory;
  bool? disable;

  empJoingModel({this.status, this.data, this.skillCategory, this.currentSkillCategory, this.disable});

  empJoingModel.fromJson(Map<String, dynamic> json) {
    status = json['status'];
    data = json['data'] != null ? new Data.fromJson(json['data']) : null;
    skillCategory = json['skillCategory'];
    currentSkillCategory = json['currentSkillCategory'];
    disable = json['disable'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['status'] = this.status;
    data['skillCategory'] = this.skillCategory;
    data['currentSkillCategory'] = this.currentSkillCategory;
    data['disable'] = this.disable;
    return data;
  }
}

class Data {
  int? employeeJoiningDetailId;
  int? userMasterID;
  String? employeeCode;
  String? dob;
  String? joiningDate;
  String? leavingDate;
  String? adharCard;
  String? esicNumber;
  String? pfNumber;
  String? uanNumber;
  String? pancard;
  int? bankMasterID;
  String? bankIFSC;
  String? bankAccountNo;
  int? bankAccountStatus;
  String? retirementAge;
  String? retirementDate;
  String? noticePeriod;
  String? applicableDate;
  String? salarytype;
  String? biometricCode;
  String? biometricSerialNo;
  String? salaryCalculationAct;
  String? employment;
  int? overtime;
  int? status;
  String? createBy;
  String? updateBy;
  String? endDate;
  String? createByIp;
  String? updateByIp;
  String? esicEndMonth;
  String? adharName;
  String? adharPhoto;
  String? panPhoto;
  String? pfjoiningDate;
  int? pfbankMasterID;
  String? pfbankIFSC;
  String? pfbankAccountNo;
  String? esicjoiningDate;
  String? bloodgroup;
  String? nationality;
  String? attendanceFrom;
  int? fullMonthPresence;
  String? nameAsBank;
  String? employeeType;
  int? contractorId;
  String? createdAt;
  String? updatedAt;
  UserMaster? userMaster;
  BankMaster? bankMaster;
  UpdatedBy? updatedBy;

  Data(
      {this.employeeJoiningDetailId,
      this.userMasterID,
      this.employeeCode,
      this.dob,
      this.joiningDate,
      this.leavingDate,
      this.adharCard,
      this.esicNumber,
      this.pfNumber,
      this.uanNumber,
      this.pancard,
      this.bankMasterID,
      this.bankIFSC,
      this.bankAccountNo,
      this.bankAccountStatus,
      this.retirementAge,
      this.retirementDate,
      this.noticePeriod,
      this.applicableDate,
      this.salarytype,
      this.endDate,
      this.biometricCode,
      this.biometricSerialNo,
      this.salaryCalculationAct,
      this.employment,
      this.overtime,
      this.status,
      this.createBy,
      this.updateBy,
      this.createByIp,
      this.updateByIp,
      this.esicEndMonth,
      this.adharName,
      this.adharPhoto,
      this.panPhoto,
      this.pfjoiningDate,
      this.pfbankMasterID,
      this.pfbankIFSC,
      this.pfbankAccountNo,
      this.esicjoiningDate,
      this.bloodgroup,
      this.nationality,
      this.attendanceFrom,
      this.fullMonthPresence,
      this.nameAsBank,
      this.employeeType,
      this.contractorId,
      this.createdAt,
      this.updatedAt,
      this.userMaster,
      this.bankMaster,
      this.updatedBy});

  Data.fromJson(Map<String, dynamic>? json) {
    if (json != null) {
      employeeJoiningDetailId = json['employeeJoiningDetailId'];
      userMasterID = json['userMasterID'];
      employeeCode = json['employeeCode'];
      dob = json['dob'];
      joiningDate = json['joiningDate'];
      leavingDate = json['leavingDate'];
      adharCard = json['adharCard'];
      esicNumber = json['esicNumber'];
      pfNumber = json['pfNumber'];
      uanNumber = json['uanNumber'];
      pancard = json['pancard'];
      bankMasterID = json['bankMasterID'];
      bankIFSC = json['bankIFSC'];
      bankAccountNo = json['bankAccountNo'];
      bankAccountStatus = json['bankAccountStatus'];
      retirementAge = json['retirementAge'];
      retirementDate = json['retirementDate'];
      noticePeriod = json['noticePeriod'];
      applicableDate = json['applicableDate'];
      salarytype = json['salarytype'];
      endDate = json['endDate'];
      biometricCode = json['biometricCode'];
      biometricSerialNo = json['biometricSerialNo'];
      salaryCalculationAct = json['salaryCalculationAct'];
      employment = json['employment'];
      overtime = json['overtime'];
      status = json['status'];
      createBy = json['createBy'];
      updateBy = json['updateBy'];
      createByIp = json['createByIp'];
      updateByIp = json['updateByIp'];
      esicEndMonth = json['esicEndMonth'];
      adharName = json['adharName'];
      adharPhoto = json['adharPhoto'];
      panPhoto = json['panPhoto'];
      pfjoiningDate = json['pfjoiningDate'];
      pfbankMasterID = json['pfbankMasterID'];
      pfbankIFSC = json['pfbankIFSC'];
      pfbankAccountNo = json['pfbankAccountNo'];
      esicjoiningDate = json['esicjoiningDate'];
      bloodgroup = json['bloodgroup'];
      nationality = json['nationality'];
      attendanceFrom = json['attendanceFrom'];
      fullMonthPresence = json['fullMonthPresence'];
      nameAsBank = json['nameAsBank'];
      employeeType = json['employeeType'];
      contractorId = json['contractorId'];
      createdAt = json['createdAt'];
      updatedAt = json['updatedAt'];
      userMaster = json['userMaster'] != null ? new UserMaster.fromJson(json['userMaster']) : null;
      updatedBy = json['updatedBy'] != null ? new UpdatedBy.fromJson(json['updatedBy']) : null;
      bankMaster = json['bankMaster'] != null ? new BankMaster.fromJson(json['bankMaster']) : null;
    }
  }
}

class UserMaster {
  bool? isFNF;

  UserMaster({this.isFNF});

  UserMaster.fromJson(Map<String, dynamic> json) {
    isFNF = json['isFNF'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['isFNF'] = this.isFNF;
    return data;
  }
}

class BankMaster {
  int? bankMasterID;
  String? bankName;
  int? status;

  BankMaster({this.bankMasterID, this.bankName, this.status});

  BankMaster.fromJson(Map<String, dynamic> json) {
    bankMasterID = json['bankMasterID'];
    bankName = json['bankName'];
    status = json['status'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['bankMasterID'] = this.bankMasterID;
    data['bankName'] = this.bankName;
    data['status'] = this.status;
    return data;
  }
}

class UpdatedBy {
  String? displayName;

  UpdatedBy({this.displayName});

  UpdatedBy.fromJson(Map<String, dynamic> json) {
    displayName = json['displayName'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['displayName'] = this.displayName;
    return data;
  }
}
