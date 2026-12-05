class EditBranchModel {
  int? status;
  Data? data;

  EditBranchModel({this.status, this.data});

  EditBranchModel.fromJson(Map<String, dynamic> json) {
    status = json['status'];
    data = json['data'] != null ? new Data.fromJson(json['data']) : null;
  }
}

class Data {
  String? branchName;
  String? branchCode;
  String? branchAddress;
  String? latitude;
  String? longitude;
  String? radius;

  String? gstNumber;
  String? lwfNumber;
  String? professionaltaxNumber;
  String? pfNumber;
  String? esicNumber;
  int? companyMasterID;

  String? companyMasterCompanyName;

  Data({
    this.branchName,
    this.branchCode,
    this.branchAddress,
    this.latitude,
    this.longitude,
    this.radius,
    this.gstNumber,
    this.lwfNumber,
    this.professionaltaxNumber,
    this.pfNumber,
    this.esicNumber,
    this.companyMasterID,
    this.companyMasterCompanyName,
  });

  Data.fromJson(Map<String, dynamic> json) {
    branchName = json['branchName'];
    branchCode = json['branchCode'];
    branchAddress = json['branchAddress'];
    latitude = json['latitude'];
    longitude = json['longitude'];
    radius = json['radius'];
    gstNumber = json['gstNumber'];
    lwfNumber = json['lwfNumber'];
    professionaltaxNumber = json['professionaltaxNumber'];
    pfNumber = json['pfNumber'];
    esicNumber = json['esicNumber'];
    companyMasterID = json['companyMasterID'];

    companyMasterCompanyName = json['companyMaster.companyName'];
  }
}
