class ExpensePurposeEditModel {
  int? status;
  Data? data;

  ExpensePurposeEditModel({this.status, this.data});

  ExpensePurposeEditModel.fromJson(Map<String, dynamic> json) {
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
  int? expensePurposeID;
  int? companyMasterID;
  int? status;
  String? name;
  String? createBy;
  String? updateBy;

  Data(
      {this.expensePurposeID,
        this.companyMasterID,
        this.status,
        this.name,
        this.createBy,
        this.updateBy});

  Data.fromJson(Map<String, dynamic> json) {
    expensePurposeID = json['expensePurposeID'];
    companyMasterID = json['companyMasterID'];
    status = json['status'];
    name = json['name'];
    createBy = json['createBy'];
    updateBy = json['updateBy'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['expensePurposeID'] = this.expensePurposeID;
    data['companyMasterID'] = this.companyMasterID;
    data['status'] = this.status;
    data['name'] = this.name;
    data['createBy'] = this.createBy;
    data['updateBy'] = this.updateBy;
    return data;
  }
}
