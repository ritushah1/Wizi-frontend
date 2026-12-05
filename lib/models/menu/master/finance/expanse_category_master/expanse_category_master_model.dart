class ExpanseCategoryMasterModel {
  int? status;
  List<Data>? data;
  int? totalcount;

  ExpanseCategoryMasterModel({this.status, this.data, this.totalcount});

  ExpanseCategoryMasterModel.fromJson(Map<String, dynamic> json) {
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
  int? expenseCategoryId;
  String? expenseCategory;
  int? companyMasterID;
  String? status;
  String? companyMasterCompanyName;

  Data(
      {this.expenseCategoryId,
        this.expenseCategory,
        this.companyMasterID,
        this.status,
        this.companyMasterCompanyName});

  Data.fromJson(Map<String, dynamic> json) {
    expenseCategoryId = json['expenseCategoryId'];
    expenseCategory = json['expenseCategory'];
    companyMasterID = json['companyMasterID'];
    status = json['status'];
    companyMasterCompanyName = json['companyMaster.companyName'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['expenseCategoryId'] = this.expenseCategoryId;
    data['expenseCategory'] = this.expenseCategory;
    data['companyMasterID'] = this.companyMasterID;
    data['status'] = this.status;
    data['companyMaster.companyName'] = this.companyMasterCompanyName;
    return data;
  }
}
