class UpdateExpanseCategoryMasterModel {
  int? status;
  Data? data;

  UpdateExpanseCategoryMasterModel({this.status, this.data});

  UpdateExpanseCategoryMasterModel.fromJson(Map<String, dynamic> json) {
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
  int? expenseCategoryId;
  String? expenseCategory;
  int? companyMasterID;
  String? status;

  Data({
    this.expenseCategoryId,
    this.expenseCategory,
    this.companyMasterID,
    this.status,
  });

  Data.fromJson(Map<String, dynamic> json) {
    expenseCategoryId = json['expenseCategoryId'];
    expenseCategory = json['expenseCategory'];
    companyMasterID = json['companyMasterID'];
    status = json['status'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['expenseCategoryId'] = this.expenseCategoryId;
    data['expenseCategory'] = this.expenseCategory;
    data['companyMasterID'] = this.companyMasterID;
    data['status'] = this.status;
    return data;
  }
}
