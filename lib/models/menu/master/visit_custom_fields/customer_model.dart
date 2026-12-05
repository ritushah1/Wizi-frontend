class CustomerDataModel {
  int? status;
  List<Data>? data;
  int? totalcount;

  CustomerDataModel({this.status, this.data, this.totalcount});

  CustomerDataModel.fromJson(Map<String, dynamic> json) {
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
  bool isSelected = false;
  int? customerID;
  String? companyName;
  String? customerName;
  String? currentLocation;
  String? mobileNumber1;
  String? mobileNumber2;
  String? email;
  String? website;
  String? latitude;
  String? longitude;
  String? address;
  int? zipcode;
  int? cityMasterID;
  int? companyMasterID;
  String? status;
  String? createBy;
  String? updateBy;
  String? createByIp;
  String? updateByIp;
  String? createdAt;
  String? updatedAt;

  Data({
    this.customerID,
    this.companyName,
    this.customerName,
    this.currentLocation,
    this.mobileNumber1,
    this.mobileNumber2,
    this.email,
    this.website,
    this.latitude,
    this.longitude,
    this.address,
    this.zipcode,
    this.cityMasterID,
    this.companyMasterID,
    this.status,
    this.createBy,
    this.updateBy,
    this.createByIp,
    this.updateByIp,
    this.createdAt,
    this.updatedAt,
  });

  Data.fromJson(Map<String, dynamic> json) {
    customerID = json['customerID'];
    companyName = json['companyName'];
    customerName = json['customerName'];
    currentLocation = json['currentLocation'];
    mobileNumber1 = json['mobileNumber1'];
    mobileNumber2 = json['mobileNumber2'];
    email = json['email'];
    website = json['website'];
    latitude = json['latitude'];
    longitude = json['longitude'];
    address = json['address'];
    zipcode = json['zipcode'];
    cityMasterID = json['cityMasterID'];
    companyMasterID = json['companyMasterID'];
    status = json['status'];
    createBy = json['createBy'];
    updateBy = json['updateBy'];
    createByIp = json['createByIp'];
    updateByIp = json['updateByIp'];
    createdAt = json['createdAt'];
    updatedAt = json['updatedAt'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['customerID'] = this.customerID;
    data['companyName'] = this.companyName;
    data['customerName'] = this.customerName;
    data['currentLocation'] = this.currentLocation;
    data['mobileNumber1'] = this.mobileNumber1;
    data['mobileNumber2'] = this.mobileNumber2;
    data['email'] = this.email;
    data['website'] = this.website;
    data['latitude'] = this.latitude;
    data['longitude'] = this.longitude;
    data['address'] = this.address;
    data['zipcode'] = this.zipcode;
    data['cityMasterID'] = this.cityMasterID;
    data['companyMasterID'] = this.companyMasterID;
    data['status'] = this.status;
    data['createBy'] = this.createBy;
    data['updateBy'] = this.updateBy;
    data['createByIp'] = this.createByIp;
    data['updateByIp'] = this.updateByIp;
    data['createdAt'] = this.createdAt;
    data['updatedAt'] = this.updatedAt;

    return data;
  }
}
