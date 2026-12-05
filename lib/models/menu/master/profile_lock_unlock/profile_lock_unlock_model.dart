class ProfilePhotoLockUnlockModel {
  int? status;
  List<Data>? data;
  int? totalcount;

  ProfilePhotoLockUnlockModel({this.status, this.data, this.totalcount});

  ProfilePhotoLockUnlockModel.fromJson(Map<String, dynamic> json) {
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
  String? displayName;
  int? userMasterID;
  String? userNumber;
  String? photo;
  int? isPhotoLock;
  int? status;
  CompanyMaster? companyMaster;

  Data({
    this.displayName,
    this.userMasterID,
    this.userNumber,
    this.photo,
    this.isPhotoLock,
    this.status,
    this.companyMaster,
  });

  Data.fromJson(Map<String, dynamic> json) {
    displayName = json['displayName'];
    userMasterID = json['userMasterID'];
    userNumber = json['userNumber'];
    photo = json['photo'];
    isPhotoLock = json['isPhotoLock'];
    status = json['status'];
    companyMaster = json['companyMaster'] != null
        ? new CompanyMaster.fromJson(json['companyMaster'])
        : null;
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['displayName'] = this.displayName;
    data['userMasterID'] = this.userMasterID;
    data['userNumber'] = this.userNumber;
    data['photo'] = this.photo;
    data['isPhotoLock'] = this.isPhotoLock;
    data['status'] = this.status;
    if (this.companyMaster != null) {
      data['companyMaster'] = this.companyMaster!.toJson();
    }

    return data;
  }
}

class CompanyMaster {
  int? companyMasterID;
  String? companyName;

  CompanyMaster({
    this.companyMasterID,
    this.companyName,
  });

  CompanyMaster.fromJson(Map<String, dynamic> json) {
    companyMasterID = json['companyMasterID'];
    companyName = json['companyName'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['companyMasterID'] = this.companyMasterID;
    data['companyName'] = this.companyName;
    return data;
  }
}
