class ExpensePriceRuleModel {
  int? status;
  ExpensePriceRuleData? data;

  ExpensePriceRuleModel({this.status, this.data});

  ExpensePriceRuleModel.fromJson(Map<String, dynamic> json) {
    status = json["status"];
    data = json["data"] == null ? null : ExpensePriceRuleData.fromJson(json["data"]);
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data["status"] = status;
    if (this.data != null) {
      data["data"] = this.data?.toJson();
    }
    return data;
  }
}

class ExpensePriceRuleData {
  int? expensePriceRuleId;
  int? expenseHeadId;
  String? rule;

  ExpensePriceRuleData({
    this.expensePriceRuleId,
    this.expenseHeadId,
    this.rule,
  });

  ExpensePriceRuleData.fromJson(Map<String, dynamic> json) {
    expensePriceRuleId = json["expensePriceRuleID"];
    expenseHeadId = json["expenseHeadId"];
    rule = json["rule"];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data["expensePriceRuleID"] = expensePriceRuleId;
    data["expenseHeadId"] = expenseHeadId;
    data["rule"] = rule;
    return data;
  }
}
