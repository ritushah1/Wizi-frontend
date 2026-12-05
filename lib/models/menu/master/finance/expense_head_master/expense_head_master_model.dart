class ExpanseHeadMasterModel {
  int? status;
  List<Data>? data;
  int? totalcount;

  ExpanseHeadMasterModel({this.status, this.data, this.totalcount});

  ExpanseHeadMasterModel.fromJson(Map<String, dynamic> json) {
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
    final Map<String, dynamic> data = <String, dynamic>{};
    data['status'] = this.status;
    if (this.data != null) {
      data['data'] = this.data!.map((v) => v.toJson()).toList();
    }
    data['totalcount'] = this.totalcount;
    return data;
  }
}

class Data {
  int? expenseHeadId;
  String? expenseHead;
  int? expenseCategoryId;
  int? companyMasterID;
  dynamic accountHeadID;
  String? status;
  String? companyMasterCompanyName;
  String? expenseCategoryExpenseCategory;

  Data(
      {this.expenseHeadId,
        this.expenseHead,
        this.expenseCategoryId,
        this.companyMasterID,
        this.accountHeadID,
        this.status,
        this.companyMasterCompanyName,
        this.expenseCategoryExpenseCategory});

  Data.fromJson(Map<String, dynamic> json) {
    expenseHeadId = json['expenseHeadId'];
    expenseHead = json['expenseHead'];
    expenseCategoryId = json['expenseCategoryId'];
    companyMasterID = json['companyMasterID'];
    accountHeadID = json['accountHeadID'];
    status = json['status'];
    companyMasterCompanyName = json['companyMaster.companyName'];
    expenseCategoryExpenseCategory = json['expenseCategory.expenseCategory'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['expenseHeadId'] = this.expenseHeadId;
    data['expenseHead'] = this.expenseHead;
    data['expenseCategoryId'] = this.expenseCategoryId;
    data['companyMasterID'] = this.companyMasterID;
    data['accountHeadID'] = this.accountHeadID;
    data['status'] = this.status;
    data['companyMaster.companyName'] = this.companyMasterCompanyName;
    data['expenseCategory.expenseCategory'] =
        this.expenseCategoryExpenseCategory;
    return data;
  }
}
