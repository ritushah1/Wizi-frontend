class BioMetricSerialModel {
  int? status;
  Data? data;

  BioMetricSerialModel({this.status, this.data});

  BioMetricSerialModel.fromJson(Map<String, dynamic> json) {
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
  List<String>? biometricSerialNo;

  bool? isSelected;

  Data({this.biometricSerialNo, this.isSelected});

  Data.fromJson(Map<String, dynamic> json) {
    biometricSerialNo = json['biometricSerialNo']?.cast<String>();

    isSelected = false;
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();

    data['biometricSerialNo'] = this.biometricSerialNo;

    return data;
  }
}
