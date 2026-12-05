class AddressViewModel {
  int? status;
  List<Data>? data;

  AddressViewModel({this.status, this.data});

  AddressViewModel.fromJson(Map<String, dynamic> json) {
    status = json['status'];
    if (json['data'] != null) {
      data = <Data>[];
      for (var v in json['data']) {
        data!.add(Data.fromJson(v));
      }
    }
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['status'] = status;
    if (this.data != null) {
      data['data'] = this.data!.map((v) => v.toJson()).toList();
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
  String? rejectionRemarks;
  String? createBy;

  int? verifyStatus;
  String? verifyBy;

  int? cityMasterID;
  CityMaster? cityMaster;

  Data({
    this.userAddressID,
    this.addressType,
    this.houseNumber,
    this.houseName,
    this.landmark,
    this.area,
    this.zipcode,
    this.status,
    this.createBy,
    this.rejectionRemarks,
    this.verifyStatus,
    this.verifyBy,
    this.cityMasterID,
    this.cityMaster,
  });

  Data.fromJson(Map<String, dynamic> json) {
    userAddressID = json['userAddressID'];
    addressType = json['addressType'] ?? '';
    houseNumber = json['houseNumber'] ?? '';
    houseName = json['houseName'] ?? '';
    landmark = json['landmark'] ?? '';
    area = json['area'] ?? '';
    rejectionRemarks = json['rejectionRemarks'] == null ? "" : json['rejectionRemarks'];
    zipcode = json['zipcode'] ?? 0;
    status = json['status'];
    createBy = json['createBy'] ?? '';
    verifyStatus = json['verifyStatus'] ?? 0;
    verifyBy = json['verifyBy'] ?? '';
    cityMasterID = json['cityMasterID'] ?? 0;
    cityMaster = json['cityMaster'] != null ? CityMaster.fromJson(json['cityMaster']) : null;
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['userAddressID'] = userAddressID;
    data['addressType'] = addressType;
    data['houseNumber'] = houseNumber;
    data['houseName'] = houseName;
    data['landmark'] = landmark;
    data['area'] = area;
    data['zipcode'] = zipcode;
    data['status'] = this.status;
    data['rejectionRemarks'] = this.rejectionRemarks;
    data['createBy'] = createBy;
    data['verifyStatus'] = verifyStatus;
    data['verifyBy'] = verifyBy;
    data['cityMasterID'] = cityMasterID;
    if (cityMaster != null) {
      data['cityMaster'] = cityMaster!.toJson();
    }
    return data;
  }
}

class CityMaster {
  String? cityName;
  int? stateMasterID;
  StateMaster? stateMaster;

  CityMaster({this.cityName, this.stateMasterID, this.stateMaster});

  CityMaster.fromJson(Map<String, dynamic> json) {
    cityName = json['cityName'] ?? '';
    stateMasterID = json['stateMasterID'];
    stateMaster = json['stateMaster'] != null ? StateMaster.fromJson(json['stateMaster']) : null;
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['cityName'] = cityName;
    data['stateMasterID'] = stateMasterID;
    if (stateMaster != null) {
      data['stateMaster'] = stateMaster!.toJson();
    }
    return data;
  }
}

class StateMaster {
  String? stateName;
  int? countryMasterID;
  CountryMaster? countryMaster;

  StateMaster({this.stateName, this.countryMasterID, this.countryMaster});

  StateMaster.fromJson(Map<String, dynamic> json) {
    stateName = json['stateName'] ?? '';
    countryMasterID = json['countryMasterID'];
    countryMaster =
        json['countryMaster'] != null ? CountryMaster.fromJson(json['countryMaster']) : null;
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['stateName'] = stateName;
    data['countryMasterID'] = countryMasterID;
    if (countryMaster != null) {
      data['countryMaster'] = countryMaster!.toJson();
    }
    return data;
  }
}

class CountryMaster {
  String? countryName;

  CountryMaster({
    this.countryName,
  });

  CountryMaster.fromJson(Map<String, dynamic> json) {
    countryName = json['countryName'] ?? '';
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['countryName'] = countryName;
    return data;
  }
}
