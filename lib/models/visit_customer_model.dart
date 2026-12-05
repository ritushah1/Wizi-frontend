class visitCustomerModel {
  int? status;
  List<Data>? data;
  int? totalcount;

  visitCustomerModel({this.status, this.data, this.totalcount});

  visitCustomerModel.fromJson(Map<String, dynamic> json) {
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
  int? customerID;
  String? companyName;
  String? customerName;
  String? currentLocation;
  String? mobileNumber1;
  String? mobileNumber2;
  String? latitude;
  String? longitude;
  String? address;
  int? zipcode;
  int? cityMasterID;
  String? createdAt;
  String? updatedAt;
  CityMaster? cityMaster;
  String? localId; // For offline customers

  Data(
      {this.customerID,
      this.companyName,
      this.customerName,
      this.currentLocation,
      this.mobileNumber1,
      this.mobileNumber2,
      this.latitude,
      this.longitude,
      this.address,
      this.zipcode,
      this.createdAt,
      this.updatedAt,
      this.cityMaster,
      this.localId});

  Data.fromJson(Map<String, dynamic> json) {
    customerID = json['customerID'];
    companyName = json['companyName'];
    customerName = json['customerName'];
    currentLocation = json['currentLocation'];
    mobileNumber1 = json['mobileNumber1'];
    mobileNumber2 = json['mobileNumber2'];
    latitude = json['latitude'];
    longitude = json['longitude'];
    address = json['address'];
    zipcode = json['zipcode'];
    cityMasterID = json['cityMasterID'];
    createdAt = json['createdAt'];
    updatedAt = json['updatedAt'];
    cityMaster = json['cityMaster'] != null ? new CityMaster.fromJson(json['cityMaster']) : null;
    localId = json['localId'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['customerID'] = this.customerID;
    data['companyName'] = this.companyName;
    data['customerName'] = this.customerName;
    data['currentLocation'] = this.currentLocation;
    data['mobileNumber1'] = this.mobileNumber1;
    data['mobileNumber2'] = this.mobileNumber2;
    data['latitude'] = this.latitude;
    data['longitude'] = this.longitude;
    data['address'] = this.address;
    data['zipcode'] = this.zipcode;
    data['cityMasterID'] = this.cityMasterID;
    data['createdAt'] = this.createdAt;
    data['updatedAt'] = this.updatedAt;
    if (this.cityMaster != null) {
      data['cityMaster'] = this.cityMaster!.toJson();
    }
    data['localId'] = this.localId;
    return data;
  }
}

class CityMaster {
  int? cityMasterID;
  String? cityName;
  int? stateMasterID;

  CityMaster({this.cityMasterID, this.cityName, this.stateMasterID});

  CityMaster.fromJson(Map<String, dynamic> json) {
    cityMasterID = json['cityMasterID'];
    cityName = json['cityName'];
    stateMasterID = json['stateMasterID'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['cityMasterID'] = this.cityMasterID;
    data['cityName'] = this.cityName;
    data['stateMasterID'] = this.stateMasterID;
    return data;
  }
}
