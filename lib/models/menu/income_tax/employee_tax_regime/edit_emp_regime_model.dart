class EditEmpRegimeModel {
  int? status;
  Data? data;

  EditEmpRegimeModel({this.status, this.data});

  EditEmpRegimeModel.fromJson(Map<String, dynamic> json) {
    status = json['status'];
    data = json['data'] != null ? new Data.fromJson(json['data']) : null;
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['status'] = this.status;
    return data;
  }
}

class Data {
  int? employeeTaxRegimeID;
  int? userMasterID;
  String? financialYear;
  String? regime;
  int? status;
  String? createBy;
  String? createdAt;
  String? updatedAt;
  int? userMasterUserMasterID;
  String? userMasterFirstName;
  String? userMasterMiddleName;
  String? userMasterLastName;
  String? userMasterDisplayName;
  String? userMasterUserNumber;
  String? userMasterPhoto;
  String? userMasterCompanyMasterId;
  String? userMasterGender;

  Data(
      {this.employeeTaxRegimeID,
      this.userMasterID,
      this.financialYear,
      this.regime,
      this.status,
      this.createBy,
      this.createdAt,
      this.updatedAt,
      this.userMasterUserMasterID,
      this.userMasterFirstName,
      this.userMasterMiddleName,
      this.userMasterLastName,
      this.userMasterDisplayName,
      this.userMasterUserNumber,
      this.userMasterPhoto,
      this.userMasterCompanyMasterId,
      this.userMasterGender});

  Data.fromJson(Map<String, dynamic> json) {
    employeeTaxRegimeID = json['employeeTaxRegimeID'];
    userMasterID = json['userMasterID'];
    financialYear = json['financialYear'];
    regime = json['regime'];
    status = json['status'];
    createBy = json['createBy'];
    createdAt = json['createdAt'];
    updatedAt = json['updatedAt'];
    userMasterUserMasterID = json['userMaster.userMasterID'];
    userMasterFirstName = json['userMaster.firstName'];
    userMasterMiddleName = json['userMaster.middleName'];
    userMasterLastName = json['userMaster.lastName'];
    userMasterDisplayName = json['userMaster.displayName'];
    userMasterUserNumber = json['userMaster.userNumber'];
    userMasterPhoto = json['userMaster.photo'];
    userMasterCompanyMasterId = json['userMaster.companyMasterId'];
    userMasterGender = json['userMaster.gender'];
  }
}
