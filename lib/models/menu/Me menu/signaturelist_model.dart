class signaturelist_Modal {
  int? status;
  List<Data>? data;

  signaturelist_Modal({this.status, this.data});

  signaturelist_Modal.fromJson(Map<String, dynamic> json) {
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
  int? employeeDigitalSignatureID;
  String? signature;
  int? status;
  int? userMasterID;

  Data({
    this.employeeDigitalSignatureID,
    this.signature,
    this.status,
    this.userMasterID,
  });

  Data.fromJson(Map<String, dynamic> json) {
    employeeDigitalSignatureID = json['employeeDigitalSignatureID'];
    signature = json['signature'];
    status = json['status'];
    userMasterID = json['userMasterID'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['employeeDigitalSignatureID'] = this.employeeDigitalSignatureID;
    data['signature'] = this.signature;
    data['status'] = this.status;
    data['userMasterID'] = this.userMasterID;

    return data;
  }
}
