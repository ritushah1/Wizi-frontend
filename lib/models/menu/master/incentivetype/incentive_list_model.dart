class IncentiveListModel {
  int? status;
  List<Data>? data;
  int? totalcount;

  IncentiveListModel({this.status, this.data, this.totalcount});

  IncentiveListModel.fromJson(Map<String, dynamic> json) {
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
  String? incentivetypeID;
  String? companyMasterID;
  String? incentivetypename;
  String? showinsalaryslip;
  String? consider;
  int? status;
  String? createBy;
  String? createByIp;
  String? pfApplicable;
  String? esicApplicable;
  String? incTypeDisplayName;
  String? createdAt;
  String? updatedAt;
  String? companyMasterCompanyName;

  Data(
      {this.incentivetypeID,
        this.companyMasterID,
        this.incentivetypename,
        this.showinsalaryslip,
        this.consider,
        this.status,
        this.createBy,
        this.createByIp,
        this.pfApplicable,
        this.esicApplicable,
        this.incTypeDisplayName,
        this.createdAt,
        this.updatedAt,
        this.companyMasterCompanyName});

  Data.fromJson(Map<String, dynamic> json) {
    incentivetypeID = json['IncentivetypeID'];
    companyMasterID = json['companyMasterID'];
    incentivetypename = json['incentivetypename'];
    showinsalaryslip = json['showinsalaryslip'];
    consider = json['consider'];
    status = json['status'];
    createBy = json['createBy'];
    createByIp = json['createByIp'];
    pfApplicable = json['pfApplicable'];
    esicApplicable = json['esicApplicable'];
    incTypeDisplayName = json['inc_type_displayName'];
    createdAt = json['createdAt'];
    updatedAt = json['updatedAt'];
    companyMasterCompanyName = json['companyMaster.companyName'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['IncentivetypeID'] = this.incentivetypeID;
    data['companyMasterID'] = this.companyMasterID;
    data['incentivetypename'] = this.incentivetypename;
    data['showinsalaryslip'] = this.showinsalaryslip;
    data['consider'] = this.consider;
    data['status'] = this.status;
    data['createBy'] = this.createBy;
    data['createByIp'] = this.createByIp;
    data['pfApplicable'] = this.pfApplicable;
    data['esicApplicable'] = this.esicApplicable;
    data['inc_type_displayName'] = this.incTypeDisplayName;
    data['createdAt'] = this.createdAt;
    data['updatedAt'] = this.updatedAt;
    data['companyMaster.companyName'] = this.companyMasterCompanyName;
    return data;
  }
}
