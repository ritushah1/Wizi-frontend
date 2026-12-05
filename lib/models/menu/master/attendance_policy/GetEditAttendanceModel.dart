class GetEditAttendancePolicyModel {
  int? status;
  Data? data;

  GetEditAttendancePolicyModel({this.status, this.data});

  GetEditAttendancePolicyModel.fromJson(Map<String, dynamic> json) {
    status = json['status'];
    data = json['data'] != null ? new Data.fromJson(json['data']) : null;
  }
}

class Data {
  int? attendancePolicyID;
  String? attendancePolicyName;
  int? selfieAttendance;
  int? outsidePunchInPunchOut;
  String? singleMultiplePunchInPunchOut;
  int? automaticAssignShift;
  bool? sandwichLeave;
  bool? beforeAfterLeave;
  bool? weekoffsandwichLeave;
  bool? holidaysandwichLeave;
  bool? hFDBeforeAfterLeave;
  String? considerWorkingHours;
  String? considerOvertimeAfter;
  String? overtimeEntryAfterMin;
  String? attendanceInMobile;
  String? coff;
  dynamic coffhalfday;
  dynamic cofffullday;
  dynamic coffOneAndHalfDay;
  dynamic coffTwoFullDay;
  String? giveOTAs;
  dynamic halfdayCoffEday;
  dynamic fulldayCoffEday;
  dynamic oneAndHalfDayCoffEday;
  dynamic twoDayCoffEday;
  dynamic overtimeHrs;
  int? status;
  String? showinsalaryslip;
  String? consider;
  String? updateByIp;
  String? pfApplicable;
  String? esicApplicable;
  dynamic missPunchMinutes;
  int? selfieWithFaceDetection;
  dynamic autoApprove;
  String? payType;
  dynamic payAmount;
  int? skipMinutesInOvertime;
  String? overtimeType;
  int? typeValue;
  dynamic monthDays;
  String? toShowOT;
  int? payheadMasterId;
  dynamic employeeESICPer;
  dynamic employerESICPer;
  int? preShiftHrsConsideration;
  bool? showShift;
  bool? extraOt;
  int? minExtraOtMins;
  int? extraOtMins;
  String? wHPHPriority;
  bool? setCorrLimit;
  dynamic attCorrLimit;
  String? attBrType;
  List<String>? attBranch;
  int? preShiftMin;
  bool? hfdOT;
  bool? isWHAbsentRule;
  String? outSidePunchPermission;
  bool? autoApproveCoff;
  bool? extraHrsOTonWH;
  String? branchScope;
  String? departmentScope;
  String? designationScope;
  bool? punchInRemarks;
  bool? setCorrDayLimit;
  int? attCorrDayLimit;
  bool? showVisit;
  bool? isShiftShortfall;
  bool? latePunchRestricted;
  bool? shiftBasedRestriction;
  String? holidayCoff;
  String? holidayCoffRuleIn;
  dynamic holidayCoffHalfDay;
  dynamic holidayCoffFullDay;
  dynamic holidayCoffOneHalfDay;
  dynamic holidayCoffTwoDay;
  bool? notifyReportingOnPunch;
  bool? showHomeWorkingHours;
  bool? punchOutRemarks;
  bool? otCalcSetup;
  String? otRatioType;
  dynamic ratio;
  bool? weekOffOtCalcSetup;
  bool? holidayOtCalcSetup;
  dynamic weekOffratio;
  dynamic holidayRatio;
  bool? isNonPresentOT;
  bool? preShiftOT;
  bool? isAttnCorrOnAbsent;
  bool? isTimeCorrAllowed;
  bool? isStatusChangeAllowed;
  bool? isAddLogAllowed;
  String? attnCorrPermission;
  String? autoPunchOutConfig;
  String? punchInInputType;
  String? punchOutInputType;
  String? continuePunchInInputType;
  int? companyMasterID;
  List<ApBranch>? apBranch;
  List<ApDept>? apDept;
  List<ApDesign>? apDesign;
  List<OtCalcSS>? otCalcSS;

