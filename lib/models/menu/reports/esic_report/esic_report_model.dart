class ESICReportModel {
  int? status;
  String? message;
  List<Data>? data;
  Companyregister? companyregister;
  Companydata? companydata;
  int? totalcount;

  ESICReportModel({this.status, this.message, this.data, this.companyregister, this.companydata, this.totalcount});

  ESICReportModel.fromJson(Map<String, dynamic> json) {
    status = json['status'];
    message = json['message'];
    if (json['data'] != null) {
      data = <Data>[];
      json['data'].forEach((v) {
        data!.add(new Data.fromJson(v));
      });
    }
    companyregister = json['companyregister'] != null ? new Companyregister.fromJson(json['companyregister']) : null;
    companydata = json['companydata'] != null ? new Companydata.fromJson(json['companydata']) : null;
    totalcount = json['totalcount'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['status'] = this.status;
    data['message'] = this.message;
    if (this.data != null) {
      data['data'] = this.data!.map((v) => v.toJson()).toList();
    }
    if (this.companyregister != null) {
      data['companyregister'] = this.companyregister!.toJson();
    }
    if (this.companydata != null) {
      data['companydata'] = this.companydata!.toJson();
    }
    data['totalcount'] = this.totalcount;
    return data;
  }
}

class Data {
  String? iPNumber;
  String? iPName;
  dynamic noOfDaysForWhichWagesPaid;
  dynamic totalAmountWages;
  dynamic eSICAmount;
  int? esico;

  Data(
      {this.iPNumber, this.iPName, this.noOfDaysForWhichWagesPaid, this.totalAmountWages, this.eSICAmount, this.esico});

  Data.fromJson(Map<String, dynamic> json) {
    iPNumber = json['IP Number'];
    iPName = json['IP Name'];
    noOfDaysForWhichWagesPaid = json['No Of Days for which wages paid'];
    totalAmountWages = json['Total Amount Wages'];
    eSICAmount = json['ESIC Amount'];
    esico = json['esico'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['IP Number'] = this.iPNumber;
    data['IP Name'] = this.iPName;
    data['No Of Days for which wages paid'] = this.noOfDaysForWhichWagesPaid;
    data['Total Amount Wages'] = this.totalAmountWages;
    data['ESIC Amount'] = this.eSICAmount;
    data['esico'] = this.esico;
    return data;
  }
}

class Companyregister {
  String? esicno;

  Companyregister({this.esicno});

  Companyregister.fromJson(Map<String, dynamic> json) {
    esicno = json['esicno'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['esicno'] = this.esicno;
    return data;
  }
}

class Companydata {
  int? companyMasterID;
  String? companyName;

  Companydata({this.companyMasterID, this.companyName});

  Companydata.fromJson(Map<String, dynamic> json) {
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
