class GetPayHeadModel {
  int? status;
  List<PayHeadData>? data;
  int? totalcount;

  GetPayHeadModel({this.status, this.data, this.totalcount});

  GetPayHeadModel.fromJson(Map<String, dynamic> json) {
    status = json['status'];
    if (json['data'] != null) {
      data = <PayHeadData>[];
      json['data'].forEach((v) {
        data!.add(new PayHeadData.fromJson(v));
      });
    }
    totalcount = json['totalcount'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['status'] = this.status;
    if (this.data != null) {
      data['data'] = this.data!.map((v) => v.toJson()).toList();
    }
    data['totalcount'] = this.totalcount;
    return data;
  }
}

class PayHeadData {
  int? payheadMasterId;
  String? payheadName;
  String? payheadDesc;
  int? status;

  PayHeadData({
    this.payheadMasterId,
    this.payheadName,
    this.payheadDesc,
    this.status,
  });

  PayHeadData.fromJson(Map<String, dynamic> json) {
    payheadMasterId = json['payheadMasterId'];
    payheadName = json['payheadName'];
    payheadDesc = json['payheadDesc'];
    status = json['status'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['payheadMasterId'] = this.payheadMasterId;
    data['payheadName'] = this.payheadName;
    data['payheadDesc'] = this.payheadDesc;
    data['status'] = this.status;
    return data;
  }
}
