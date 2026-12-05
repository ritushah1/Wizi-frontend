class AssignAssetsModel {
  AssignAssetsModel({
    required this.status,
    required this.data,
  });
  late final int? status;
  late final List<Data>? data;

  AssignAssetsModel.fromJson(Map<String, dynamic> json) {
    status = json['status'];
    data = List.from(json['data']).map((e) => Data.fromJson(e)).toList();
  }

  Map<String, dynamic> toJson() {
    final _data = <String, dynamic>{};
    _data['status'] = status;
    _data['data'] = data!.map((e) => e.toJson()).toList();
    return _data;
  }
}

class Data {
  Data({
    required this.assignAssetToEmployeeID,
    required this.userMasterID,
    required this.assetCategoryID,
    required this.assetMasterID,
    required this.description,
    required this.assetImages,
    required this.assignDate,
    this.returnDate,
    required this.status,
    required this.createBy,
    this.updateBy,
    required this.createByIp,
    this.updateByIp,
    required this.createdAt,
    required this.updatedAt,
    required this.assetCategory,
    required this.assetMaster,
  });
  late final int? assignAssetToEmployeeID;
  late final int? userMasterID;
  late final int? assetCategoryID;
  late final int? assetMasterID;
  late final String? description;
  late final List<dynamic>? assetImages;
  late final String? assignDate;
  late final String? returnDate;
  late final int? status;
  late final String? createBy;
  late final String? updateBy;
  late final String? createByIp;
  late final String? updateByIp;
  late final String? createdAt;
  late final String? updatedAt;
  late final AssetCategory? assetCategory;
  late final AssetMaster? assetMaster;

  Data.fromJson(Map<String, dynamic> json) {
    assignAssetToEmployeeID = json['assignAssetToEmployeeID'];
    userMasterID = json['userMasterID'];
    assetCategoryID = json['assetCategoryID'];
    assetMasterID = json['assetMasterID'];
    description = json['description'];
    assetImages = List.castFrom<dynamic, dynamic>(json['assetImages']);
    assignDate = json['assignDate'];
    returnDate = null;
    status = json['status'];
    createBy = json['createBy'];
    updateBy = null;
    createByIp = json['createByIp'];
    updateByIp = null;
    createdAt = json['createdAt'];
    updatedAt = json['updatedAt'];
    assetCategory = AssetCategory.fromJson(json['assetCategory']);
    assetMaster = AssetMaster.fromJson(json['assetMaster']);
  }

  Map<String, dynamic> toJson() {
    final _data = <String, dynamic>{};
    _data['assignAssetToEmployeeID'] = assignAssetToEmployeeID;
    _data['userMasterID'] = userMasterID;
    _data['assetCategoryID'] = assetCategoryID;
    _data['assetMasterID'] = assetMasterID;
    _data['description'] = description;
    _data['assetImages'] = assetImages;
    _data['assignDate'] = assignDate;
    _data['returnDate'] = returnDate;
    _data['status'] = status;
    _data['createBy'] = createBy;
    _data['updateBy'] = updateBy;
    _data['createByIp'] = createByIp;
    _data['updateByIp'] = updateByIp;
    _data['createdAt'] = createdAt;
    _data['updatedAt'] = updatedAt;
    _data['assetCategory'] = assetCategory!.toJson();
    _data['assetMaster'] = assetMaster!.toJson();
    return _data;
  }
}

class AssetCategory {
  AssetCategory({
    required this.assetCategoryID,
    required this.assetCategory,
    required this.status,
    required this.companyMasterID,
  });
  late final int? assetCategoryID;
  late final String? assetCategory;
  late final int? status;
  late final int? companyMasterID;

  AssetCategory.fromJson(Map<String, dynamic> json) {
    assetCategoryID = json['assetCategoryID'];
    assetCategory = json['assetCategory'];
    status = json['status'];
    companyMasterID = json['companyMasterID'];
  }

  Map<String, dynamic> toJson() {
    final _data = <String, dynamic>{};
    _data['assetCategoryID'] = assetCategoryID;
    _data['assetCategory'] = assetCategory;
    _data['status'] = status;
    _data['companyMasterID'] = companyMasterID;
    return _data;
  }
}

class AssetMaster {
  AssetMaster(
      {required this.assetMasterID,
      required this.assetSerialNo,
      required this.assetName,
      required this.assetCategoryID,
      required this.purchaseDate,
      required this.description,
      required this.assetDocument,
      required this.companyMasterID,
      required this.status});

  late final int? assetMasterID;
  late final String? assetSerialNo;
  late final String? assetName;
  late final int? assetCategoryID;
  late final String? purchaseDate;
  late final String? description;
  late final String? assetDocument;
  late final int? companyMasterID;
  late final int? status;

  AssetMaster.fromJson(Map<String, dynamic> json) {
    assetMasterID = json['assetMasterID'];
    assetSerialNo = json['assetSerialNo'];
    assetName = json['assetName'];
    assetCategoryID = json['assetCategoryID'];
    purchaseDate = json['purchaseDate'];
    description = json['description'];
    assetDocument = json['assetDocument'];
    companyMasterID = json['companyMasterID'];
    status = json['status'];
  }

  Map<String, dynamic> toJson() {
    final _data = <String, dynamic>{};
    _data['assetMasterID'] = assetMasterID;
    _data['assetSerialNo'] = assetSerialNo;
    _data['assetName'] = assetName;
    _data['assetCategoryID'] = assetCategoryID;
    _data['purchaseDate'] = purchaseDate;
    _data['description'] = description;
    _data['assetDocument'] = assetDocument;
    _data['companyMasterID'] = companyMasterID;
    _data['status'] = status;
    return _data;
  }
}
