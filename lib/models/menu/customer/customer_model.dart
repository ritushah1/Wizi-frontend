import '../../city_model.dart';
import '../../company_master.dart';

class CustomerModel {
  int? status;
  String? message;
  List<CustomerData>? data;
  int? totalcount;

  CustomerModel({this.status, this.message, this.data, this.totalcount});

  CustomerModel.fromJson(Map<String, dynamic> json) {
    status = json['status'];
    message = json['message'];
    if (json['data'] != null) {
      data = <CustomerData>[];
      json['data'].forEach((v) {
        data!.add(CustomerData.fromJson(v));
      });
    }
    totalcount = json['totalcount'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = Map<String, dynamic>();
    data['status'] = status;
    data['message'] = message;
    if (this.data != null) {
      data['data'] = this.data!.map((v) => v.toJson()).toList();
    }
    data['totalcount'] = totalcount;
    return data;
  }
}

class CustomerData {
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
  int? customerIndustryID;
  int? radius;
  String? createdAt;
  String? updatedAt;
  CityMaster? cityMaster;
  CompanyMaster? companyMaster;
  Ci? ci;

  CustomerData(
      {this.customerID,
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
      this.customerIndustryID,
      this.radius,
      this.createdAt,
      this.updatedAt,
      this.cityMaster,
      this.companyMaster,
      this.ci});

  CustomerData.fromJson(Map<String, dynamic> json) {
    customerID = json['customerID'];
    companyName = json['companyName'];
    customerName = json['customerName'];
    currentLocation = json['currentLocation'];
    mobileNumber1 = json['mobileNumber1'];
    mobileNumber2 = json['mobileNumber2'];
    email = json['email'];
    website = json['website'];
    latitude = json['latitude'] == null ? "0.0" : json['latitude'];
    longitude = json['longitude'] == null ? "0.0" : json['longitude'];
    address = json['address'];
    zipcode = json['zipcode'];
    cityMasterID = json['cityMasterID'];
    companyMasterID = json['companyMasterID'];
    status = json['status'];
    createBy = json['createBy'];
    updateBy = json['updateBy'];
    createByIp = json['createByIp'];
    customerIndustryID = json['customerIndustryID'];
    radius = json['radius'];
    createdAt = json['createdAt'];
    updatedAt = json['updatedAt'];
    companyMaster = json['companyMaster'] != null ? CompanyMaster.fromJson(json['companyMaster']) : null;
    cityMaster = json['cityMaster'] != null ? CityMaster.fromJson(json['cityMaster']) : null;
    ci = json['ci'] != null ? new Ci.fromJson(json['ci']) : null;
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = Map<String, dynamic>();
    data['customerID'] = customerID;
    data['companyName'] = companyName;
    data['customerName'] = customerName;
    data['currentLocation'] = currentLocation;
    data['mobileNumber1'] = mobileNumber1;
    data['mobileNumber2'] = mobileNumber2;
    data['email'] = email;
    data['website'] = website;
    data['latitude'] = latitude;
    data['longitude'] = longitude;
    data['address'] = address;
    data['zipcode'] = zipcode;
    data['cityMasterID'] = cityMasterID;
    data['companyMasterID'] = companyMasterID;
    data['status'] = status;
    data['createBy'] = createBy;
    data['updateBy'] = updateBy;
    data['createByIp'] = createByIp;
    data['customerIndustryID'] = customerIndustryID;
    data['radius'] = this.radius;
    data['createdAt'] = createdAt;
    data['updatedAt'] = updatedAt;
    if (companyMaster != null) {
      data['companyMaster'] = companyMaster!.toJson();
    }
    if (cityMaster != null) {
      data['cityMaster'] = cityMaster!.toJson();
    }
    return data;
  }
}

class Ci {
  String? name;

  Ci({this.name});

  Ci.fromJson(Map<String, dynamic> json) {
    name = json['name'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['name'] = this.name;
    return data;
  }
}
