class SalaryRegisterListModel {
  int? status;
  List<Data>? data;
  String? totalcount;

  SalaryRegisterListModel({this.status, this.data, this.totalcount});

  SalaryRegisterListModel.fromJson(Map<String, dynamic> json) {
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
  String? employeeCode;
  String? employeeName;
  String? contactNo;
  String? company;
  String? branch;
  String? department;
  String? designation;
  String? division;
  String? workingArea;
  String? joiningDate;
  String? salaryType;
  String? accountNo;
  String? iFSCNo;
  String? eSICNo;
  String? uANNo;
  dynamic paidDays;
  dynamic unPaidDays;
  dynamic extraDays;
  dynamic overtimeHours;
  dynamic workingHours;
  dynamic present;
  dynamic absent;
  dynamic holiday;
  dynamic weekOff;
  dynamic paidLeave;
  dynamic unpaidLeave;
  dynamic attendancePenalty;
  dynamic totalDays;
  dynamic monthDays;
  dynamic actualBASIC;
  dynamic actualHRA;
  dynamic actualMEDICALALLOWANCE;
  dynamic actualOtherAll;
  dynamic actualLTA;
  dynamic actualEducationAll;
  dynamic actualMobileInternetAllownace;
  dynamic actualGROSS;
  dynamic actualOutfitAllowance;
  dynamic cTC;
  dynamic bASIC;
  dynamic pF;
  dynamic ePF;
  dynamic bonus;
  dynamic gRATUITYCONTRIBUTION;
  dynamic mEDICALALLOWANCE;
  dynamic tDS;
  dynamic depositPayable;
  dynamic bonusPay;
  dynamic weekOffSalary;
  dynamic deposit;
  dynamic nETSALARY;
  dynamic penalty;
  dynamic gRATUITY;
  dynamic eDLI;
  dynamic leaveEncashment;
  dynamic pLIPerformanceLinkedIncentive;
  dynamic gROSS;
  dynamic outfitAllowance;
  dynamic mobileInternetAllownace;
  dynamic oVERTIME;
  dynamic employeePenalty;
  dynamic adminCharges;
  dynamic incentive;
  dynamic educationAll;
  dynamic leaveTravelAllowance;
  dynamic otherAll;
  dynamic lWF;
  dynamic loan;
  dynamic pTAX;
  dynamic aDVANCESALARY;
  dynamic eSI;
  dynamic eSICO;
  dynamic ePS;
  dynamic convance;
  dynamic actualPLIPerformanceLinkedIncentive;
  dynamic hRA;
  dynamic actualCONVALL;

  Data(
      {this.employeeCode,
      this.employeeName,
      this.contactNo,
      this.company,
      this.branch,
      this.department,
      this.designation,
      this.division,
      this.workingArea,
      this.joiningDate,
      this.salaryType,
      this.accountNo,
      this.iFSCNo,
      this.eSICNo,
      this.uANNo,
      this.paidDays,
      this.unPaidDays,
      this.extraDays,
      this.overtimeHours,
      this.workingHours,
      this.present,
      this.absent,
      this.holiday,
      this.weekOff,
      this.paidLeave,
      this.unpaidLeave,
      this.attendancePenalty,
      this.totalDays,
      this.monthDays,
      this.actualBASIC,
      this.actualHRA,
      this.actualMEDICALALLOWANCE,
      this.actualOtherAll,
      this.actualLTA,
      this.actualEducationAll,
      this.actualMobileInternetAllownace,
      this.actualGROSS,
      this.actualOutfitAllowance,
      this.cTC,
      this.bASIC,
      this.pF,
      this.ePF,
      this.bonus,
      this.gRATUITYCONTRIBUTION,
      this.mEDICALALLOWANCE,
      this.tDS,
      this.depositPayable,
      this.bonusPay,
      this.weekOffSalary,
      this.deposit,
      this.nETSALARY,
      this.penalty,
      this.gRATUITY,
      this.eDLI,
      this.leaveEncashment,
      this.pLIPerformanceLinkedIncentive,
      this.gROSS,
      this.outfitAllowance,
      this.mobileInternetAllownace,
      this.oVERTIME,
      this.employeePenalty,
      this.adminCharges,
      this.incentive,
      this.educationAll,
      this.leaveTravelAllowance,
      this.otherAll,
      this.lWF,
      this.loan,
      this.pTAX,
      this.aDVANCESALARY,
      this.eSI,
      this.eSICO,
      this.ePS,
      this.convance,
      this.actualPLIPerformanceLinkedIncentive,
      this.hRA,
      this.actualCONVALL});

  Data.fromJson(Map<String, dynamic> json) {
    employeeCode = json['Employee Code'];
    employeeName = json['Employee Name'];
    contactNo = json['Contact No'];
    company = json['Company'];
    branch = json['Branch'];
    department = json['Department'];
    designation = json['Designation'];
    division = json['Division'];
    workingArea = json['Working Area'];
    joiningDate = json['Joining Date'];
    salaryType = json['Salary Type'];
    accountNo = json['Account No'];
    iFSCNo = json['IFSC No'];
    eSICNo = json['ESIC No'];
    uANNo = json['UAN No'];
    paidDays = json['Paid Days'];
    unPaidDays = json['UnPaid Days'];
    extraDays = json['Extra Days'];
    overtimeHours = json['Overtime Hours'];
    workingHours = json['Working Hours'];
    present = json['Present'];
    absent = json['Absent'];
    holiday = json['Holiday'];
    weekOff = json['WeekOff'];
    paidLeave = json['Paid Leave'];
    unpaidLeave = json['Unpaid Leave'];
    attendancePenalty = json['Attendance Penalty'];
    totalDays = json['Total Days'];
    monthDays = json['Month Days'];
    actualBASIC = json['Actual_BASIC'];
    actualHRA = json['Actual_HRA'];
    actualMEDICALALLOWANCE = json['Actual_MEDICAL ALLOWANCE'];
    actualOtherAll = json['Actual_Other All.'];
    actualLTA = json['Actual_LTA'];
    actualEducationAll = json['Actual_Education All'];
    actualMobileInternetAllownace = json['Actual_Mobile Internet Allownace'];
    actualGROSS = json['Actual_GROSS'];
    actualOutfitAllowance = json['Actual_Outfit Allowance'];
    cTC = json['CTC'];
    bASIC = json['BASIC'];
    pF = json['PF'];
    ePF = json['EPF'];
    bonus = json['Bonus'];
    gRATUITYCONTRIBUTION = json['GRATUITY CONTRIBUTION'];
    mEDICALALLOWANCE = json['MEDICAL ALLOWANCE'];
    tDS = json['TDS'];
    depositPayable = json['Deposit Payable'];
    bonusPay = json['Bonus Pay'];
    weekOffSalary = json['Week Off Salary'];
    deposit = json['Deposit'];
    nETSALARY = json['NET SALARY'];
    penalty = json['Penalty'];
    gRATUITY = json['GRATUITY'];
    eDLI = json['EDLI'];
    leaveEncashment = json['Leave Encashment'];
    pLIPerformanceLinkedIncentive = json['PLI (Performance Linked Incentive)'];
    gROSS = json['GROSS'];
    outfitAllowance = json['Outfit Allowance'];
    mobileInternetAllownace = json['Mobile Internet Allownace'];
    oVERTIME = json['OVERTIME'];
    employeePenalty = json['Employee Penalty'];
    adminCharges = json['Admin. Charges'];
    incentive = json['Incentive'];
    educationAll = json['Education All'];
    leaveTravelAllowance = json['Leave Travel Allowance'];
    otherAll = json['Other All.'];
    lWF = json['LWF'];
    loan = json['Loan'];
    pTAX = json['P.TAX'];
    aDVANCESALARY = json['ADVANCE SALARY'];
    eSI = json['E.S.I.'];
    eSICO = json['E.S.I.(CO)'];
    ePS = json['EPS'];
    convance = json['Convance'];
    actualPLIPerformanceLinkedIncentive = json['Actual_PLI (Performance Linked Incentive)'];
    hRA = json['HRA'];
    actualCONVALL = json['Actual_CONV. ALL.'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['Employee Code'] = this.employeeCode;
    data['Employee Name'] = this.employeeName;
    data['Contact No'] = this.contactNo;
    data['Company'] = this.company;
    data['Branch'] = this.branch;
    data['Department'] = this.department;
    data['Designation'] = this.designation;
    data['Division'] = this.division;
    data['Working Area'] = this.workingArea;
    data['Joining Date'] = this.joiningDate;
    data['Salary Type'] = this.salaryType;
    data['Account No'] = this.accountNo;
    data['IFSC No'] = this.iFSCNo;
    data['ESIC No'] = this.eSICNo;
    data['UAN No'] = this.uANNo;
    data['Paid Days'] = this.paidDays;
    data['UnPaid Days'] = this.unPaidDays;
    data['Extra Days'] = this.extraDays;
    data['Overtime Hours'] = this.overtimeHours;
    data['Working Hours'] = this.workingHours;
    data['Present'] = this.present;
    data['Absent'] = this.absent;
    data['Holiday'] = this.holiday;
    data['WeekOff'] = this.weekOff;
    data['Paid Leave'] = this.paidLeave;
    data['Unpaid Leave'] = this.unpaidLeave;
    data['Attendance Penalty'] = this.attendancePenalty;
    data['Total Days'] = this.totalDays;
    data['Month Days'] = this.monthDays;
    data['Actual_BASIC'] = this.actualBASIC;
    data['Actual_HRA'] = this.actualHRA;
    data['Actual_MEDICAL ALLOWANCE'] = this.actualMEDICALALLOWANCE;
    data['Actual_Other All.'] = this.actualOtherAll;
    data['Actual_LTA'] = this.actualLTA;
    data['Actual_Education All'] = this.actualEducationAll;
    data['Actual_Mobile Internet Allownace'] = this.actualMobileInternetAllownace;
    data['Actual_GROSS'] = this.actualGROSS;
    data['Actual_Outfit Allowance'] = this.actualOutfitAllowance;
    data['CTC'] = this.cTC;
    data['BASIC'] = this.bASIC;
    data['PF'] = this.pF;
    data['EPF'] = this.ePF;
    data['Bonus'] = this.bonus;
    data['GRATUITY CONTRIBUTION'] = this.gRATUITYCONTRIBUTION;
    data['MEDICAL ALLOWANCE'] = this.mEDICALALLOWANCE;
    data['TDS'] = this.tDS;
    data['Deposit Payable'] = this.depositPayable;
    data['Bonus Pay'] = this.bonusPay;
    data['Week Off Salary'] = this.weekOffSalary;
    data['Deposit'] = this.deposit;
    data['NET SALARY'] = this.nETSALARY;
    data['Penalty'] = this.penalty;
    data['GRATUITY'] = this.gRATUITY;
    data['EDLI'] = this.eDLI;
    data['Leave Encashment'] = this.leaveEncashment;
    data['PLI (Performance Linked Incentive)'] = this.pLIPerformanceLinkedIncentive;
    data['GROSS'] = this.gROSS;
    data['Outfit Allowance'] = this.outfitAllowance;
    data['Mobile Internet Allownace'] = this.mobileInternetAllownace;
    data['OVERTIME'] = this.oVERTIME;
    data['Employee Penalty'] = this.employeePenalty;
    data['Admin. Charges'] = this.adminCharges;
    data['Incentive'] = this.incentive;
    data['Education All'] = this.educationAll;
    data['Leave Travel Allowance'] = this.leaveTravelAllowance;
    data['Other All.'] = this.otherAll;
    data['LWF'] = this.lWF;
    data['Loan'] = this.loan;
    data['P.TAX'] = this.pTAX;
    data['ADVANCE SALARY'] = this.aDVANCESALARY;
    data['E.S.I.'] = this.eSI;
    data['E.S.I.(CO)'] = this.eSICO;
    data['EPS'] = this.ePS;
    data['Convance'] = this.convance;
    data['Actual_PLI (Performance Linked Incentive)'] = this.actualPLIPerformanceLinkedIncentive;
    data['HRA'] = this.hRA;
    data['Actual_CONV. ALL.'] = this.actualCONVALL;
    return data;
  }
}
