class AttendanceBonusPolicyModel {
  int? status;
  List<Data>? data;
  int? totalcount;

  AttendanceBonusPolicyModel({this.status, this.data, this.totalcount});

  AttendanceBonusPolicyModel.fromJson(Map<String, dynamic> json) {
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
  int? attendanceBonusPolicyId;
  int? companyMasterID;
  String? attendanceBonusPolicyName;
  bool? setNoattendanceBonusPolicy;
  String? setPresentDay;
  int? noofPrentDay;
  String? attendanceBonustype;
  String? attendanceBonusAmount;
  String? companyMasterCompanyName;
  int? status;
  String? createdAt;
  String? updatedAt;
  String? createdByUserDetailsDisplayName;
  String? updatedByUserDetailsDisplayName;

  Data(
      {this.attendanceBonusPolicyId,
      this.companyMasterID,
      this.status,
      this.attendanceBonusPolicyName,
      this.setNoattendanceBonusPolicy,
      this.setPresentDay,
      this.noofPrentDay,
      this.attendanceBonustype,
      this.attendanceBonusAmount,
        this.createdAt,
        this.updatedAt,
        this.createdByUserDetailsDisplayName,
        this.updatedByUserDetailsDisplayName,
      this.companyMasterCompanyName});

  Data.fromJson(Map<String, dynamic> json) {
    attendanceBonusPolicyId = json['attendanceBonusPolicyId'];
    status = json['status'];
    createdAt = json['createdAt'];
    updatedAt = json['updatedAt'];
    companyMasterID = json['companyMasterID'];
    attendanceBonusPolicyName = json['attendanceBonusPolicyName'];
    setNoattendanceBonusPolicy = json['setNoattendanceBonusPolicy'];
    setPresentDay = json['setPresentDay'];
    noofPrentDay = json['noofPrentDay'];
    attendanceBonustype = json['attendanceBonustype'];
    attendanceBonusAmount = json['attendanceBonusAmount'];
    companyMasterCompanyName = json['companyMaster.companyName'];
    createdByUserDetailsDisplayName = json['createdByUserDetails.displayName'];
    updatedByUserDetailsDisplayName = json['updatedByUserDetails.displayName'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['attendanceBonusPolicyId'] = this.attendanceBonusPolicyId;
    data['companyMasterID'] = this.companyMasterID;
    data['attendanceBonusPolicyName'] = this.attendanceBonusPolicyName;
    data['setNoattendanceBonusPolicy'] = this.setNoattendanceBonusPolicy;
    data['setPresentDay'] = this.setPresentDay;
    data['noofPrentDay'] = this.noofPrentDay;
    data['attendanceBonustype'] = this.attendanceBonustype;
    data['attendanceBonusAmount'] = this.attendanceBonusAmount;
    data['companyMaster.companyName'] = this.companyMasterCompanyName;
    return data;
  }
}
