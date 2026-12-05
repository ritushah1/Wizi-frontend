class Loan_Emi_Model {
  int? status;
  List<Data>? data;

  Loan_Emi_Model({this.status, this.data});

  Loan_Emi_Model.fromJson(Map<String, dynamic> json) {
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
  String? loanID;
  dynamic amount;
  String? givenDate;
  String? paymentmode;
  String? refrenceNo;
  dynamic refrenceDate;
  String? remarks;

  Data(
      {this.loanID,
      this.amount,
      this.givenDate,
      this.paymentmode,
      this.refrenceNo,
      this.refrenceDate,
      this.remarks});

  Data.fromJson(Map<String, dynamic> json) {
    loanID = json['LoanID'];
    amount = json['Amount'];
    givenDate = json['givenDate'];
    paymentmode = json['paymentmode'];
    refrenceNo = json['refrenceNo'];
    refrenceDate = json['refrenceDate'];
    remarks = json['remarks'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['LoanID'] = this.loanID;
    data['Amount'] = this.amount;
    data['givenDate'] = this.givenDate;
    data['paymentmode'] = this.paymentmode;
    data['refrenceNo'] = this.refrenceNo;
    data['refrenceDate'] = this.refrenceDate;
    data['remarks'] = this.remarks;
    return data;
  }
}
