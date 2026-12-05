class PriceRuleModel {
  int? status;
  List<Data>? data;

  PriceRuleModel({this.status, this.data});

  PriceRuleModel.fromJson(Map<String, dynamic> json) {
    status = json['status'];
    if (json['data'] != null) {
      data = <Data>[];
      json['data'].forEach((v) {
        data!.add(new Data.fromJson(v));
      });
    }
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['status'] = this.status;
    if (this.data != null) {
      data['data'] = this.data!.map((v) => v.toJson()).toList();
    }
    return data;
  }
}

class Data {
  int? expensePriceRuleID;
  int? expenseHeadId;
  String? rule;
  String? applicableDate;
  String? endDate;
  int? status;
  Expensehead? expensehead;

  Data(
      {this.expensePriceRuleID,
      this.expenseHeadId,
      this.rule,
      this.applicableDate,
      this.endDate,
      this.status,
      this.expensehead});

  Data.fromJson(Map<String, dynamic> json) {
    expensePriceRuleID = json['expensePriceRuleID'];
    expenseHeadId = json['expenseHeadId'];
    rule = json['rule'];
    applicableDate = json['applicableDate'];
    endDate = json['endDate'];
    status = json['status'];
    expensehead =
        json['expensehead'] != null ? new Expensehead.fromJson(json['expensehead']) : null;
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['expensePriceRuleID'] = this.expensePriceRuleID;
    data['expenseHeadId'] = this.expenseHeadId;
    data['rule'] = this.rule;
    data['applicableDate'] = this.applicableDate;
    data['endDate'] = this.endDate;
    data['status'] = this.status;
    if (this.expensehead != null) {
      data['expensehead'] = this.expensehead!.toJson();
    }
    return data;
  }
}

class Expensehead {
  int? expenseHeadId;
  String? expenseHead;
  int? expenseCategoryId;
  int? companyMasterID;
  dynamic accountHeadID;
  String? status;

  Expensehead({
    this.expenseHeadId,
    this.expenseHead,
    this.expenseCategoryId,
    this.companyMasterID,
    this.accountHeadID,
    this.status,
  });

  Expensehead.fromJson(Map<String, dynamic> json) {
    expenseHeadId = json['expenseHeadId'];
    expenseHead = json['expenseHead'];
    expenseCategoryId = json['expenseCategoryId'];
    companyMasterID = json['companyMasterID'];
    accountHeadID = json['accountHeadID'];
    status = json['status'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['expenseHeadId'] = this.expenseHeadId;
    data['expenseHead'] = this.expenseHead;
    data['expenseCategoryId'] = this.expenseCategoryId;
    data['companyMasterID'] = this.companyMasterID;
    data['accountHeadID'] = this.accountHeadID;
    data['status'] = this.status;
    return data;
  }
}
