class EmpDiscrepancyLetterModel {
  int? status;
  List<Data>? data;
  int? totalcount;

  EmpDiscrepancyLetterModel({this.status, this.data, this.totalcount});

  EmpDiscrepancyLetterModel.fromJson(Map<String, dynamic> json) {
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
  int? employeeDiscrepancyLetterID;
  String? discrepancyLetterHTML;
  String? path;
  int? status;
  int? createBy;
  int? updateBy;
  bool? isVisibleToEmp;
  String? createdAt;
  String? updatedAt;
  int? userMasterID;
  int? discrepancyLetterID;
  String? userMasterDisplayName;
  int? discrepancyLetterDiscrepancyLetterID;
  String? discrepancyLetterDiscrepancyLetterName;
  String? discrepancyLetterLetterTemplate;
  String? discrepancyLetterLetterHead;
  int? discrepancyLetterStatus;
  int? discrepancyLetterCompanyMasterID;
  String? htmlContent;

  Data(
      {this.employeeDiscrepancyLetterID,
      this.discrepancyLetterHTML,
      this.path,
      this.status,
      this.createBy,
      this.updateBy,
      this.isVisibleToEmp,
      this.createdAt,
      this.updatedAt,
      this.userMasterID,
      this.discrepancyLetterID,
      this.userMasterDisplayName,
      this.discrepancyLetterDiscrepancyLetterID,
      this.discrepancyLetterDiscrepancyLetterName,
      this.discrepancyLetterLetterTemplate,
      this.discrepancyLetterLetterHead,
      this.discrepancyLetterStatus,
      this.discrepancyLetterCompanyMasterID,
      this.htmlContent});

  Data.fromJson(Map<String, dynamic> json) {
    employeeDiscrepancyLetterID = json['employeeDiscrepancyLetterID'];
    discrepancyLetterHTML = json['discrepancyLetterHTML'];
    path = json['path'];
    status = json['status'];
    createBy = json['createBy'];
    updateBy = json['updateBy'];
    isVisibleToEmp = json['isVisibleToEmp'];
    createdAt = json['createdAt'];
    updatedAt = json['updatedAt'];
    userMasterID = json['userMasterID'];
    discrepancyLetterID = json['discrepancyLetterID'];
    userMasterDisplayName = json['userMaster.displayName'];
    discrepancyLetterDiscrepancyLetterID =
        json['discrepancyLetter.discrepancyLetterID'];
    discrepancyLetterDiscrepancyLetterName =
        json['discrepancyLetter.discrepancyLetterName'];
    discrepancyLetterLetterTemplate = json['discrepancyLetter.letterTemplate'];
    discrepancyLetterLetterHead = json['discrepancyLetter.letterHead'];
    discrepancyLetterStatus = json['discrepancyLetter.status'];
    discrepancyLetterCompanyMasterID =
        json['discrepancyLetter.companyMasterID'];
    htmlContent = json['htmlContent'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['employeeDiscrepancyLetterID'] = this.employeeDiscrepancyLetterID;
    data['discrepancyLetterHTML'] = this.discrepancyLetterHTML;
    data['path'] = this.path;
    data['status'] = this.status;
    data['createBy'] = this.createBy;
    data['updateBy'] = this.updateBy;
    data['isVisibleToEmp'] = this.isVisibleToEmp;
    data['createdAt'] = this.createdAt;
    data['updatedAt'] = this.updatedAt;
    data['userMasterID'] = this.userMasterID;
    data['discrepancyLetterID'] = this.discrepancyLetterID;
    data['userMaster.displayName'] = this.userMasterDisplayName;
    data['discrepancyLetter.discrepancyLetterID'] =
        this.discrepancyLetterDiscrepancyLetterID;
    data['discrepancyLetter.discrepancyLetterName'] =
        this.discrepancyLetterDiscrepancyLetterName;
    data['discrepancyLetter.letterTemplate'] =
        this.discrepancyLetterLetterTemplate;
    data['discrepancyLetter.letterHead'] = this.discrepancyLetterLetterHead;
    data['discrepancyLetter.status'] = this.discrepancyLetterStatus;
    data['discrepancyLetter.companyMasterID'] =
        this.discrepancyLetterCompanyMasterID;
    data['htmlContent'] = this.htmlContent;
    return data;
  }
}
