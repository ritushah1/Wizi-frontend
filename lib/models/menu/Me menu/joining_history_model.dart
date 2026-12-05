class JoiningHistoryModel {
  int? status;
  List<Data>? data;
  int? totalcount;

  JoiningHistoryModel({this.status, this.data, this.totalcount});

  JoiningHistoryModel.fromJson(Map<String, dynamic> json) {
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
    data['totalcount'] = this.totalcount;
    return data;
  }
}

class Data {
  int? employeeJoiningDetailHistoryID;
  int? employeeJoiningDetailId;
  int? userMasterID;
  String? employeeCode;
  String? accountMasterId;
  String? dob;
  String? joiningDate;
  String? leavingDate;
  String? adharCard;
  String? esicNumber;
  String? pfNumber;
  String? uanNumber;
  String? pancard;
  int? bankMasterID;
  int? bankBranchID;
  String? bankIFSC;
  String? bankAccountNo;
  String? retirementAge;
  String? retirementDate;
  String? noticePeriod;
  String? applicableDate;
  String? endDate;
  String? salarytype;
  String? biometricCode;
  String? biometricSerialNo;
  String? salaryCalculationAct;
  String? employment;
  int? overtime;
  int? status;
  String? createBy;
  String? createByIp;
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
  String? payrollFrequency;
  String? adharPhoto1;
  bool? isMultiPageAadharCard;
  bool? pngHRAApplicable;
  bool? pngMVAApplicable;
  String? createdAt;
  String? updatedAt;
  BankMaster? bankMaster;
  BankMaster? employeePFBank;
  CreatedBy? createdBy;

  Data(
      {this.employeeJoiningDetailHistoryID,
      this.employeeJoiningDetailId,
      this.userMasterID,
      this.employeeCode,
      this.accountMasterId,
      this.dob,
      this.joiningDate,
      this.leavingDate,
      this.adharCard,
      this.esicNumber,
      this.pfNumber,
      this.uanNumber,
      this.pancard,
      this.bankMasterID,
      this.bankBranchID,
      this.bankIFSC,
      this.bankAccountNo,
      this.retirementAge,
      this.retirementDate,
      this.noticePeriod,
      this.applicableDate,
      this.endDate,
      this.salarytype,
      this.biometricCode,
      this.biometricSerialNo,
      this.salaryCalculationAct,
      this.employment,
      this.overtime,
      this.status,
      this.createBy,
      this.createByIp,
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
      this.payrollFrequency,
      this.adharPhoto1,
      this.isMultiPageAadharCard,
      this.pngHRAApplicable,
      this.pngMVAApplicable,
      this.createdAt,
      this.updatedAt,
      this.bankMaster,
      this.employeePFBank,
      this.createdBy});

  Data.fromJson(Map<String, dynamic> json) {
    employeeJoiningDetailHistoryID = json['employeeJoiningDetailHistoryID'];
    employeeJoiningDetailId = json['employeeJoiningDetailId'];
    userMasterID = json['userMasterID'];
    employeeCode = json['employeeCode'];
    accountMasterId = json['AccountMasterId'];
    dob = json['dob'];
    joiningDate = json['joiningDate'];
    leavingDate = json['leavingDate'];
    adharCard = json['adharCard'];
    esicNumber = json['esicNumber'];
    pfNumber = json['pfNumber'];
    uanNumber = json['uanNumber'];
    pancard = json['pancard'];
    bankMasterID = json['bankMasterID'];
    bankBranchID = json['bankBranchID'];
    bankIFSC = json['bankIFSC'];
    bankAccountNo = json['bankAccountNo'];
    retirementAge = json['retirementAge'];
    retirementDate = json['retirementDate'];
    noticePeriod = json['noticePeriod'];
    applicableDate = json['applicableDate'];
    endDate = json['endDate'];
    salarytype = json['salarytype'];
    biometricCode = json['biometricCode'];
    biometricSerialNo = json['biometricSerialNo'];
    salaryCalculationAct = json['salaryCalculationAct'];
    employment = json['employment'];
    overtime = json['overtime'];
    status = json['status'];
    createBy = json['createBy'];
    createByIp = json['createByIp'];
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
    payrollFrequency = json['payrollFrequency'];
    adharPhoto1 = json['adharPhoto1'];
    isMultiPageAadharCard = json['isMultiPageAadharCard'];
    pngHRAApplicable = json['png_HRA_Applicable'];
    pngMVAApplicable = json['png_MVA_Applicable'];
    createdAt = json['createdAt'];
    updatedAt = json['updatedAt'];
    bankMaster = json['bankMaster'] != null ? new BankMaster.fromJson(json['bankMaster']) : null;
    employeePFBank = json['employeePFBank'] != null ? new BankMaster.fromJson(json['employeePFBank']) : null;
    createdBy = json['createdBy'] != null ? new CreatedBy.fromJson(json['createdBy']) : null;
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

class CreatedBy {
  String? displayName;

  CreatedBy({this.displayName});

  CreatedBy.fromJson(Map<String, dynamic> json) {
    displayName = json['displayName'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['displayName'] = this.displayName;
    return data;
  }
}
