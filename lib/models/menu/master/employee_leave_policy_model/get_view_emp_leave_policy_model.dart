class GetViewEmpLeavePolicyModel {
  Data? data;
  String? message;

  GetViewEmpLeavePolicyModel({this.data, this.message});

  GetViewEmpLeavePolicyModel.fromJson(Map<String, dynamic> json) {
    data = json['data'] != null ? new Data.fromJson(json['data']) : null;
    message = json['message'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['message'] = this.message;
    return data;
  }
}

class Data {
  int? id;
  String? leavePolicyName;
  String? leaveType;
  dynamic yearlyLeave;
  String? leaveOperationalYear;
  dynamic minDaysRequire;
  String? earnBaseType;
  String? creditPeriod;
  int? creditDate;
  String? creditType;
  String? carryForward;
  String? carryForwardLimit;
  dynamic leavesToCarryForward;
  String? leaveLapse;
  dynamic allowFutureApplyDays;
  dynamic allowPastApplyDays;
  dynamic allowMinInMonth;
  dynamic allowMaxInMonth;
  dynamic allowHalfDays;
  List<String>? employementType;
  String? leaveEncashment;
  dynamic cappingLeaveEncashment;
  int? createBy;
  int? updateBy;
  dynamic minLeaveAttachment;
  String? leaveOnNoticePeriod;
  String? leaveOnProbation;
  int? probationDays;
  dynamic presentDays;
  bool? isAdminApplicable;
  bool? isAutoAdjusted;
  dynamic autoAdjustedPriority;
  List<String>? priority;
  dynamic expiryDays;
  bool? monthlyCFENCLPS;
  bool? isMonthlyCF;
  dynamic monthlyCFLimit;
  bool? isMonthlyENC;
  dynamic monthlyENCLimit;
  bool? isMonthlyLPS;
  dynamic monthlyLPSLimit;
  bool? quarterlyCFENCLPS;
  bool? isQuarterlyCF;
  dynamic quarterlyCFLimit;
  bool? isQuarterlyENC;
  dynamic quarterlyENCLimit;
  bool? isQuarterlyLPS;
  dynamic quarterlyLPSLimit;
  bool? halfYearlyCFENCLPS;
  bool? isHalfYearlyCF;
  dynamic halfYearlyCFLimit;
  bool? isHalfYearlyENC;
  dynamic halfYearlyENCLimit;
  bool? isHalfYearlyLPS;
  dynamic halfYearlyLPSLimit;
  bool? yearlyCFENCLPS;
  bool? isYearlyCF;
  dynamic yearlyCFLimit;
  bool? isYearlyENC;
  dynamic yearlyENCLimit;
  bool? isYearlyLPS;
  dynamic yearlyLPSLimit;
  int? fixedAmountENC;
  List<int>? payheadIds;
  dynamic ratio;
  int? allowMaxInQuarter;
  dynamic allowMaxInHalfYear;
  int? allowMaxInYear;
  bool? isAutoApprove;
  dynamic autoApproveLimit;
  String? branchScope;
  String? departmentScope;
  String? designationScope;
  bool? applyLeave;
  bool? showLeaveBalance;
  bool? leaveEncashmentAtFNF;
  String? minServiceDuration;
  String? earnedLeaveCreditType;
  String? clubbedLeave;
  List<int>? clubIDs;
  bool? isHalfDayClubbing;
  int? allowMin;
  int? leaveId;
  int? companyMasterId;
  List<ApBranch>? apBranch;
  List<ApDept>? apDept;
  List<ApDesign>? apDesign;
  Data(
      {this.id,
      this.leavePolicyName,
      this.leaveType,
      this.yearlyLeave,
      this.leaveOperationalYear,
      this.minDaysRequire,
      this.earnBaseType,
      this.creditPeriod,
      this.creditDate,
      this.creditType,
      this.carryForward,
      this.carryForwardLimit,
      this.leavesToCarryForward,
      this.leaveLapse,
      this.allowFutureApplyDays,
      this.allowPastApplyDays,
      this.allowMinInMonth,
      this.allowMaxInMonth,
      this.allowHalfDays,
      this.employementType,
      this.leaveEncashment,
      this.cappingLeaveEncashment,
      this.createBy,
      this.updateBy,
      this.minLeaveAttachment,
      this.leaveOnNoticePeriod,
      this.leaveOnProbation,
      this.probationDays,
      this.presentDays,
      this.isAdminApplicable,
      this.isAutoAdjusted,
      this.autoAdjustedPriority,
      this.priority,
      this.expiryDays,
      this.monthlyCFENCLPS,
      this.isMonthlyCF,
      this.monthlyCFLimit,
      this.isMonthlyENC,
      this.monthlyENCLimit,
      this.isMonthlyLPS,
      this.monthlyLPSLimit,
      this.quarterlyCFENCLPS,
      this.isQuarterlyCF,
      this.quarterlyCFLimit,
      this.isQuarterlyENC,
      this.quarterlyENCLimit,
      this.isQuarterlyLPS,
      this.quarterlyLPSLimit,
      this.halfYearlyCFENCLPS,
      this.isHalfYearlyCF,
      this.halfYearlyCFLimit,
      this.isHalfYearlyENC,
      this.halfYearlyENCLimit,
      this.isHalfYearlyLPS,
      this.halfYearlyLPSLimit,
      this.yearlyCFENCLPS,
      this.isYearlyCF,
      this.yearlyCFLimit,
      this.isYearlyENC,
      this.yearlyENCLimit,
      this.isYearlyLPS,
      this.yearlyLPSLimit,
      this.fixedAmountENC,
      this.payheadIds,
      this.ratio,
      this.allowMaxInQuarter,
      this.allowMaxInHalfYear,
      this.allowMaxInYear,
      this.isAutoApprove,
      this.autoApproveLimit,
      this.branchScope,
      this.departmentScope,
      this.designationScope,
      this.applyLeave,
      this.showLeaveBalance,
      this.leaveEncashmentAtFNF,
      this.minServiceDuration,
      this.earnedLeaveCreditType,
      this.clubbedLeave,
      this.clubIDs,
      this.isHalfDayClubbing,
      this.allowMin,
      this.leaveId,
      this.companyMasterId,
      this.apBranch,
      this.apDept,
      this.apDesign});

  Data.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    leavePolicyName = json['leavePolicyName'];
    leaveType = json['leaveType'];
    yearlyLeave = json['yearlyLeave'];
    leaveOperationalYear = json['leaveOperationalYear'];
    minDaysRequire = json['minDaysRequire'];
    earnBaseType = json['earnBaseType'];
    creditPeriod = json['creditPeriod'];
    creditDate = json['creditDate'];
    creditType = json['creditType'];
    carryForward = json['carryForward'];
    carryForwardLimit = json['carryForwardLimit'];
    leavesToCarryForward = json['leavesToCarryForward'];
    leaveLapse = json['leaveLapse'];
    allowFutureApplyDays = json['allowFutureApplyDays'];
    allowPastApplyDays = json['allowPastApplyDays'];
    allowMinInMonth = json['allowMinInMonth'];
    allowMaxInMonth = json['allowMaxInMonth'];
    allowHalfDays = json['allowHalfDays'];
    employementType = json['employementType']?.cast<String>();
    leaveEncashment = json['leaveEncashment'];
    cappingLeaveEncashment = json['cappingLeaveEncashment'];
    createBy = json['createBy'];
    updateBy = json['updateBy'];
    minLeaveAttachment = json['min_leave_attachment'];
    leaveOnNoticePeriod = json['leaveOnNoticePeriod'];
    leaveOnProbation = json['leaveOnProbation'];
    probationDays = json['probationDays'];
    presentDays = json['presentDays'];
    isAdminApplicable = json['isAdminApplicable'];
    isAutoAdjusted = json['isAutoAdjusted'];
    autoAdjustedPriority = json['autoAdjustedPriority'];
    priority = json['priority'] == null ? [] : json['priority']?.cast<String>();
    expiryDays = json['expiryDays'];
    monthlyCFENCLPS = json['monthly_CF_ENC_LPS'];
    isMonthlyCF = json['isMonthly_CF'];
    monthlyCFLimit = json['monthly_CF_limit'];
    isMonthlyENC = json['isMonthly_ENC'];
    monthlyENCLimit = json['monthly_ENC_limit'];
    isMonthlyLPS = json['isMonthly_LPS'];
    monthlyLPSLimit = json['monthly_LPS_limit'];
    quarterlyCFENCLPS = json['quarterly_CF_ENC_LPS'];
    isQuarterlyCF = json['isQuarterly_CF'];
    quarterlyCFLimit = json['quarterly_CF_limit'];
    isQuarterlyENC = json['isQuarterly_ENC'];
    quarterlyENCLimit = json['quarterly_ENC_limit'];
    isQuarterlyLPS = json['isQuarterly_LPS'];
    quarterlyLPSLimit = json['quarterly_LPS_limit'];
    halfYearlyCFENCLPS = json['halfYearly_CF_ENC_LPS'];
    isHalfYearlyCF = json['isHalfYearly_CF'];
    halfYearlyCFLimit = json['halfYearly_CF_limit'];
    isHalfYearlyENC = json['isHalfYearly_ENC'];
    halfYearlyENCLimit = json['halfYearly_ENC_limit'];
    isHalfYearlyLPS = json['isHalfYearly_LPS'];
    halfYearlyLPSLimit = json['halfYearly_LPS_limit'];
    yearlyCFENCLPS = json['yearly_CF_ENC_LPS'];
    isYearlyCF = json['isYearly_CF'];
    yearlyCFLimit = json['yearly_CF_limit'];
    isYearlyENC = json['isYearly_ENC'];
    yearlyENCLimit = json['yearly_ENC_limit'];
    isYearlyLPS = json['isYearly_LPS'];
    yearlyLPSLimit = json['yearly_LPS_limit'];
    fixedAmountENC = json['fixedAmount_ENC'];
    payheadIds = json['payheadIds'] == null ? [] : json['payheadIds']?.cast<int>();
    ratio = json['ratio'];
    allowMaxInQuarter = json['allowMaxInQuarter'];
    allowMaxInHalfYear = json['allowMaxInHalfYear'];
    allowMaxInYear = json['allowMaxInYear'];
    isAutoApprove = json['isAutoApprove'];
    autoApproveLimit = json['autoApproveLimit'];
    branchScope = json['branch_scope'];
    departmentScope = json['department_scope'];
    designationScope = json['designation_scope'];
    applyLeave = json['applyLeave'];
    showLeaveBalance = json['showLeaveBalance'];
    leaveEncashmentAtFNF = json['leaveEncashmentAtFNF'];
    minServiceDuration = json['minServiceDuration']?.toString();
    earnedLeaveCreditType = json['earnedLeaveCreditType'];
    clubbedLeave = json['clubbedLeave'];
    clubIDs = json['clubIDs'] == null ? null : json['clubIDs']?.cast<int>();
    isHalfDayClubbing = json['isHalfDayClubbing'];
    allowMin = json['allowMin'];
    leaveId = json['leaveId'];
    companyMasterId = json['companyMasterId'];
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
