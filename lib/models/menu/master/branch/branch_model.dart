class BranchModel {
  int? status;
  List<Data>? data;
  int? totalcount;

  BranchModel({this.status, this.data, this.totalcount});

  BranchModel.fromJson(Map<String, dynamic> json) {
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
  int? branchMasterID;
  int? status;
  String? branchName;
  String? branchCode;
  int? cityMasterID;
  String? companyMasterCompanyName;
  String? cityMasterCityName;
  int? cityMasterStateMasterID;
  int? cityMasterStateMasterCountryMasterID;

  Data({
    this.branchMasterID,
    this.branchName,
    this.branchCode,
    this.cityMasterID,
    this.status,
    this.companyMasterCompanyName,
    this.cityMasterCityName,
    this.cityMasterStateMasterID,
    this.cityMasterStateMasterCountryMasterID,
  });

  Data.fromJson(Map<String, dynamic> json) {
    branchMasterID = json['branchMasterID'];
    branchName = json['branchName'];
    branchCode = json['branchCode'];
    cityMasterID = json['cityMasterID'];
    status = json['status'];

    companyMasterCompanyName = json['companyMaster.companyName'];
    cityMasterCityName = json['cityMaster.cityName'];
    cityMasterStateMasterID = json['cityMaster.stateMasterID'];
    json['cityMaster.stateMaster.stateMasterID'];
    cityMasterStateMasterCountryMasterID = json['cityMaster.stateMaster.countryMasterID'];
    json['cityMaster.stateMaster.countryMaster.countryMasterID'];
    json['cityMaster.stateMaster.countryMaster.countryName'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['branchMasterID'] = this.branchMasterID;
    data['branchName'] = this.branchName;
    data['branchCode'] = this.branchCode;
    data['cityMasterID'] = this.cityMasterID;
    data['status'] = this.status;
    data['companyMaster.companyName'] = this.companyMasterCompanyName;
    data['cityMaster.cityName'] = this.cityMasterCityName;
    data['cityMaster.stateMasterID'] = this.cityMasterStateMasterID;
    data['cityMaster.stateMaster.countryMasterID'] = this.cityMasterStateMasterCountryMasterID;
    return data;
  }
}
