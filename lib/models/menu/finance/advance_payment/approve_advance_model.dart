class ApproveAdvanceModel {
  int? status;
  Data? data;

  ApproveAdvanceModel({this.status, this.data});

  ApproveAdvanceModel.fromJson(Map<String, dynamic> json) {
    status = json['status'];
    data = json['data'] != null ? new Data.fromJson(json['data']) : null;
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['status'] = this.status;
    if (this.data != null) {
      data['data'] = this.data!.toJson();
    }
    return data;
  }
}

class Data {
  String? advancePaymentID;
  String? userMasterID;
  String? companyMasterID;
  String? description;
  dynamic amount;
  String? advanceDate;
  dynamic paymentYearMonth;
  String? paymentmode;
  String? referenceNO;
  String? referenceDate;
  dynamic tablereferenceID;
  int? advanceStatus;
  dynamic rejectionRemark;

  Data({
    this.advancePaymentID,
    this.userMasterID,
    this.companyMasterID,
    this.description,
    this.amount,
    this.advanceDate,
    this.paymentYearMonth,
    this.paymentmode,
    this.referenceNO,
    this.referenceDate,
    this.tablereferenceID,
    this.advanceStatus,
    this.rejectionRemark,
  });

  Data.fromJson(Map<String, dynamic> json) {
    advancePaymentID = json['advancePaymentID'];
    userMasterID = json['userMasterID'];
    companyMasterID = json['companyMasterID'];
    description = json['description'];
    amount = json['amount'];
    advanceDate = json['advanceDate'];
    paymentYearMonth = json['paymentYearMonth'];
    paymentmode = json['paymentmode'];
    referenceNO = json['referenceNO'];
    referenceDate = json['referenceDate'];
    tablereferenceID = json['tablereferenceID'];
    advanceStatus = json['AdvanceStatus'];
    rejectionRemark = json['RejectionRemark'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['advancePaymentID'] = this.advancePaymentID;
    data['userMasterID'] = this.userMasterID;
    data['companyMasterID'] = this.companyMasterID;
    data['description'] = this.description;
    data['amount'] = this.amount;
    data['advanceDate'] = this.advanceDate;
    data['paymentYearMonth'] = this.paymentYearMonth;
    data['paymentmode'] = this.paymentmode;
    data['referenceNO'] = this.referenceNO;
    data['referenceDate'] = this.referenceDate;
    data['tablereferenceID'] = this.tablereferenceID;
    data['AdvanceStatus'] = this.advanceStatus;
    data['RejectionRemark'] = this.rejectionRemark;
    return data;
  }
}
