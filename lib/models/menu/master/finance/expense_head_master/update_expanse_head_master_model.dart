class UpdateExpanseHeadMasterModel {
  int? status;
  Data? data;

  UpdateExpanseHeadMasterModel({this.status, this.data});

  UpdateExpanseHeadMasterModel.fromJson(Map<String, dynamic> json) {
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
  int? expenseHeadId;
  String? expenseHead;
  int? expenseCategoryId;
  int? companyMasterID;
  dynamic accountHeadID;
  String? status;

  Data({
    this.expenseHeadId,
    this.expenseHead,
    this.expenseCategoryId,
    this.companyMasterID,
    this.accountHeadID,
    this.status,
  });

  Data.fromJson(Map<String, dynamic> json) {
    expenseHeadId = json['expenseHeadId'];
    expenseHead = json['expenseHead'];
    expenseCategoryId = json['expenseCategoryId'];
    companyMasterID = json['companyMasterID'];
    accountHeadID = json['accountHeadID'];
    status = json['status'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['expenseHeadId'] = this.expenseHeadId;
    data['expenseHead'] = this.expenseHead;
    data['expenseCategoryId'] = this.expenseCategoryId;
    data['companyMasterID'] = this.companyMasterID;
    data['accountHeadID'] = this.accountHeadID;
    data['status'] = this.status;
    return data;
  }
}
