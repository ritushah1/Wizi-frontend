class InvestmentDecData {
  int? status;
  List<Data>? data;
  int? totalcount;

  InvestmentDecData({this.status, this.data, this.totalcount});

  InvestmentDecData.fromJson(Map<String, dynamic> json) {
    status = json['status'];
    data = (json['data'] as List<dynamic>?)
        ?.map((dynamic v) => Data.fromJson(v as Map<String, dynamic>))
        .toList();
    totalcount = json['totalcount'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['status'] = status;
    if (this.data != null) {
      data['data'] = this.data!.map((Data v) => v.toJson()).toList();
    }
    data['totalcount'] = totalcount;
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
  int? status;
  String? tdsSubSectionID;

  Data({
    this.employeeDeclarationID,
    this.assessmentYear,
    this.declarationAmount,
    this.remarks,
    this.attachments,
    this.acceptRejectRemark,
    this.authStatus,
    this.status,
    this.tdsSubSectionID,
  });

  Data.fromJson(Map<String, dynamic> json) {
    employeeDeclarationID = json['employeeDeclarationID'];
    assessmentYear = json['assessmentYear'];
    declarationAmount = json['declarationAmount'];
    remarks = json['remarks'];
    attachments = (json['attachments'] as List<dynamic>?)?.cast<String>();
    acceptRejectRemark = json['acceptRejectRemark'];
    authStatus = json['authStatus'];
    status = json['status'];
    tdsSubSectionID = json['tdsSubSectionID'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['employeeDeclarationID'] = employeeDeclarationID;
    data['assessmentYear'] = assessmentYear;
    data['declarationAmount'] = declarationAmount;
    data['remarks'] = remarks;
    data['attachments'] = attachments;
    data['acceptRejectRemark'] = acceptRejectRemark;
    data['authStatus'] = authStatus;
    data['status'] = status;
    data['tdsSubSectionID'] = tdsSubSectionID;
    return data;
  }
}
