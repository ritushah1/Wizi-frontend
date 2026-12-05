class PayRollBarBarGraphModel {
  int? status;
  Data? data;

  PayRollBarBarGraphModel({this.status, this.data});

  PayRollBarBarGraphModel.fromJson(Map<String, dynamic> json) {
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
  dynamic ctc;
  dynamic gross;
  dynamic employeeSideDeduction;
  dynamic netpay;

  Data({this.ctc, this.gross, this.employeeSideDeduction, this.netpay});

  Data.fromJson(Map<String, dynamic> json) {
    ctc = json['ctc'];
    gross = json['gross'];
    employeeSideDeduction = json['employeeSideDeduction'];
    netpay = json['netpay'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['ctc'] = this.ctc;
    data['gross'] = this.gross;
    data['employeeSideDeduction'] = this.employeeSideDeduction;
    data['netpay'] = this.netpay;
    return data;
  }
}
