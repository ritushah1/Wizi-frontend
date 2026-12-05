class GetMonthDropModel {
  int? status;
  String? message;
  List<MonthData>? data;

  GetMonthDropModel({this.status, this.message, this.data});

  GetMonthDropModel.fromJson(Map<String, dynamic> json) {
    status = json['status'];
    message = json['message'];
    if (json['data'] != null) {
      data = <MonthData>[];
      json['data'].forEach((v) {
        data!.add(new MonthData.fromJson(v));
      });
    }
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['status'] = this.status;
    data['message'] = this.message;
    if (this.data != null) {
      data['data'] = this.data!.map((v) => v.toJson()).toList();
    }
    return data;
  }
}

class MonthData {
  String? month;
  int? number;
  bool isSelected = false;

  MonthData({this.month, this.number});

  MonthData.fromJson(Map<String, dynamic> json) {
    month = json['month'];
    number = json['number'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['month'] = this.month;
    data['number'] = this.number;
    return data;
  }
}
