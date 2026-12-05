class monthlyDeclarationDetailsModel {
  int? status;
  List<Data>? data;
  dynamic payableAmount;
  dynamic remainingAmount;
  dynamic paidAmount;

  monthlyDeclarationDetailsModel(
      {this.status, this.data, this.payableAmount, this.remainingAmount, this.paidAmount});

  monthlyDeclarationDetailsModel.fromJson(Map<String, dynamic> json) {
    status = json['status'];
    if (json['data'] != null) {
      data = <Data>[];
      json['data'].forEach((v) {
        data!.add(new Data.fromJson(v));
      });
    }
    payableAmount = json['payableAmount'];
    remainingAmount = json['remainingAmount'];
    paidAmount = json['paidAmount'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['status'] = this.status;
    if (this.data != null) {
      data['data'] = this.data!.map((v) => v.toJson()).toList();
    }
    data['payableAmount'] = this.payableAmount;
    data['remainingAmount'] = this.remainingAmount;
    data['paidAmount'] = this.paidAmount;
    return data;
  }
}

class Data {
  dynamic yearMonth;
  String? month;
  dynamic amount;

  Data({this.yearMonth, this.month, this.amount});

  Data.fromJson(Map<String, dynamic> json) {
    yearMonth = json['yearMonth'];
    month = json['month'];
    amount = json['amount'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['yearMonth'] = this.yearMonth;
    data['month'] = this.month;
    data['amount'] = this.amount;
    return data;
  }
}
