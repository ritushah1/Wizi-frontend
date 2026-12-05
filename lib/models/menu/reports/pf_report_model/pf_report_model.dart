class PfReportModel {
  int? status;
  List<Data>? data;
  int? totalcount;
  Companydata? companydata;
  Companyregister? companyregister;

  PfReportModel({
    this.status,
    this.data,
    this.totalcount,
    this.companydata,
    this.companyregister,
  });

  PfReportModel.fromJson(Map<String, dynamic> json) {
    status = json['status'];
    if (json['data'] != null) {
      data = <Data>[];
      json['data'].forEach((v) {
        data!.add(new Data.fromJson(v));
      });
    }
    totalcount = json['totalcount'];
    companydata =
        json['companydata'] != null ? new Companydata.fromJson(json['companydata']) : null;
    companyregister = json['companyregister'] != null
        ? new Companyregister.fromJson(json['companyregister'])
        : null;
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['status'] = this.status;
    if (this.data != null) {
      data['data'] = this.data!.map((v) => v.toJson()).toList();
    }
    data['totalcount'] = this.totalcount;
    if (this.companydata != null) {
      data['companydata'] = this.companydata!.toJson();
    }
    if (this.companyregister != null) {
      data['companyregister'] = this.companyregister!.toJson();
    }
    return data;
  }
}

class Data {
  dynamic uanNumber;
  String? memberName;
  dynamic grosswages;
  dynamic ePFWAGES;
  dynamic ePSWAGES;
  dynamic eDLIWAGES;
  dynamic ePFcontriRemitted;
  dynamic ePScontriRemitted;
  dynamic ePFEPSDIFF;
  dynamic adminCharges;
  dynamic nCPDAYS;
  dynamic refundofadvance;

  Data(
      {this.uanNumber,
      this.memberName,
      this.grosswages,
      this.ePFWAGES,
      this.ePSWAGES,
      this.eDLIWAGES,
      this.ePFcontriRemitted,
      this.ePScontriRemitted,
      this.ePFEPSDIFF,
      this.adminCharges,
      this.nCPDAYS,
      this.refundofadvance});

  Data.fromJson(Map<String, dynamic> json) {
    uanNumber = json['uanNumber'];
    memberName = json['memberName'];
    grosswages = json['grosswages'];
    ePFWAGES = json['EPFWAGES'];
    ePSWAGES = json['EPSWAGES'];
    eDLIWAGES = json['EDLIWAGES'];
    ePFcontriRemitted = json['EPFcontriRemitted'];
    ePScontriRemitted = json['EPScontriRemitted'];
    ePFEPSDIFF = json['EPFEPSDIFF'];
    adminCharges = json['admin_charges'];
    nCPDAYS = json['NCPDAYS'];
    refundofadvance = json['refundofadvance'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['uanNumber'] = this.uanNumber;
    data['memberName'] = this.memberName;
    data['grosswages'] = this.grosswages;
    data['EPFWAGES'] = this.ePFWAGES;
    data['EPSWAGES'] = this.ePSWAGES;
    data['EDLIWAGES'] = this.eDLIWAGES;
    data['EPFcontriRemitted'] = this.ePFcontriRemitted;
    data['EPScontriRemitted'] = this.ePScontriRemitted;
    data['EPFEPSDIFF'] = this.ePFEPSDIFF;
    data['admin_charges'] = this.adminCharges;
    data['NCPDAYS'] = this.nCPDAYS;
    data['refundofadvance'] = this.refundofadvance;
    return data;
  }
}

class Companydata {
  int? companyMasterID;
  String? companyName;

  Companydata({
    this.companyMasterID,
    this.companyName,
  });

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

class Companyregister {
  String? pfno;

  Companyregister({this.pfno});

  Companyregister.fromJson(Map<String, dynamic> json) {
    pfno = json['pfno'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['pfno'] = this.pfno;
    return data;
  }
}
