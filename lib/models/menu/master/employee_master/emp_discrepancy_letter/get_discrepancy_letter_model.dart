class GetDiscrepancyLetterModel {
  int? status;
  List<Data>? data;
  int? totalcount;

  GetDiscrepancyLetterModel({this.status, this.data, this.totalcount});

  GetDiscrepancyLetterModel.fromJson(Map<String, dynamic> json) {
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
  int? discrepancyLetterID;
  String? discrepancyLetterName;
  String? letterTemplate;
  String? letterHead;
  int? status;
  int? createBy;
  int? updateBy;
  String? createdAt;
  String? updatedAt;
  int? companyMasterID;
  String? companyMasterCompanyName;

  Data(
      {this.discrepancyLetterID,
      this.discrepancyLetterName,
      this.letterTemplate,
      this.letterHead,
      this.status,
      this.createBy,
      this.updateBy,
      this.createdAt,
      this.updatedAt,
      this.companyMasterID,
      this.companyMasterCompanyName});

  Data.fromJson(Map<String, dynamic> json) {
    discrepancyLetterID = json['discrepancyLetterID'];
    discrepancyLetterName = json['discrepancyLetterName'];
    letterTemplate = json['letterTemplate'];
    letterHead = json['letterHead'];
    status = json['status'];
    createBy = json['createBy'];
    updateBy = json['updateBy'];
    createdAt = json['createdAt'];
    updatedAt = json['updatedAt'];
    companyMasterID = json['companyMasterID'];
    companyMasterCompanyName = json['companyMaster.companyName'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['discrepancyLetterID'] = this.discrepancyLetterID;
    data['discrepancyLetterName'] = this.discrepancyLetterName;
    data['letterTemplate'] = this.letterTemplate;
    data['letterHead'] = this.letterHead;
    data['status'] = this.status;
    data['createBy'] = this.createBy;
    data['updateBy'] = this.updateBy;
    data['createdAt'] = this.createdAt;
    data['updatedAt'] = this.updatedAt;
    data['companyMasterID'] = this.companyMasterID;
    data['companyMaster.companyName'] = this.companyMasterCompanyName;
    return data;
  }
}
