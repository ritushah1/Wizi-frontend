class BiometricUserModel {
  int? status;
  List<Data>? data;
  int? totalcount;

  BiometricUserModel({this.status, this.data, this.totalcount});

  BiometricUserModel.fromJson(Map<String, dynamic> json) {
    status = json['status'];
    if (json['data'] != null) {
      data = <Data>[];
      json['data'].forEach((v) {
        data!.add(Data.fromJson(v));
      });
    }
    totalcount = json['totalcount'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['status'] = status;
    data['totalcount'] = totalcount;
    return data;
  }
}

class Data {
  String? biometricUserID;
  String? biometricUserSerialNo;
  String? enrollid;
  String? firstName;
  String? lastName;
  String? isAdmin;
  String? face;
  String? status;

  Data(
      {this.biometricUserID,
      this.biometricUserSerialNo,
      this.enrollid,
      this.firstName,
      this.lastName,
      this.isAdmin,
      this.face,
      this.status});

  Data.fromJson(Map<String, dynamic> json) {
    biometricUserID = json['biometricUserID']?.toString();
    biometricUserSerialNo = json['biometricUserSerialNo']?.toString();
    enrollid = json['enrollid']?.toString();
    firstName = json['firstName']?.toString();
    lastName = json['lastName']?.toString();
    isAdmin = json['isAdmin']?.toString();
    face = json['face']?.toString();
    status = json['status']?.toString();
  }
}
