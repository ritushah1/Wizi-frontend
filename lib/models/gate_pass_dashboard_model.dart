class GatePassDashboardModel {
  int? status;
  List<Data>? data;

  GatePassDashboardModel({this.status, this.data});

  GatePassDashboardModel.fromJson(Map<String, dynamic> json) {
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
  int? totalGatePass;
  int? totalCheckin;
  int? totalNotCheckin;
  int? totalCheckout;

  Data({this.totalGatePass, this.totalCheckin, this.totalNotCheckin, this.totalCheckout});

  Data.fromJson(Map<String, dynamic> json) {
    totalGatePass = json['total_gatePass'];
    totalCheckin = json['total_checkin'];
    totalNotCheckin = json['total_notCheckin'];
    totalCheckout = json['total_checkout'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['total_gatePass'] = this.totalGatePass;
    data['total_checkin'] = this.totalCheckin;
    data['total_notCheckin'] = this.totalNotCheckin;
    data['total_checkout'] = this.totalCheckout;
    return data;
  }
}
