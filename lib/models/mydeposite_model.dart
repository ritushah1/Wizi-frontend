class MydepositeModel {
  MydepositeModel({
    required this.status,
    required this.data,
    required this.totalcount,
  });
  late final int status;
  late final List<Data> data;
  late final int totalcount;

  MydepositeModel.fromJson(Map<String, dynamic> json) {
    status = json['status'];
    data = List.from(json['data']).map((e) => Data.fromJson(e)).toList();
    totalcount = json['totalcount'];
  }

  Map<String, dynamic> toJson() {
    final _data = <String, dynamic>{};
    _data['status'] = status;
    _data['data'] = data.map((e) => e.toJson()).toList();
    _data['totalcount'] = totalcount;
    return _data;
  }
}

class Data {
  Data({
    required this.depositId,
    required this.depositCategoryID,
    required this.userMasterID,
    required this.amount,
    required this.description,
    required this.dateOfDeposit,
    required this.depositReceiveAs,
    required this.salaryMonth,
    required this.refundDate,
    required this.refundRemarks,
    required this.refundMode,
    required this.companyMasterID,
    required this.status,
    required this.createBy,
    this.updateBy,
    this.createByIp,
    this.updateByIp,
    required this.createdAt,
    required this.updatedAt,
    required this.depositcategory,
  });
  late final int? depositId;
  late final int? depositCategoryID;
  late final int? userMasterID;
  late final dynamic amount;
  late final String? description;
  late final String? dateOfDeposit;
  late final String? depositReceiveAs;
  late final int? salaryMonth;
  late final String? refundDate;
  late final String? refundRemarks;
  late final String? refundMode;
  late final int? companyMasterID;
  late final int? status;
  late final String? createBy;
  late final Null updateBy;
  late final String? createByIp;
  late final Null updateByIp;
  late final String? createdAt;
  late final String? updatedAt;
  late final Depositcategory depositcategory;

  Data.fromJson(Map<String, dynamic> json) {
    depositId = json['depositId'];
    depositCategoryID = json['depositCategoryID'];
    userMasterID = json['userMasterID'];
    amount = json['amount'];
    description = json['description'];
    dateOfDeposit = json['dateOfDeposit'];
    depositReceiveAs = json['depositReceiveAs'];
    salaryMonth = json['salaryMonth'] == null ? 0 : json['salaryMonth'];
    refundDate = json['refundDate'] == null ? "" : json['refundDate'];
    refundRemarks = json['refundRemarks'] == null ? "" : json['refundRemarks'];
    refundMode = json['refundMode'] == null ? "" : json['refundMode'];
    companyMasterID = json['companyMasterID'];
    status = json['status'];
    createBy = json['createBy'];
    updateBy = null;
    createByIp = null;
    updateByIp = null;
    createdAt = json['createdAt'];
    updatedAt = json['updatedAt'];
    depositcategory = Depositcategory.fromJson(json['depositcategory']);
  }

  Map<String, dynamic> toJson() {
    final _data = <String, dynamic>{};
    _data['depositId'] = depositId;
    _data['depositCategoryID'] = depositCategoryID;
    _data['userMasterID'] = userMasterID;
    _data['amount'] = amount;
    _data['description'] = description;
    _data['dateOfDeposit'] = dateOfDeposit;
    _data['depositReceiveAs'] = depositReceiveAs;
    _data['salaryMonth'] = salaryMonth;
    _data['refundDate'] = refundDate;
    _data['refundRemarks'] = refundRemarks;
    _data['refundMode'] = refundMode;
    _data['companyMasterID'] = companyMasterID;
    _data['status'] = status;
    _data['createBy'] = createBy;
    _data['updateBy'] = updateBy;
    _data['createByIp'] = createByIp;
    _data['updateByIp'] = updateByIp;
    _data['createdAt'] = createdAt;
    _data['updatedAt'] = updatedAt;
    _data['depositcategory'] = depositcategory.toJson();
    return _data;
  }
}

class Depositcategory {
  Depositcategory({
    required this.depositcategoryid,
    required this.depositcategoryname,
    required this.companyMasterID,
    required this.status,
    required this.createBy,
    this.updateBy,
    this.createByIp,
    this.updateByIp,
    required this.createdAt,
    required this.updatedAt,
  });
  late final int? depositcategoryid;
  late final String? depositcategoryname;
  late final int? companyMasterID;
  late final int? status;
  late final String? createBy;
  late final Null updateBy;
  late final Null createByIp;
  late final Null updateByIp;
  late final String? createdAt;
  late final String? updatedAt;

  Depositcategory.fromJson(Map<String, dynamic> json) {
    depositcategoryid = json['depositcategoryid'];
    depositcategoryname = json['depositcategoryname'];
    companyMasterID = json['companyMasterID'];
    status = json['status'];
    createBy = json['createBy'];
    updateBy = null;
    createByIp = null;
    updateByIp = null;
    createdAt = json['createdAt'];
    updatedAt = json['updatedAt'];
  }

  Map<String, dynamic> toJson() {
    final _data = <String, dynamic>{};
    _data['depositcategoryid'] = depositcategoryid;
    _data['depositcategoryname'] = depositcategoryname;
    _data['companyMasterID'] = companyMasterID;
    _data['status'] = status;
    _data['createBy'] = createBy;
    _data['updateBy'] = updateBy;
    _data['createByIp'] = createByIp;
    _data['updateByIp'] = updateByIp;
    _data['createdAt'] = createdAt;
    _data['updatedAt'] = updatedAt;
    return _data;
  }
}
