class InvestmentDeclarationRequestModel {
  String? message;
  int? status;
  List<Data>? data;
  int? totalcount;

  InvestmentDeclarationRequestModel({this.message, this.status, this.data, this.totalcount});

  InvestmentDeclarationRequestModel.fromJson(Map<String, dynamic> json) {
    message = json['message'];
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
    data['message'] = this.message;
    data['status'] = this.status;
    if (this.data != null) {
      data['data'] = this.data!.map((v) => v.toJson()).toList();
    }
    data['totalcount'] = this.totalcount;
    return data;
  }
}

class Data {
  String? employeeDeclarationID;
  String? assessmentYear;
  String? declarationAmount;
  String? remarks;
  List<String>? attachments;
  String? acceptRejectRemark;
  int? authStatus;
  String? tdsSubSectionID;
  String? userMasterUserNumber;
  String? userMasterDisplayName;
  String? tdsSubSectionTdsSectionID;
  String? tdsSubSectionTdsSubSectionName;
  String? tdsSubSectionTdsSubSectionDescription;
  String? tdsSubSectionTdsSectionTdsSectionID;
  String? tdsSubSectionTdsSectionTdsSectionName;
  String? tdsSubSectionTdsSectionTdsSectionDescription;
  int? tdsSubSectionTdsSubSectionCategoryTdsSubSectionCategoryID;
  String? tdsSubSectionTdsSubSectionCategoryCategoryName;
  String? employeeBranch;
  String? employeeDepartment;
  String? employeeDesignation;

  Data(
      {this.employeeDeclarationID,
      this.assessmentYear,
      this.declarationAmount,
      this.remarks,
      this.attachments,
      this.acceptRejectRemark,
      this.authStatus,
      this.tdsSubSectionID,
      this.userMasterUserNumber,
      this.userMasterDisplayName,
      this.tdsSubSectionTdsSectionID,
      this.tdsSubSectionTdsSubSectionName,
      this.tdsSubSectionTdsSubSectionDescription,
      this.tdsSubSectionTdsSectionTdsSectionID,
      this.tdsSubSectionTdsSectionTdsSectionName,
      this.tdsSubSectionTdsSectionTdsSectionDescription,
      this.tdsSubSectionTdsSubSectionCategoryTdsSubSectionCategoryID,
      this.tdsSubSectionTdsSubSectionCategoryCategoryName,
      this.employeeBranch,
      this.employeeDepartment,
      this.employeeDesignation});

  Data.fromJson(Map<String, dynamic> json) {
    employeeDeclarationID = json['employeeDeclarationID'];
    assessmentYear = json['assessmentYear'];
    declarationAmount = json['declarationAmount'];
    remarks = json['remarks'];
    attachments = json['attachments']?.cast<String>();
    acceptRejectRemark = json['acceptRejectRemark'];
    authStatus = json['authStatus'];
    tdsSubSectionID = json['tdsSubSectionID'];
    userMasterUserNumber = json['userMaster.userNumber'];
    userMasterDisplayName = json['userMaster.displayName'];
    tdsSubSectionTdsSectionID = json['tdsSubSection.tdsSectionID'];
    tdsSubSectionTdsSubSectionName = json['tdsSubSection.tdsSubSectionName'];
    tdsSubSectionTdsSubSectionDescription = json['tdsSubSection.tdsSubSectionDescription'];
    tdsSubSectionTdsSectionTdsSectionID = json['tdsSubSection.tdsSection.tdsSectionID'];
    tdsSubSectionTdsSectionTdsSectionName = json['tdsSubSection.tdsSection.tdsSectionName'];
    tdsSubSectionTdsSectionTdsSectionDescription =
        json['tdsSubSection.tdsSection.tdsSectionDescription'];
    tdsSubSectionTdsSubSectionCategoryTdsSubSectionCategoryID =
        json['tdsSubSection.tdsSubSectionCategory.tdsSubSectionCategoryID'];
    tdsSubSectionTdsSubSectionCategoryCategoryName =
        json['tdsSubSection.tdsSubSectionCategory.categoryName'];
    employeeBranch = json['employeeBranch'];
    employeeDepartment = json['employeeDepartment'];
    employeeDesignation = json['employeeDesignation'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['employeeDeclarationID'] = this.employeeDeclarationID;
    data['assessmentYear'] = this.assessmentYear;
    data['declarationAmount'] = this.declarationAmount;
    data['remarks'] = this.remarks;
    data['attachments'] = this.attachments;
    data['acceptRejectRemark'] = this.acceptRejectRemark;
    data['authStatus'] = this.authStatus;
    data['tdsSubSectionID'] = this.tdsSubSectionID;
    data['userMaster.userNumber'] = this.userMasterUserNumber;
    data['userMaster.displayName'] = this.userMasterDisplayName;
    data['tdsSubSection.tdsSectionID'] = this.tdsSubSectionTdsSectionID;
    data['tdsSubSection.tdsSubSectionName'] = this.tdsSubSectionTdsSubSectionName;
    data['tdsSubSection.tdsSubSectionDescription'] = this.tdsSubSectionTdsSubSectionDescription;
    data['tdsSubSection.tdsSection.tdsSectionID'] = this.tdsSubSectionTdsSectionTdsSectionID;
    data['tdsSubSection.tdsSection.tdsSectionName'] = this.tdsSubSectionTdsSectionTdsSectionName;
    data['tdsSubSection.tdsSection.tdsSectionDescription'] =
        this.tdsSubSectionTdsSectionTdsSectionDescription;
    data['tdsSubSection.tdsSubSectionCategory.tdsSubSectionCategoryID'] =
        this.tdsSubSectionTdsSubSectionCategoryTdsSubSectionCategoryID;
    data['tdsSubSection.tdsSubSectionCategory.categoryName'] =
        this.tdsSubSectionTdsSubSectionCategoryCategoryName;
    data['employeeBranch'] = this.employeeBranch;
    data['employeeDepartment'] = this.employeeDepartment;
    data['employeeDesignation'] = this.employeeDesignation;
    return data;
  }
}
