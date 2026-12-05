class AddAddressModel {
  int? status;
  String? message;
  Data? data;

  AddAddressModel({this.status, this.message, this.data});

  AddAddressModel.fromJson(Map<String, dynamic> json) {
    status = json['status'];
    message = json['message'];
    data = json['data'] != null ? new Data.fromJson(json['data']) : null;
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['status'] = this.status;
    data['message'] = this.message;
    if (this.data != null) {
      data['data'] = this.data!.toJson();
    }
    return data;
  }
}

class Data {
  int? status;
  int? userAddressID;
  int? userMasterID;
  String? addressType;
  String? houseNumber;
  String? houseName;
  String? landmark;
  String? area;
  int? cityMasterID;
  int? zipcode;
  String? createBy;
  int? verifyStatus;
  String? updatedAt;
  String? createdAt;

  Data({
    this.status,
    this.userAddressID,
    this.userMasterID,
    this.addressType,
    this.houseNumber,
    this.houseName,
    this.landmark,
    this.area,
    this.cityMasterID,
    this.zipcode,
    this.createBy,
    this.verifyStatus,
    this.updatedAt,
    this.createdAt,
  });

  Data.fromJson(Map<String, dynamic> json) {
    status = json['status'];
    userAddressID = json['userAddressID'];
    userMasterID = json['userMasterID'];
    addressType = json['addressType'];
    houseNumber = json['houseNumber'];
    houseName = json['houseName'];
    landmark = json['landmark'];
    area = json['area'];
    cityMasterID = json['cityMasterID'];
    zipcode = json['zipcode'];
    createBy = json['createBy'];
    verifyStatus = json['verifyStatus'];
    updatedAt = json['updatedAt'];
    createdAt = json['createdAt'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['status'] = this.status;
    data['userAddressID'] = this.userAddressID;
    data['userMasterID'] = this.userMasterID;
    data['addressType'] = this.addressType;
    data['houseNumber'] = this.houseNumber;
    data['houseName'] = this.houseName;
    data['landmark'] = this.landmark;
    data['area'] = this.area;
    data['cityMasterID'] = this.cityMasterID;
    data['zipcode'] = this.zipcode;
    data['createBy'] = this.createBy;
    data['verifyStatus'] = this.verifyStatus;
    data['updatedAt'] = this.updatedAt;
    data['createdAt'] = this.createdAt;
    return data;
  }
}
