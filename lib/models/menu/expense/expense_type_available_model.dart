class ExpenseTypeAvailableModel {
  int? status;
  List<ExpenseTypeAvailableData>? data;
  String? message;

  ExpenseTypeAvailableModel({this.status, this.data, this.message});

  ExpenseTypeAvailableModel.fromJson(Map<String, dynamic> json) {
    status = json['status'];
    message = json['message'];
    if (json['data'] != null) {
      data = <ExpenseTypeAvailableData>[];
      json['data'].forEach((v) {
        data!.add(ExpenseTypeAvailableData.fromJson(v));
      });
    }
  }
}

class ExpenseTypeAvailableData {
  String? value;
  String? label;

  ExpenseTypeAvailableData({this.value, this.label});

  ExpenseTypeAvailableData.fromJson(Map<String, dynamic> json) {
    value = json['value'];
    label = json['label'];
  }
}