  Data(
      {this.attendancePolicyID,
      this.attendancePolicyName,
      this.selfieAttendance,
      this.outsidePunchInPunchOut,
      this.singleMultiplePunchInPunchOut,
      this.automaticAssignShift,
      this.sandwichLeave,
      this.beforeAfterLeave,
      this.weekoffsandwichLeave,
      this.holidaysandwichLeave,
      this.hFDBeforeAfterLeave,
      this.considerWorkingHours,
      this.considerOvertimeAfter,
      this.overtimeEntryAfterMin,
      this.attendanceInMobile,
      this.coff,
      this.coffhalfday,
      this.cofffullday,
      this.coffOneAndHalfDay,
      this.coffTwoFullDay,
      this.giveOTAs,
      this.halfdayCoffEday,
      this.fulldayCoffEday,
      this.oneAndHalfDayCoffEday,
      this.twoDayCoffEday,
      this.overtimeHrs,
      this.status,
      this.showinsalaryslip,
      this.consider,
      this.updateByIp,
      this.pfApplicable,
      this.esicApplicable,
      this.missPunchMinutes,
      this.selfieWithFaceDetection,
      this.autoApprove,
      this.payType,
      this.payAmount,
      this.skipMinutesInOvertime,
      this.overtimeType,
      this.typeValue,
      this.monthDays,
      this.toShowOT,
      this.payheadMasterId,
      this.employeeESICPer,
      this.employerESICPer,
      this.preShiftHrsConsideration,
      this.showShift,
      this.extraOt,
      this.minExtraOtMins,
      this.extraOtMins,
      this.wHPHPriority,
      this.setCorrLimit,
      this.attCorrLimit,
      this.attBrType,
      this.attBranch,
      this.preShiftMin,
      this.hfdOT,
      this.isWHAbsentRule,
      this.outSidePunchPermission,
      this.autoApproveCoff,
      this.extraHrsOTonWH,
      this.branchScope,
      this.departmentScope,
      this.designationScope,
      this.punchInRemarks,
      this.setCorrDayLimit,
      this.attCorrDayLimit,
      this.showVisit,
      this.isShiftShortfall,
      this.latePunchRestricted,
      this.shiftBasedRestriction,
      this.holidayCoff,
      this.holidayCoffRuleIn,
      this.holidayCoffHalfDay,
      this.holidayCoffFullDay,
      this.holidayCoffOneHalfDay,
      this.holidayCoffTwoDay,
      this.notifyReportingOnPunch,
      this.showHomeWorkingHours,
      this.punchOutRemarks,
      this.otCalcSetup,
      this.otRatioType,
      this.ratio,
      this.weekOffOtCalcSetup,
      this.holidayOtCalcSetup,
      this.weekOffratio,
      this.holidayRatio,
      this.isNonPresentOT,
      this.preShiftOT,
      this.isAttnCorrOnAbsent,
      this.isTimeCorrAllowed,
      this.isStatusChangeAllowed,
      this.isAddLogAllowed,
      this.attnCorrPermission,
      this.autoPunchOutConfig,
      this.punchInInputType,
      this.punchOutInputType,
      this.continuePunchInInputType,
      this.companyMasterID,
      this.apBranch,
      this.apDept,
      this.apDesign,
      this.otCalcSS});

