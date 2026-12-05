class ExpenseCatModel {
  int? status;
  List<Data>? data;
  int? totalcount;

  ExpenseCatModel({this.status, this.data, this.totalcount});

  ExpenseCatModel.fromJson(Map<String, dynamic> json) {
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

  Data({
    this.expenseCategoryId,
    this.expenseCategory,
    this.companyMasterID,
  });

  Data.fromJson(Map<String, dynamic> json) {
    expenseCategoryId = json['expenseCategoryId'];
    expenseCategory = json['expenseCategory'];
    companyMasterID = json['companyMasterID'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['expenseCategoryId'] = this.expenseCategoryId;
    data['expenseCategory'] = this.expenseCategory;
    data['companyMasterID'] = this.companyMasterID;

    return data;
  }
}
