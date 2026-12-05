class VisitReportModel {
  int? status;
  List<Data>? data;
  int? totalcount;

  VisitReportModel({this.status, this.data, this.totalcount});

  VisitReportModel.fromJson(Map<String, dynamic> json) {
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
  int? visitID;
  String? employeeCode;
  dynamic userId;
  String? punchInTime;
  String? punchOutTime;
  String? employee;
  String? coperson;
  String? customerCompany;
  String? customerContact;
  String? customerAddress;
  dynamic product;
  String? visitPurpose;
  String? visitDate;
  String? visitTime;
  String? checkInDateTime;
  String? checkInLocation;
  String? checkOutDateTime;
  String? checkOutLocation;
  dynamic totalKms;
  List<VisitFormCustomizeValue>? visitFormCustomizeValue;
  List<VisitReportCustomizeValue>? visitReportCustomizeValue;

  Data(
      {this.visitID,
      this.employeeCode,
      this.userId,
      this.punchInTime,
      this.punchOutTime,
      this.employee,
      this.coperson,
      this.customerCompany,
      this.customerContact,
      this.customerAddress,
      this.product,
      this.visitPurpose,
      this.visitDate,
      this.visitTime,
      this.checkInDateTime,
      this.checkInLocation,
      this.checkOutDateTime,
      this.checkOutLocation,
      this.totalKms,
      this.visitFormCustomizeValue,
      this.visitReportCustomizeValue});

  Data.fromJson(Map<String, dynamic> json) {
    visitID = json['VisitID'];
    employeeCode = json['EmployeeCode'];
    userId = json['UserId'];
    punchInTime = json['PunchInTime'];
    punchOutTime = json['PunchOutTime'];
    employee = json['Employee'];
    coperson = json['Coperson'];
    customerCompany = json['CustomerCompany'];
    customerContact = json['CustomerContact'];
    customerAddress = json['CustomerAddress'];
    product = json['Product'];
    visitPurpose = json['VisitPurpose'];
    visitDate = json['VisitDate'];
    visitTime = json['VisitTime'];
    checkInDateTime = json['CheckInDateTime'];
    checkInLocation = json['CheckInLocation'];
    checkOutDateTime = json['CheckOutDateTime'];
    checkOutLocation = json['CheckOutLocation'];
    totalKms = json['TotalKms'];
    if (json['visitFormCustomizeValue'] != null) {
      visitFormCustomizeValue = <VisitFormCustomizeValue>[];
      json['visitFormCustomizeValue'].forEach((v) {
        visitFormCustomizeValue!.add(new VisitFormCustomizeValue.fromJson(v));
      });
    }
    if (json['visitReportCustomizeValue'] != null) {
      visitReportCustomizeValue = <VisitReportCustomizeValue>[];
      json['visitReportCustomizeValue'].forEach((v) {
        visitReportCustomizeValue!
            .add(new VisitReportCustomizeValue.fromJson(v));
      });
    }
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['VisitID'] = this.visitID;
    data['EmployeeCode'] = this.employeeCode;
    data['UserId'] = this.userId;
    data['PunchInTime'] = this.punchInTime;
    data['PunchOutTime'] = this.punchOutTime;
    data['Employee'] = this.employee;
    data['Coperson'] = this.coperson;
    data['CustomerCompany'] = this.customerCompany;
    data['CustomerContact'] = this.customerContact;
    data['CustomerAddress'] = this.customerAddress;
    data['Product'] = this.product;
    data['VisitPurpose'] = this.visitPurpose;
    data['VisitDate'] = this.visitDate;
    data['VisitTime'] = this.visitTime;
    data['CheckInDateTime'] = this.checkInDateTime;
    data['CheckInLocation'] = this.checkInLocation;
    data['CheckOutDateTime'] = this.checkOutDateTime;
    data['CheckOutLocation'] = this.checkOutLocation;
    data['TotalKms'] = this.totalKms;
    if (this.visitFormCustomizeValue != null) {
      data['visitFormCustomizeValue'] =
          this.visitFormCustomizeValue!.map((v) => v.toJson()).toList();
    }
    if (this.visitReportCustomizeValue != null) {
      data['visitReportCustomizeValue'] =
          this.visitReportCustomizeValue!.map((v) => v.toJson()).toList();
    }
    return data;
  }
}

class VisitFormCustomizeValue {
  int? visitFormCustomizeValueID;
  int? visitFormCustomizeID;
  dynamic visitID;
  dynamic value;
  VisitFormCustomize? visitFormCustomize;

  VisitFormCustomizeValue(
      {this.visitFormCustomizeValueID,
      this.visitFormCustomizeID,
      this.visitID,
      this.value,
      this.visitFormCustomize});

  VisitFormCustomizeValue.fromJson(Map<String, dynamic> json) {
    visitFormCustomizeValueID = json['visitFormCustomizeValueID'];
    visitFormCustomizeID = json['visitFormCustomizeID'];
    visitID = json['visitID'];
    value = json['value'];
    visitFormCustomize = json['visitFormCustomize'] != null
        ? new VisitFormCustomize.fromJson(json['visitFormCustomize'])
        : null;
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['visitFormCustomizeValueID'] = this.visitFormCustomizeValueID;
    data['visitFormCustomizeID'] = this.visitFormCustomizeID;
    data['visitID'] = this.visitID;
    data['value'] = this.value;
    if (this.visitFormCustomize != null) {
      data['visitFormCustomize'] = this.visitFormCustomize!.toJson();
    }
    return data;
  }
}

class VisitFormCustomize {
  int? visitFormCustomizeID;
  String? fieldLabel;
  String? inputType;
  bool? isRequired;
  dynamic status;
  int? companyMasterID;

  VisitFormCustomize(
      {this.visitFormCustomizeID,
      this.fieldLabel,
      this.inputType,
      this.isRequired,
      this.status,
      this.companyMasterID});

  VisitFormCustomize.fromJson(Map<String, dynamic> json) {
    visitFormCustomizeID = json['visitFormCustomizeID'];
    fieldLabel = json['fieldLabel'];
    inputType = json['inputType'];
    isRequired = json['isRequired'];
    status = json['status'];
    companyMasterID = json['companyMasterID'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['visitFormCustomizeID'] = this.visitFormCustomizeID;
    data['fieldLabel'] = this.fieldLabel;
    data['inputType'] = this.inputType;
    data['isRequired'] = this.isRequired;
    data['status'] = this.status;
    data['companyMasterID'] = this.companyMasterID;
    return data;
  }
}

class VisitReportCustomizeValue {
  int? visitReportCustomizeValueID;
  int? visitReportCustomizeID;
  int? visitID;
  dynamic value;
  VisitReportCustomize? visitReportCustomize;

  VisitReportCustomizeValue(
      {this.visitReportCustomizeValueID,
      this.visitReportCustomizeID,
      this.visitID,
      this.value,
      this.visitReportCustomize});

  VisitReportCustomizeValue.fromJson(Map<String, dynamic> json) {
    visitReportCustomizeValueID = json['visitReportCustomizeValueID'];
    visitReportCustomizeID = json['visitReportCustomizeID'];
    visitID = json['visitID'];
    value = json['value'];
    visitReportCustomize = json['visitReportCustomize'] != null
        ? new VisitReportCustomize.fromJson(json['visitReportCustomize'])
        : null;
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['visitReportCustomizeValueID'] = this.visitReportCustomizeValueID;
    data['visitReportCustomizeID'] = this.visitReportCustomizeID;
    data['visitID'] = this.visitID;
    data['value'] = this.value;
    if (this.visitReportCustomize != null) {
      data['visitReportCustomize'] = this.visitReportCustomize!.toJson();
    }
    return data;
  }
}

class VisitReportCustomize {
  int? visitReportCustomizeID;
  String? fieldLabel;
  String? inputType;
  bool? isRequired;
  int? companyMasterID;
  int? visitReportMasterID;

  VisitReportCustomize(
      {this.visitReportCustomizeID,
      this.fieldLabel,
      this.inputType,
      this.isRequired,
      this.companyMasterID,
      this.visitReportMasterID});

  VisitReportCustomize.fromJson(Map<String, dynamic> json) {
    visitReportCustomizeID = json['visitReportCustomizeID'];
    fieldLabel = json['fieldLabel'];
    inputType = json['inputType'];
    isRequired = json['isRequired'];
    companyMasterID = json['companyMasterID'];
    visitReportMasterID = json['visitReportMasterID'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['visitReportCustomizeID'] = this.visitReportCustomizeID;
    data['fieldLabel'] = this.fieldLabel;
    data['inputType'] = this.inputType;
    data['isRequired'] = this.isRequired;
    data['companyMasterID'] = this.companyMasterID;
    data['visitReportMasterID'] = this.visitReportMasterID;
    return data;
  }
}
