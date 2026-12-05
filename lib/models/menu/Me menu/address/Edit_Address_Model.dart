class EditAddressModel {
  int? status;
  Data? data;

  EditAddressModel({this.status, this.data});

  EditAddressModel.fromJson(Map<String, dynamic> json) {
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
  int? userAddressID;
  String? addressType;
  String? houseNumber;
  String? houseName;
  String? landmark;
  String? area;
  int? zipcode;
  int? status;
  int? userMasterID;
  int? cityMasterID;

  Data({
    this.userAddressID,
    this.addressType,
    this.houseNumber,
    this.houseName,
    this.landmark,
    this.area,
    this.zipcode,
    this.status,
    this.userMasterID,
    this.cityMasterID,
  });

  Data.fromJson(Map<String, dynamic> json) {
    userAddressID = json['userAddressID'];
    addressType = json['addressType'];
    houseNumber = json['houseNumber'];
    houseName = json['houseName'];
    landmark = json['landmark'];
    area = json['area'];
    zipcode = json['zipcode'];
    status = json['status'];

    userMasterID = json['userMasterID'];
    cityMasterID = json['cityMasterID'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['userAddressID'] = this.userAddressID;
    data['addressType'] = this.addressType;
    data['houseNumber'] = this.houseNumber;
    data['houseName'] = this.houseName;
    data['landmark'] = this.landmark;
    data['area'] = this.area;
    data['zipcode'] = this.zipcode;
    data['status'] = this.status;

    data['userMasterID'] = this.userMasterID;
    data['cityMasterID'] = this.cityMasterID;
    return data;
  }
}
