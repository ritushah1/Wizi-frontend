class EditAsignAssetsModel {
  int? status;
  Data? data;

  EditAsignAssetsModel({this.status, this.data});

  EditAsignAssetsModel.fromJson(Map<String, dynamic> json) {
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
  int? assignAssetToEmployeeID;
  int? userMasterID;
  int? assetCategoryID;
  int? assetMasterID;
  String? description;
  List<dynamic>? assetImages;
  String? assignDate;
  String? returnDate;
  dynamic quantity;
  int? status;
  Employee? employee;

  Data(
      {this.assignAssetToEmployeeID,
      this.userMasterID,
      this.assetCategoryID,
      this.assetMasterID,
      this.description,
      this.assetImages,
      this.assignDate,
      this.returnDate,
      this.quantity,
      this.status,
      this.employee});

  Data.fromJson(Map<String, dynamic> json) {
    assignAssetToEmployeeID = json['assignAssetToEmployeeID'];
    userMasterID = json['userMasterID'];
    assetCategoryID = json['assetCategoryID'];
    assetMasterID = json['assetMasterID'];
    description = json['description'];
    assetImages = json['assetImages']?.cast<String>();
    assignDate = json['assignDate'];
    returnDate = json['returnDate'];
    quantity = json['quantity'];
    status = json['status'];
    employee = json['employee'] != null ? new Employee.fromJson(json['employee']) : null;
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['assignAssetToEmployeeID'] = this.assignAssetToEmployeeID;
    data['userMasterID'] = this.userMasterID;
    data['assetCategoryID'] = this.assetCategoryID;
    data['assetMasterID'] = this.assetMasterID;
    data['description'] = this.description;
    data['assetImages'] = this.assetImages;
    data['assignDate'] = this.assignDate;
    data['returnDate'] = this.returnDate;
    data['quantity'] = this.quantity;
    data['status'] = this.status;
    if (this.employee != null) {
      data['employee'] = this.employee!.toJson();
    }
    return data;
  }
}

class Employee {
  int? userMasterID;
  String? displayName;
  String? userNumber;
  String? companyMasterId;

  Employee({
    this.userMasterID,
    this.displayName,
    this.userNumber,
    this.companyMasterId,
  });

  Employee.fromJson(Map<String, dynamic> json) {
    userMasterID = json['userMasterID'];
    displayName = json['displayName'];
    userNumber = json['userNumber'];
    companyMasterId = json['companyMasterId'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['userMasterID'] = this.userMasterID;
    data['displayName'] = this.displayName;
    data['userNumber'] = this.userNumber;
    data['companyMasterId'] = this.companyMasterId;

    return data;
  }
}
