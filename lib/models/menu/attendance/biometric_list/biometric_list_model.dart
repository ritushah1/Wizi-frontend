class BiometricListModel {
  int? status;
  List<Data>? data;
  int? totalcount;

  BiometricListModel({this.status, this.data, this.totalcount});

  BiometricListModel.fromJson(Map<String, dynamic> json) {
    status = json['status'];
    if (json['data'] != null) {
      data = <Data>[];
      json['data'].forEach((v) {
        data!.add(new Data.fromJson(v));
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

class Data {
  int? srNo;
  String? companyName;
  String? serialno;
  String? algorithm;
  String? integrationType;
  String? direction;
  String? serverIp;

  Data(
      {this.srNo,
        this.companyName,
        this.serialno,
        this.algorithm,
        this.integrationType,
      this.direction,
      this.serverIp});

  Data.fromJson(Map<String, dynamic> json) {
    srNo = json['srNo'];
    companyName = json['companyName'];
    serialno = json['serialno'];
    algorithm = json['algorithm'];
    integrationType = json['integrationType'];
    direction = json['direction'];
    serverIp = json['serverIp'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['srNo'] = this.srNo;
    data['companyName'] = this.companyName;
    data['serialno'] = this.serialno;
    data['algorithm'] = this.algorithm;
    data['integrationType'] = this.integrationType;
    data['direction'] = this.direction;
    data['serverIp'] = this.serverIp;
    return data;
  }
}
