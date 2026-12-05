class UpdateDepositCategoryMasterModel {
  int? status;
  Data? data;

  UpdateDepositCategoryMasterModel({this.status, this.data});

  UpdateDepositCategoryMasterModel.fromJson(Map<String, dynamic> json) {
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
  int? depositcategoryid;
  String? depositcategoryname;
  int? companyMasterID;
  int? status;

  Data(
      {this.depositcategoryid,
        this.depositcategoryname,
        this.companyMasterID,
        this.status,
      });

  Data.fromJson(Map<String, dynamic> json) {
    depositcategoryid = json['depositcategoryid'];
    depositcategoryname = json['depositcategoryname'];
    companyMasterID = json['companyMasterID'];
    status = json['status'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['depositcategoryid'] = this.depositcategoryid;
    data['depositcategoryname'] = this.depositcategoryname;
    data['companyMasterID'] = this.companyMasterID;
    data['status'] = this.status;
    return data;
  }
}