  Data.fromJson(Map<String, dynamic> json) {
    attendancePolicyID = json['attendancePolicyID'];
    attendancePolicyName = json['attendancePolicyName'];
    selfieAttendance = json['selfieAttendance'];
    outsidePunchInPunchOut = json['outsidePunchInPunchOut'];
    singleMultiplePunchInPunchOut = json['singleMultiplePunchInPunchOut'];
    automaticAssignShift = json['automaticAssignShift'];
    sandwichLeave = json['sandwichLeave'];
    beforeAfterLeave = json['BeforeAfterLeave'];
    weekoffsandwichLeave = json['weekoffsandwichLeave'];
    holidaysandwichLeave = json['holidaysandwichLeave'];
    hFDBeforeAfterLeave = json['HFDBeforeAfterLeave'];
    considerWorkingHours = json['considerWorkingHours'];
    considerOvertimeAfter = json['considerOvertimeAfter'];
    overtimeEntryAfterMin = json['overtimeEntryAfterMin'];
    attendanceInMobile = json['attendanceInMobile'];
    coff = json['coff'];
    if (json['coffhalfday'] is String || json['coffhalfday'] == null) {
      coffhalfday = json['coffhalfday'];
    } else {
      coffhalfday = json['coffhalfday'].toString();
    }
    if (json['cofffullday'] is String || json['cofffullday'] == null) {
      cofffullday = json['cofffullday'];
    } else {
      cofffullday = json['cofffullday'].toString();
    }
    coffOneAndHalfDay = json['coffOneAndHalfDay'] == null ? "" : json['coffOneAndHalfDay'].toString();
    coffTwoFullDay = json['coffTwoFullDay'] == null ? "" : json['coffTwoFullDay'].toString();
    giveOTAs = json['giveOTAs'];
    halfdayCoffEday = json['halfdayCoffEday'] == null ? "" : json['halfdayCoffEday'].toString();
    fulldayCoffEday = json['fulldayCoffEday'] == null ? "" : json['fulldayCoffEday'].toString();
    oneAndHalfDayCoffEday = json['oneAndHalfDayCoffEday'] == null ? "" : json['oneAndHalfDayCoffEday'].toString();
    twoDayCoffEday = json['twoDayCoffEday'] == null ? "" : json['twoDayCoffEday'].toString();
    overtimeHrs = json['overtimeHrs'];
    status = json['status'];
    showinsalaryslip = json['showinsalaryslip'];
    consider = json['consider'];
    updateByIp = json['updateByIp'];
    pfApplicable = json['pfApplicable'];
    esicApplicable = json['esicApplicable'];
    missPunchMinutes = json['missPunchMinutes']?.toString();
    selfieWithFaceDetection = json['selfieWithFaceDetection'];
    autoApprove = json['autoApprove'];
    payType = json['payType'];
    payAmount = json['payAmount'];
    skipMinutesInOvertime = json['skipMinutesInOvertime'];
    overtimeType = json['overtimeType'];
    typeValue = json['typeValue'];
    monthDays = json['monthDays'];
    toShowOT = json['toShowOT'];
    payheadMasterId = json['payheadMasterId'];
    employeeESICPer = json['employeeESICPer'];
    employerESICPer = json['employerESICPer'];
    preShiftHrsConsideration = json['preShiftHrsConsideration'];
    showShift = json['showShift'];
    extraOt = json['extraOt'];
    minExtraOtMins = json['min_extra_ot_mins'];
    extraOtMins = json['extra_ot_mins'];
    wHPHPriority = json['WHPHPriority'];
    setCorrLimit = json['setCorrLimit'];
    attCorrLimit = json['attCorrLimit'];
    attBrType = json['attBrType'];
    attBranch = json['attBranch'] == null ? [] : json['attBranch']?.cast<String>();
    preShiftMin = json['preShiftMin'];
    hfdOT = json['Hfd_OT'];
    isWHAbsentRule = json['isWHAbsentRule'];
    outSidePunchPermission = json['outSidePunchPermission'];
    autoApproveCoff = json['autoApproveCoff'];
    extraHrsOTonWH = json['extraHrsOTonWH'];
    branchScope = json['branch_scope'];
    departmentScope = json['department_scope'];
    designationScope = json['designation_scope'];
    punchInRemarks = json['punchInRemarks'];
    setCorrDayLimit = json['setCorrDayLimit'];
    attCorrDayLimit = json['attCorrDayLimit'];
    showVisit = json['showVisit'];
    isShiftShortfall = json['isShiftShortfall'];
    latePunchRestricted = json['latePunchRestricted'];
    shiftBasedRestriction = json['shiftBasedRestriction'];
    holidayCoff = json['holidayCoff'];
    holidayCoffRuleIn = json['holidayCoffRuleIn'];
    holidayCoffHalfDay = json['holidayCoffHalfDay']?.toString();
    holidayCoffFullDay = json['holidayCoffFullDay']?.toString();
    holidayCoffOneHalfDay = json['holidayCoffOneHalfDay']?.toString();
    holidayCoffTwoDay = json['holidayCoffTwoDay']?.toString();
    notifyReportingOnPunch = json['notifyReportingOnPunch'];
    showHomeWorkingHours = json['showHomeWorkingHours'];
    punchOutRemarks = json['punchOutRemarks'];
    otCalcSetup = json['otCalcSetup'];
    otRatioType = json['otRatioType'];
    ratio = json['ratio'];
    weekOffOtCalcSetup = json['weekOffOtCalcSetup'];
    holidayOtCalcSetup = json['holidayOtCalcSetup'];
    weekOffratio = json['weekOffratio'];
    holidayRatio = json['holidayRatio'];
    isNonPresentOT = json['isNonPresentOT'];
    preShiftOT = json['preShiftOT'];
    isAttnCorrOnAbsent = json['isAttnCorrOnAbsent'];
    isTimeCorrAllowed = json['isTimeCorrAllowed'];
    isStatusChangeAllowed = json['isStatusChangeAllowed'];
    isAddLogAllowed = json['isAddLogAllowed'];
    attnCorrPermission = json['attnCorrPermission'];
    autoPunchOutConfig = json['autoPunchOutConfig'];
    punchInInputType = json['punchIn_InputType'];
    punchOutInputType = json['punchOut_InputType'];
    continuePunchInInputType = json['continuePunchIn_InputType'];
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
    if (json['otCalcSS'] != null) {
      otCalcSS = <OtCalcSS>[];
      json['otCalcSS'].forEach((v) {
        otCalcSS!.add(OtCalcSS.fromJson(v));
      });
    }
  }
}

