class EditAttendanceBonusPolicyModel {
  int? status;
  Data? data;

  EditAttendanceBonusPolicyModel({this.status, this.data});

  EditAttendanceBonusPolicyModel.fromJson(Map<String, dynamic> json) {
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
  int? attendanceBonusPolicyId;
  int? companyMasterID;
  String? attendanceBonusPolicyName;
  bool? setNoattendanceBonusPolicy;
  String? setPresentDay;
  int? noofPrentDay;
  String? attendanceBonustype;
  String? attendanceBonusAmount;
  int? status;
  String? slots;
  int? noofPrentDaySlot2;
  String? attendanceBonustypeSlot2;
  String? attendanceBonusAmountSlot2;
  String? type;
  dynamic minBonusHrs;
  String? bonusCriteria;
  dynamic hours;
  int? noofPrentDaySlot3;
  String? attendanceBonustypeSlot3;
  String? attendanceBonusAmountSlot3;
  String? attBonusFor;
  String? branchScope;
  String? departmentScope;
  String? designationScope;
  String? createdAt;
  String? updatedAt;
  CompanyMaster? companyMaster;
  List<ApBonusBranch>? apBonusBranch;
  List<ApBonusDept>? apBonusDept;
  List<ApBonusDesign>? apBonusDesign;
  Data(
      {this.attendanceBonusPolicyId,
      this.companyMasterID,
      this.attendanceBonusPolicyName,
      this.setNoattendanceBonusPolicy,
      this.setPresentDay,
      this.noofPrentDay,
      this.attendanceBonustype,
      this.attendanceBonusAmount,
      this.status,
      this.slots,
      this.noofPrentDaySlot2,
      this.attendanceBonustypeSlot2,
      this.attendanceBonusAmountSlot2,
      this.type,
      this.minBonusHrs,
      this.bonusCriteria,
      this.hours,
      this.noofPrentDaySlot3,
      this.attendanceBonustypeSlot3,
      this.attendanceBonusAmountSlot3,
      this.attBonusFor,
      this.branchScope,
      this.departmentScope,
      this.designationScope,
      this.createdAt,
      this.updatedAt,
      this.companyMaster,
      this.apBonusBranch,
      this.apBonusDept,
      this.apBonusDesign});

  Data.fromJson(Map<String, dynamic> json) {
    attendanceBonusPolicyId = json['attendanceBonusPolicyId'];
    companyMasterID = json['companyMasterID'];
    attendanceBonusPolicyName = json['attendanceBonusPolicyName'];
    setNoattendanceBonusPolicy = json['setNoattendanceBonusPolicy'];
    setPresentDay = json['setPresentDay'];
    noofPrentDay = json['noofPrentDay'];
    attendanceBonustype = json['attendanceBonustype'];
    attendanceBonusAmount = json['attendanceBonusAmount'];
    status = json['status'];
    slots = json['slots'];
    noofPrentDaySlot2 = json['noofPrentDaySlot2'];
    attendanceBonustypeSlot2 = json['attendanceBonustypeSlot2'];
    attendanceBonusAmountSlot2 = json['attendanceBonusAmountSlot2'];
    type = json['type'];
    minBonusHrs = json['min_bonus_hrs']?.toString();
    bonusCriteria = json['bonus_criteria'];
    hours = json['hours'];
    noofPrentDaySlot3 = json['noofPrentDaySlot3'];
    attendanceBonustypeSlot3 = json['attendanceBonustypeSlot3'];
    attendanceBonusAmountSlot3 = json['attendanceBonusAmountSlot3'];
    attBonusFor = json['attBonusFor'];
    branchScope = json['branch_scope'];
    departmentScope = json['department_scope'];
    designationScope = json['designation_scope'];
    createdAt = json['createdAt'];
    updatedAt = json['updatedAt'];
    companyMaster = json['companyMaster'] != null ? new CompanyMaster.fromJson(json['companyMaster']) : null;
    if (json['ap_bonus_branch'] != null) {
      apBonusBranch = <ApBonusBranch>[];
      json['ap_bonus_branch'].forEach((v) {
        apBonusBranch!.add(new ApBonusBranch.fromJson(v));
      });
    }
    if (json['ap_bonus_dept'] != null) {
      apBonusDept = <ApBonusDept>[];
      json['ap_bonus_dept'].forEach((v) {
        apBonusDept!.add(new ApBonusDept.fromJson(v));
      });
    }
    if (json['ap_bonus_design'] != null) {
      apBonusDesign = <ApBonusDesign>[];
      json['ap_bonus_design'].forEach((v) {
        apBonusDesign!.add(new ApBonusDesign.fromJson(v));
      });
    }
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
    data['status'] = this.status;
    data['slots'] = this.slots;
    data['noofPrentDaySlot2'] = this.noofPrentDaySlot2;
    data['attendanceBonustypeSlot2'] = this.attendanceBonustypeSlot2;
    data['attendanceBonusAmountSlot2'] = this.attendanceBonusAmountSlot2;
    data['type'] = this.type;
    data['min_bonus_hrs'] = this.minBonusHrs;
    data['bonus_criteria'] = this.bonusCriteria;
    data['hours'] = this.hours;
    data['noofPrentDaySlot3'] = this.noofPrentDaySlot3;
    data['attendanceBonustypeSlot3'] = this.attendanceBonustypeSlot3;
    data['attendanceBonusAmountSlot3'] = this.attendanceBonusAmountSlot3;
    data['attBonusFor'] = this.attBonusFor;
    data['branch_scope'] = this.branchScope;
    data['department_scope'] = this.departmentScope;
    data['designation_scope'] = this.designationScope;
    data['createdAt'] = this.createdAt;
    data['updatedAt'] = this.updatedAt;
    if (this.companyMaster != null) {
      data['companyMaster'] = this.companyMaster!.toJson();
    }
    if (this.apBonusBranch != null) {
      data['ap_bonus_branch'] = this.apBonusBranch!.map((v) => v.toJson()).toList();
    }
    if (this.apBonusDept != null) {
      data['ap_bonus_dept'] = this.apBonusDept!.map((v) => v.toJson()).toList();
    }
    if (this.apBonusDesign != null) {
      data['ap_bonus_design'] = this.apBonusDesign!.map((v) => v.toJson()).toList();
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

class ApBonusBranch {
  String? attendanceBonusPolicyBranchID;
  String? attendanceBonusPolicyId;
  String? branchMasterID;

  ApBonusBranch({this.attendanceBonusPolicyBranchID, this.attendanceBonusPolicyId, this.branchMasterID});

  ApBonusBranch.fromJson(Map<String, dynamic> json) {
    attendanceBonusPolicyBranchID = json['attendanceBonusPolicyBranchID'];
    attendanceBonusPolicyId = json['attendanceBonusPolicyId'];
    branchMasterID = json['branchMasterID'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['attendanceBonusPolicyBranchID'] = this.attendanceBonusPolicyBranchID;
    data['attendanceBonusPolicyId'] = this.attendanceBonusPolicyId;
    data['branchMasterID'] = this.branchMasterID;
    return data;
  }
}

class ApBonusDept {
  String? attendancePolicyDepartmentID;
  String? attendanceBonusPolicyId;
  String? departmentId;

  ApBonusDept({this.attendancePolicyDepartmentID, this.attendanceBonusPolicyId, this.departmentId});

  ApBonusDept.fromJson(Map<String, dynamic> json) {
    attendancePolicyDepartmentID = json['attendancePolicyDepartmentID'];
    attendanceBonusPolicyId = json['attendanceBonusPolicyId'];
    departmentId = json['departmentId'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['attendancePolicyDepartmentID'] = this.attendancePolicyDepartmentID;
    data['attendanceBonusPolicyId'] = this.attendanceBonusPolicyId;
    data['departmentId'] = this.departmentId;
    return data;
  }
}

class ApBonusDesign {
  String? attendanceBonusPolicyDesignationID;
  String? attendanceBonusPolicyId;
  String? designationId;

  ApBonusDesign({this.attendanceBonusPolicyDesignationID, this.attendanceBonusPolicyId, this.designationId});

  ApBonusDesign.fromJson(Map<String, dynamic> json) {
    attendanceBonusPolicyDesignationID = json['attendanceBonusPolicyDesignationID'];
    attendanceBonusPolicyId = json['attendanceBonusPolicyId'];
    designationId = json['designationId'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['attendanceBonusPolicyDesignationID'] = this.attendanceBonusPolicyDesignationID;
    data['attendanceBonusPolicyId'] = this.attendanceBonusPolicyId;
    data['designationId'] = this.designationId;
    return data;
  }
}
