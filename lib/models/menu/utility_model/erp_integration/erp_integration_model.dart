class ErpIntegrationModel {
  int? status;
  List<Data>? data;
  int? totalcount;

  ErpIntegrationModel({this.status, this.data, this.totalcount});

  ErpIntegrationModel.fromJson(Map<String, dynamic> json) {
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
  int? erpIntegrationID;
  String? erpName;
  String? baseUrl;
  String? empCodeUrl;
  String? apiKey;
  String? apiSecret;
  int? companyMasterID;
  String? advanceExpenceUrl;
  String? expenseUrl;
  String? expenseHeadUrl;
  String? salarySyncUrl;
  int? createBy;
  int? updateBy;
  String? createdAt;
  String? updatedAt;
  String? companyMasterCompanyName;

  Data(
      {this.erpIntegrationID,
        this.erpName,
        this.baseUrl,
        this.empCodeUrl,
        this.apiKey,
        this.apiSecret,
        this.companyMasterID,
      this.advanceExpenceUrl,
      this.expenseUrl,
      this.expenseHeadUrl,
      this.salarySyncUrl,
        this.createBy,
        this.updateBy,
        this.createdAt,
        this.updatedAt,
        this.companyMasterCompanyName});

  Data.fromJson(Map<String, dynamic> json) {
    erpIntegrationID = json['erpIntegrationID'];
    erpName = json['erpName'];
    baseUrl = json['baseUrl'];
    empCodeUrl = json['empCodeUrl'];
    apiKey = json['apiKey'];
    apiSecret = json['apiSecret'];
    companyMasterID = json['companyMasterID'];
    advanceExpenceUrl = json['advanceExpenceUrl'];
    expenseUrl = json['expenseUrl'];
    expenseHeadUrl = json['expenseHeadUrl'];
    salarySyncUrl = json['salarySyncUrl'];
    createBy = json['createBy'];
    updateBy = json['updateBy'];
    createdAt = json['createdAt'];
    updatedAt = json['updatedAt'];
    companyMasterCompanyName = json['companyMaster.companyName'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['erpIntegrationID'] = this.erpIntegrationID;
    data['erpName'] = this.erpName;
    data['baseUrl'] = this.baseUrl;
    data['empCodeUrl'] = this.empCodeUrl;
    data['apiKey'] = this.apiKey;
    data['apiSecret'] = this.apiSecret;
    data['companyMasterID'] = this.companyMasterID;
    data['advanceExpenceUrl'] = this.advanceExpenceUrl;
    data['expenseUrl'] = this.expenseUrl;
    data['expenseHeadUrl'] = this.expenseHeadUrl;
    data['salarySyncUrl'] = this.salarySyncUrl;
    data['createBy'] = this.createBy;
    data['updateBy'] = this.updateBy;
    data['createdAt'] = this.createdAt;
    data['updatedAt'] = this.updatedAt;
    data['companyMaster.companyName'] = this.companyMasterCompanyName;
    return data;
  }
}