class OtCalcSS {
  String? otCalcShiftSlabID;
  String? attendancePolicyID;
  List<String>? shiftIds;
  List<OtCalcSSR>? otCalcSSR;

  OtCalcSS({this.otCalcShiftSlabID, this.attendancePolicyID, this.shiftIds, this.otCalcSSR});

  OtCalcSS.fromJson(Map<String, dynamic> json) {
    otCalcShiftSlabID = json['otCalcShiftSlabID'];
    attendancePolicyID = json['attendancePolicyID'];
    shiftIds = json['shiftIds']?.cast<String>();
    if (json['otCalcSSR'] != null) {
      otCalcSSR = <OtCalcSSR>[];
      json['otCalcSSR'].forEach((v) {
        otCalcSSR!.add(OtCalcSSR.fromJson(v));
      });
    }
  }
}

class OtCalcSSR {
  String? otCalcShiftSlabRatioID;
  String? otCalcShiftSlabID;
  dynamic upToMin;
  dynamic ratio;

  OtCalcSSR({this.otCalcShiftSlabRatioID, this.otCalcShiftSlabID, this.upToMin, this.ratio});

  OtCalcSSR.fromJson(Map<String, dynamic> json) {
    otCalcShiftSlabRatioID = json['otCalcShiftSlabRatioID'];
    otCalcShiftSlabID = json['otCalcShiftSlabID'];
    upToMin = json['upToMin'];
    ratio = json['ratio'];
  }
}

class ApBranch {
  String? attendancePolicyBranchID;
  String? attendancePolicyID;
  String? branchMasterID;
  String? createBy;

  ApBranch({this.attendancePolicyBranchID, this.attendancePolicyID, this.branchMasterID, this.createBy});

  ApBranch.fromJson(Map<String, dynamic> json) {
    attendancePolicyBranchID = json['attendancePolicyBranchID'];
    attendancePolicyID = json['attendancePolicyID'];
    branchMasterID = json['branchMasterID'];
    createBy = json['createBy'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['attendancePolicyBranchID'] = this.attendancePolicyBranchID;
    data['attendancePolicyID'] = this.attendancePolicyID;
    data['branchMasterID'] = this.branchMasterID;
    data['createBy'] = this.createBy;
    return data;
  }
}

class ApDept {
  String? attendancePolicyDepartmentID;
  String? attendancePolicyID;
  String? departmentId;

  ApDept({this.attendancePolicyDepartmentID, this.attendancePolicyID, this.departmentId});

  ApDept.fromJson(Map<String, dynamic> json) {
    attendancePolicyDepartmentID = json['attendancePolicyDepartmentID'];
    attendancePolicyID = json['attendancePolicyID'];
    departmentId = json['departmentId'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['attendancePolicyDepartmentID'] = this.attendancePolicyDepartmentID;
    data['attendancePolicyID'] = this.attendancePolicyID;
    data['departmentId'] = this.departmentId;
    return data;
  }
}

class ApDesign {
  String? attendancePolicyDesignationID;
  String? attendancePolicyID;
  String? designationId;

  ApDesign({this.attendancePolicyDesignationID, this.attendancePolicyID, this.designationId});

  ApDesign.fromJson(Map<String, dynamic> json) {
    attendancePolicyDesignationID = json['attendancePolicyDesignationID'];
    attendancePolicyID = json['attendancePolicyID'];
    designationId = json['designationId'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['attendancePolicyDesignationID'] = this.attendancePolicyDesignationID;
    data['attendancePolicyID'] = this.attendancePolicyID;
    data['designationId'] = this.designationId;
    return data;
  }
}
