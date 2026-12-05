class BiometricByCompanyModel {
  int? status;
  List<Data>? data;

  BiometricByCompanyModel({this.status, this.data});

  BiometricByCompanyModel.fromJson(Map<String, dynamic> json) {
    status = json['status'];
    if (json['data'] != null) {
      data = <Data>[];
      json['data'].forEach((v) {
        data!.add(Data.fromJson(v));
      });
    }
  }
}

class Data {
  bool isSelected = false;
  String? companyName;
  int? companyMasterID;
  String? biometricSerialNo;
  String? displayText;

  Data({this.companyName, this.companyMasterID, this.biometricSerialNo, this.displayText});

  Data.fromJson(Map<String, dynamic> json) {
    companyName = json['companyName'];
    companyMasterID = json['companyMasterID'];
    biometricSerialNo = json['biometricSerialNo'];
    displayText = json['displayText'];
  }
}
