class GetSalaryPolicyModel {
  int? status;
  Data? data;

  GetSalaryPolicyModel({this.status, this.data});

  GetSalaryPolicyModel.fromJson(Map<String, dynamic> json) {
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
  int? salaryPolicyID;
  String? salaryPolicyName;
  int? salaryCycleDate;
  int? salaryCalculationDays;
  int? status;
  String? salarycalculationBasedon;
  int? monthlyFixhours;
  int? dailyFixhours;
  String? holidayHours;
  String? weekoffHours;
  String? leaveHours;
  String? breakHours;
  String? overtimeAdded;
  String? salaryCycleConsider;
  String? considerTimeType;
  int? considerTimeValue;
  String? payrollFrequency;
  dynamic otGiveIn;
  String? monthDaysType;
  int? fixDays;
  String? branchScope;
  String? departmentScope;
  String? designationScope;
  String? monthlyOtCalType;
  bool? convertWorkedHoursToDays;
  String? createdAt;
  String? updatedAt;
  int? companyMasterID;
  List<ApBranch>? apBranch;
  List<ApDept>? apDept;
  List<ApDesign>? apDesign;

  Data(
      {this.salaryPolicyID,
      this.salaryPolicyName,
      this.salaryCycleDate,
      this.salaryCalculationDays,
      this.status,
      this.salarycalculationBasedon,
      this.monthlyFixhours,
      this.dailyFixhours,
      this.holidayHours,
      this.weekoffHours,
      this.leaveHours,
      this.breakHours,
      this.overtimeAdded,
      this.salaryCycleConsider,
      this.considerTimeType,
      this.considerTimeValue,
      this.payrollFrequency,
      this.otGiveIn,
      this.monthDaysType,
      this.fixDays,
      this.branchScope,
      this.departmentScope,
      this.designationScope,
      this.monthlyOtCalType,
      this.convertWorkedHoursToDays,
      this.createdAt,
      this.updatedAt,
      this.companyMasterID,
      this.apBranch,
      this.apDept,
      this.apDesign});

  Data.fromJson(Map<String, dynamic> json) {
    salaryPolicyID = json['salaryPolicyID'];
    salaryPolicyName = json['salaryPolicyName'];
    salaryCycleDate = json['salaryCycleDate'];
    salaryCalculationDays = json['salaryCalculationDays'];
    status = json['status'];
    salarycalculationBasedon = json['salarycalculationBasedon'];
    monthlyFixhours = json['monthlyFixhours'];
    dailyFixhours = json['dailyFixhours'];
    holidayHours = json['holidayHours'];
    weekoffHours = json['weekoffHours'];
    leaveHours = json['leaveHours'];
    breakHours = json['breakHours'];
    overtimeAdded = json['overtimeAdded'];
    salaryCycleConsider = json['salaryCycleConsider'];
    considerTimeType = json['considerTimeType'];
    considerTimeValue = json['considerTimeValue'];
    payrollFrequency = json['payrollFrequency'];
    otGiveIn = json['otGiveIn'];
    monthDaysType = json['MonthDaysType'];
    fixDays = json['fixDays'];
    branchScope = json['branch_scope'];
    departmentScope = json['department_scope'];
    designationScope = json['designation_scope'];
    monthlyOtCalType = json['monthly_ot_cal_type'];
    convertWorkedHoursToDays = json['convertWorkedHoursToDays'];
    createdAt = json['createdAt'];
    updatedAt = json['updatedAt'];
    companyMasterID = json['companyMasterID'];
    if (json['ap_branch'] != null) {
      apBranch = <ApBranch>[];
      json['ap_branch'].forEach((v) {
        apBranch!.add(new ApBranch.fromJson(v));
      });
    }
    if (json['ap_dept'] != null) {
      apDept = <ApDept>[];
      json['ap_dept'].forEach((v) {
        apDept!.add(new ApDept.fromJson(v));
      });
    }
    if (json['ap_design'] != null) {
      apDesign = <ApDesign>[];
      json['ap_design'].forEach((v) {
        apDesign!.add(new ApDesign.fromJson(v));
      });
    }
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['salaryPolicyID'] = this.salaryPolicyID;
    data['salaryPolicyName'] = this.salaryPolicyName;
    data['salaryCycleDate'] = this.salaryCycleDate;
    data['salaryCalculationDays'] = this.salaryCalculationDays;
    data['status'] = this.status;
    data['salarycalculationBasedon'] = this.salarycalculationBasedon;
    data['monthlyFixhours'] = this.monthlyFixhours;
    data['dailyFixhours'] = this.dailyFixhours;
    data['holidayHours'] = this.holidayHours;
    data['weekoffHours'] = this.weekoffHours;
    data['leaveHours'] = this.leaveHours;
    data['breakHours'] = this.breakHours;
    data['overtimeAdded'] = this.overtimeAdded;
    data['salaryCycleConsider'] = this.salaryCycleConsider;
    data['considerTimeType'] = this.considerTimeType;
    data['considerTimeValue'] = this.considerTimeValue;
    data['payrollFrequency'] = this.payrollFrequency;
    data['otGiveIn'] = this.otGiveIn;
    data['MonthDaysType'] = this.monthDaysType;
    data['fixDays'] = this.fixDays;
    data['branch_scope'] = this.branchScope;
    data['department_scope'] = this.departmentScope;
    data['designation_scope'] = this.designationScope;
    data['monthly_ot_cal_type'] = this.monthlyOtCalType;
    data['convertWorkedHoursToDays'] = this.convertWorkedHoursToDays;
    data['createdAt'] = this.createdAt;
    data['updatedAt'] = this.updatedAt;
    data['companyMasterID'] = this.companyMasterID;
    if (this.apBranch != null) {
      data['ap_branch'] = this.apBranch!.map((v) => v.toJson()).toList();
    }
    if (this.apDept != null) {
      data['ap_dept'] = this.apDept!.map((v) => v.toJson()).toList();
    }
    if (this.apDesign != null) {
      data['ap_design'] = this.apDesign!.map((v) => v.toJson()).toList();
    }
    return data;
  }
}

class ApBranch {
  String? id;
  String? branchMasterID;
  ApBranch({this.id, this.branchMasterID});

  ApBranch.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    branchMasterID = json['branchMasterID'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['id'] = this.id;
    data['branchMasterID'] = this.branchMasterID;
    return data;
  }
}

class ApDept {
  String? id;
  String? departmentId;
  ApDept({this.id, this.departmentId});

  ApDept.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    departmentId = json['departmentId'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['id'] = this.id;
    data['departmentId'] = this.departmentId;
    return data;
  }
}

class ApDesign {
  String? id;
  String? designationId;
  ApDesign({this.id, this.designationId});

  ApDesign.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    designationId = json['designationId'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['id'] = this.id;
    data['designationId'] = this.designationId;
    return data;
  }
}
