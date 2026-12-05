class EmpWiseSalaryListModel {
  int? status;
  List<Data>? data;
  int? totalCount;

  EmpWiseSalaryListModel({this.status, this.data, this.totalCount});

  EmpWiseSalaryListModel.fromJson(Map<String, dynamic> json) {
    status = json['status'];
    if (json['data'] != null) {
      data = <Data>[];
      json['data'].forEach((v) {
        data!.add(new Data.fromJson(v));
      });
    }
    totalCount = json['totalCount'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['status'] = this.status;
    if (this.data != null) {
      data['data'] = this.data!.map((v) => v.toJson()).toList();
    }
    data['totalCount'] = this.totalCount;
    return data;
  }
}

class Data {
  int? userMasterID;
  String? companyMasterID;
  String? displayName;
  String? userNumber;
  String? branch;
  String? designation;
  String? department;
  String? division;
  String? workingArea;
  String? employeeCode;
  String? joiningDate;
  List<SalaryData>? salaryData;
  Total? total;

  Data(
      {this.userMasterID,
      this.companyMasterID,
      this.displayName,
      this.userNumber,
      this.branch,
      this.designation,
      this.department,
      this.division,
      this.workingArea,
      this.employeeCode,
      this.joiningDate,
      this.salaryData,
      this.total});

  Data.fromJson(Map<String, dynamic> json) {
    userMasterID = json['userMasterID'];
    companyMasterID = json['companyMasterID'];
    displayName = json['displayName'];
    userNumber = json['userNumber'];
    branch = json['branch'];
    designation = json['designation'];
    department = json['department'];
    division = json['division'];
    workingArea = json['workingArea'];
    employeeCode = json['employeeCode'];
    joiningDate = json['joiningDate'];
    if (json['salaryData'] != null) {
      salaryData = <SalaryData>[];
      json['salaryData'].forEach((v) {
        salaryData!.add(new SalaryData.fromJson(v));
      });
    }
    total = json['total'] != null ? new Total.fromJson(json['total']) : null;
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['userMasterID'] = this.userMasterID;
    data['companyMasterID'] = this.companyMasterID;
    data['displayName'] = this.displayName;
    data['userNumber'] = this.userNumber;
    data['branch'] = this.branch;
    data['designation'] = this.designation;
    data['department'] = this.department;
    data['division'] = this.division;
    data['workingArea'] = this.workingArea;
    data['employeeCode'] = this.employeeCode;
    data['joiningDate'] = this.joiningDate;
    if (this.salaryData != null) {
      data['salaryData'] = this.salaryData!.map((v) => v.toJson()).toList();
    }
    if (this.total != null) {
      data['total'] = this.total!.toJson();
    }
    return data;
  }
}

class SalaryData {
  String? salaryFromYYYYMM;
  List<AchildData>? achildData;
  List<BchildData>? bchildData;
  List<CchildData>? cchildData;
  List<dynamic>? extraAchild;
  GrossData? grossData;
  NetPayData? netPayData;
  NetPayData? ctcData;
  bool? salaryCal;
  String? salaryMasterID;
  SalaryScale? salaryScale;
  dynamic days;
  String? salaryPaidDate;
  String? pFPaidDate;
  String? eSICPaidDate;
  String? pTPaidDate;

  SalaryData(
      {this.salaryFromYYYYMM,
      this.achildData,
      this.bchildData,
      this.cchildData,
      this.extraAchild,
      this.grossData,
      this.netPayData,
      this.ctcData,
      this.salaryCal,
      this.salaryMasterID,
      this.salaryScale,
      this.days,
      this.salaryPaidDate,
      this.pFPaidDate,
      this.eSICPaidDate,
      this.pTPaidDate});

  SalaryData.fromJson(Map<String, dynamic> json) {
    salaryFromYYYYMM = json['salaryFromYYYYMM'];
    if (json['achildData'] != null) {
      achildData = <AchildData>[];
      json['achildData'].forEach((v) {
        achildData!.add(new AchildData.fromJson(v));
      });
    }
    if (json['bchildData'] != null) {
      bchildData = <BchildData>[];
      json['bchildData'].forEach((v) {
        bchildData!.add(new BchildData.fromJson(v));
      });
    }
    if (json['cchildData'] != null) {
      cchildData = <CchildData>[];
      json['cchildData'].forEach((v) {
        cchildData!.add(new CchildData.fromJson(v));
      });
    }
    if (json['extra_achild'] != null) {
      extraAchild = <dynamic>[];
      json['extra_achild'].forEach((v) {
        extraAchild!.add(v);
      });
    }
    grossData = json['grossData'] != null
        ? new GrossData.fromJson(json['grossData'])
        : null;
    netPayData = json['netPayData'] != null
        ? new NetPayData.fromJson(json['netPayData'])
        : null;
    ctcData = json['ctcData'] != null
        ? new NetPayData.fromJson(json['ctcData'])
        : null;
    salaryCal = json['salary_Cal'];
    salaryMasterID = json['salaryMasterID'];
    salaryScale = json['salaryScale'] != null
        ? new SalaryScale.fromJson(json['salaryScale'])
        : null;
    days = json['days'];
    salaryPaidDate = json['Salary PaidDate'];
    pFPaidDate = json['PF PaidDate'];
    eSICPaidDate = json['ESIC PaidDate'];
    pTPaidDate = json['PT PaidDate'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['salaryFromYYYYMM'] = this.salaryFromYYYYMM;
    if (this.achildData != null) {
      data['achildData'] = this.achildData!.map((v) => v.toJson()).toList();
    }
    if (this.bchildData != null) {
      data['bchildData'] = this.bchildData!.map((v) => v.toJson()).toList();
    }
    if (this.cchildData != null) {
      data['cchildData'] = this.cchildData!.map((v) => v.toJson()).toList();
    }
    if (this.extraAchild != null) {
      data['extra_achild'] = this.extraAchild!.map((v) => v).toList();
    }
    if (this.grossData != null) {
      data['grossData'] = this.grossData!.toJson();
    }
    if (this.netPayData != null) {
      data['netPayData'] = this.netPayData!.toJson();
    }
    if (this.ctcData != null) {
      data['ctcData'] = this.ctcData!.toJson();
    }
    data['salary_Cal'] = this.salaryCal;
    data['salaryMasterID'] = this.salaryMasterID;
    if (this.salaryScale != null) {
      data['salaryScale'] = this.salaryScale!.toJson();
    }
    data['days'] = this.days;
    data['Salary PaidDate'] = this.salaryPaidDate;
    data['PF PaidDate'] = this.pFPaidDate;
    data['ESIC PaidDate'] = this.eSICPaidDate;
    data['PT PaidDate'] = this.pTPaidDate;
    return data;
  }
}

class AchildData {
  String? salaryFieldSrNo;
  String? salaryFieldSide;
  dynamic employeeSalaryAmount;
  String? considerIn;
  String? payheadDisplayName;
  String? payheadName;
  int? payheadMasterId;
  String? incentiveDate;
  String? incentivetypeID;

  AchildData(
      {this.salaryFieldSrNo,
      this.salaryFieldSide,
      this.employeeSalaryAmount,
      this.considerIn,
      this.payheadDisplayName,
      this.payheadName,
      this.payheadMasterId,
      this.incentiveDate,
      this.incentivetypeID});

  AchildData.fromJson(Map<String, dynamic> json) {
    salaryFieldSrNo = json['salaryFieldSrNo'];
    salaryFieldSide = json['salaryFieldSide'];
    employeeSalaryAmount = json['EmployeeSalaryAmount'];
    considerIn = json['considerIn'];
    payheadDisplayName = json['payheadDisplayName'];
    payheadName = json['payheadName'];
    payheadMasterId = json['payheadMasterId'];
    incentiveDate = json['incentiveDate'];
    incentivetypeID = json['IncentivetypeID'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['salaryFieldSrNo'] = this.salaryFieldSrNo;
    data['salaryFieldSide'] = this.salaryFieldSide;
    data['EmployeeSalaryAmount'] = this.employeeSalaryAmount;
    data['considerIn'] = this.considerIn;
    data['payheadDisplayName'] = this.payheadDisplayName;
    data['payheadName'] = this.payheadName;
    data['payheadMasterId'] = this.payheadMasterId;
    data['incentiveDate'] = this.incentiveDate;
    data['IncentivetypeID'] = this.incentivetypeID;
    return data;
  }
}

class BchildData {
  String? salaryFieldSrNo;
  String? salaryFieldSide;
  dynamic employeeSalaryAmount;
  String? payheadDisplayName;
  String? payheadName;
  int? payheadMasterId;

  BchildData(
      {this.salaryFieldSrNo,
      this.salaryFieldSide,
      this.employeeSalaryAmount,
      this.payheadDisplayName,
      this.payheadName,
      this.payheadMasterId});

  BchildData.fromJson(Map<String, dynamic> json) {
    salaryFieldSrNo = json['salaryFieldSrNo'];
    salaryFieldSide = json['salaryFieldSide'];
    employeeSalaryAmount = json['EmployeeSalaryAmount'];
    payheadDisplayName = json['payheadDisplayName'];
    payheadName = json['payheadName'];
    payheadMasterId = json['payheadMasterId'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['salaryFieldSrNo'] = this.salaryFieldSrNo;
    data['salaryFieldSide'] = this.salaryFieldSide;
    data['EmployeeSalaryAmount'] = this.employeeSalaryAmount;
    data['payheadDisplayName'] = this.payheadDisplayName;
    data['payheadName'] = this.payheadName;
    data['payheadMasterId'] = this.payheadMasterId;
    return data;
  }
}

class CchildData {
  String? salaryFieldSrNo;
  String? salaryFieldSide;
  dynamic employeeSalaryAmount;
  dynamic considerIn;
  String? payheadDisplayName;
  String? payheadName;
  int? payheadMasterId;

  CchildData(
      {this.salaryFieldSrNo,
      this.salaryFieldSide,
      this.employeeSalaryAmount,
      this.considerIn,
      this.payheadDisplayName,
      this.payheadName,
      this.payheadMasterId});

  CchildData.fromJson(Map<String, dynamic> json) {
    salaryFieldSrNo = json['salaryFieldSrNo'];
    salaryFieldSide = json['salaryFieldSide'];
    employeeSalaryAmount = json['EmployeeSalaryAmount'];
    considerIn = json['considerIn'];
    payheadDisplayName = json['payheadDisplayName'];
    payheadName = json['payheadName'];
    payheadMasterId = json['payheadMasterId'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['salaryFieldSrNo'] = this.salaryFieldSrNo;
    data['salaryFieldSide'] = this.salaryFieldSide;
    data['EmployeeSalaryAmount'] = this.employeeSalaryAmount;
    data['considerIn'] = this.considerIn;
    data['payheadDisplayName'] = this.payheadDisplayName;
    data['payheadName'] = this.payheadName;
    data['payheadMasterId'] = this.payheadMasterId;
    return data;
  }
}

class GrossData {
  String? salaryFieldSrNo;
  String? salaryFieldSide;
  dynamic employeeSalaryAmount;
  String? considerIn;
  dynamic payheadDisplayName;
  String? payheadName;
  int? payheadMasterId;

  GrossData(
      {this.salaryFieldSrNo,
      this.salaryFieldSide,
      this.employeeSalaryAmount,
      this.considerIn,
      this.payheadDisplayName,
      this.payheadName,
      this.payheadMasterId});

  GrossData.fromJson(Map<String, dynamic> json) {
    salaryFieldSrNo = json['salaryFieldSrNo'];
    salaryFieldSide = json['salaryFieldSide'];
    employeeSalaryAmount = json['EmployeeSalaryAmount'];
    considerIn = json['considerIn'];
    payheadDisplayName = json['payheadDisplayName'];
    payheadName = json['payheadName'];
    payheadMasterId = json['payheadMasterId'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['salaryFieldSrNo'] = this.salaryFieldSrNo;
    data['salaryFieldSide'] = this.salaryFieldSide;
    data['EmployeeSalaryAmount'] = this.employeeSalaryAmount;
    data['considerIn'] = this.considerIn;
    data['payheadDisplayName'] = this.payheadDisplayName;
    data['payheadName'] = this.payheadName;
    data['payheadMasterId'] = this.payheadMasterId;
    return data;
  }
}

class NetPayData {
  String? salaryFieldSrNo;
  String? salaryFieldSide;
  dynamic employeeSalaryAmount;
  dynamic considerIn;
  dynamic payheadDisplayName;
  String? payheadName;
  int? payheadMasterId;

  NetPayData(
      {this.salaryFieldSrNo,
      this.salaryFieldSide,
      this.employeeSalaryAmount,
      this.considerIn,
      this.payheadDisplayName,
      this.payheadName,
      this.payheadMasterId});

  NetPayData.fromJson(Map<String, dynamic> json) {
    salaryFieldSrNo = json['salaryFieldSrNo'];
    salaryFieldSide = json['salaryFieldSide'];
    employeeSalaryAmount = json['EmployeeSalaryAmount'];
    considerIn = json['considerIn'];
    payheadDisplayName = json['payheadDisplayName'];
    payheadName = json['payheadName'];
    payheadMasterId = json['payheadMasterId'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['salaryFieldSrNo'] = this.salaryFieldSrNo;
    data['salaryFieldSide'] = this.salaryFieldSide;
    data['EmployeeSalaryAmount'] = this.employeeSalaryAmount;
    data['considerIn'] = this.considerIn;
    data['payheadDisplayName'] = this.payheadDisplayName;
    data['payheadName'] = this.payheadName;
    data['payheadMasterId'] = this.payheadMasterId;
    return data;
  }
}

class SalaryScale {
  String? salaryFieldSrNo;
  String? salaryFieldSide;
  dynamic employeeSalaryAmount;
  String? considerIn;
  dynamic payheadDisplayName;
  String? payheadName;
  int? payheadMasterId;

  SalaryScale(
      {this.salaryFieldSrNo,
      this.salaryFieldSide,
      this.employeeSalaryAmount,
      this.considerIn,
      this.payheadDisplayName,
      this.payheadName,
      this.payheadMasterId});

  SalaryScale.fromJson(Map<String, dynamic> json) {
    salaryFieldSrNo = json['salaryFieldSrNo'];
    salaryFieldSide = json['salaryFieldSide'];
    employeeSalaryAmount = json['EmployeeSalaryAmount'];
    considerIn = json['considerIn'];
    payheadDisplayName = json['payheadDisplayName'];
    payheadName = json['payheadName'];
    payheadMasterId = json['payheadMasterId'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['salaryFieldSrNo'] = this.salaryFieldSrNo;
    data['salaryFieldSide'] = this.salaryFieldSide;
    data['EmployeeSalaryAmount'] = this.employeeSalaryAmount;
    data['considerIn'] = this.considerIn;
    data['payheadDisplayName'] = this.payheadDisplayName;
    data['payheadName'] = this.payheadName;
    data['payheadMasterId'] = this.payheadMasterId;
    return data;
  }
}

class Total {
  List<AchildData>? achildSum;
  List<BchildData>? bchildSum;
  List<CchildData>? cchildSum;
  List<dynamic>? extraAChildSum;
  GrossData? grossSum;
  NetPayData? netPaySum;
  NetPayData? ctcSum;

  Total(
      {this.achildSum,
      this.bchildSum,
      this.cchildSum,
      this.extraAChildSum,
      this.grossSum,
      this.netPaySum,
      this.ctcSum});

  Total.fromJson(Map<String, dynamic> json) {
    if (json['achildSum'] != null) {
      achildSum = <AchildData>[];
      json['achildSum'].forEach((v) {
        achildSum!.add(new AchildData.fromJson(v));
      });
    }
    if (json['bchildSum'] != null) {
      bchildSum = <BchildData>[];
      json['bchildSum'].forEach((v) {
        bchildSum!.add(new BchildData.fromJson(v));
      });
    }
    if (json['cchildSum'] != null) {
      cchildSum = <CchildData>[];
      json['cchildSum'].forEach((v) {
        cchildSum!.add(new CchildData.fromJson(v));
      });
    }
    if (json['extraAChildSum'] != null) {
      extraAChildSum = <dynamic>[];
      json['extraAChildSum'].forEach((v) {
        extraAChildSum!.add(v);
      });
    }
    grossSum = json['grossSum'] != null
        ? new GrossData.fromJson(json['grossSum'])
        : null;
    netPaySum = json['netPaySum'] != null
        ? new NetPayData.fromJson(json['netPaySum'])
        : null;
    ctcSum =
        json['ctcSum'] != null ? new NetPayData.fromJson(json['ctcSum']) : null;
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    if (this.achildSum != null) {
      data['achildSum'] = this.achildSum!.map((v) => v.toJson()).toList();
    }
    if (this.bchildSum != null) {
      data['bchildSum'] = this.bchildSum!.map((v) => v.toJson()).toList();
    }
    if (this.cchildSum != null) {
      data['cchildSum'] = this.cchildSum!.map((v) => v.toJson()).toList();
    }
    if (this.extraAChildSum != null) {
      data['extraAChildSum'] = this.extraAChildSum!.map((v) => v).toList();
    }
    if (this.grossSum != null) {
      data['grossSum'] = this.grossSum!.toJson();
    }
    if (this.netPaySum != null) {
      data['netPaySum'] = this.netPaySum!.toJson();
    }
    if (this.ctcSum != null) {
      data['ctcSum'] = this.ctcSum!.toJson();
    }
    return data;
  }
}
