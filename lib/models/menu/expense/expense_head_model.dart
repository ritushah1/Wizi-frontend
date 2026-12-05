class ExpenseHeadModel {
  int? status;
  String? message;
  List<ExpenseHeadData>? data;

  ExpenseHeadModel({this.status, this.message, this.data});

  ExpenseHeadModel.fromJson(Map<String, dynamic> json) {
    status = json["status"];
    message = json["message"];
    data = json["data"] == null
        ? null
        : (json["data"] as List).map((e) => ExpenseHeadData.fromJson(e)).toList();
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = Map<String, dynamic>();
    data["status"] = status;
    data["message"] = message;
    if (this.data != null) data["data"] = this.data?.map((e) => e.toJson()).toList();
    return data;
  }
}

class ExpenseHeadData {
  int? expenseHeadId;
  String? expenseHead;

  ExpenseHeadData({
    this.expenseHeadId,
    this.expenseHead,
  });

  ExpenseHeadData.fromJson(Map<String, dynamic> json) {
    expenseHeadId = json["expenseHeadId"];
    expenseHead = json["expenseHead"];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data["expenseHeadId"] = expenseHeadId;
    data["expenseHead"] = expenseHead;
    return data;
  }
}
