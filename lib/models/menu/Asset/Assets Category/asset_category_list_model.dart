class AssetCategoryListModel {
  int? status;
  List<Data>? data;
  int? totalcount;

  AssetCategoryListModel({this.status, this.data, this.totalcount});

  AssetCategoryListModel.fromJson(Map<String, dynamic> json) {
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
  int? assetCategoryID;
  String? assetCategory;
  String? companyMasterCompanyName;

  Data({this.assetCategoryID, this.assetCategory, this.companyMasterCompanyName});

  Data.fromJson(Map<String, dynamic> json) {
    assetCategoryID = json['assetCategoryID'];
    assetCategory = json['assetCategory'];

    companyMasterCompanyName = json['companyMaster.companyName'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['assetCategoryID'] = this.assetCategoryID;
    data['assetCategory'] = this.assetCategory;

    data['companyMaster.companyName'] = this.companyMasterCompanyName;
    return data;
  }
}
