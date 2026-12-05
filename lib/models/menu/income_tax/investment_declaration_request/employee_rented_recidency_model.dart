class EmployeeRentedResidenceModel {
  int? status;
  List<Data>? data;

  EmployeeRentedResidenceModel({this.status, this.data});

  EmployeeRentedResidenceModel.fromJson(Map<String, dynamic> json) {
    status = json['status'];
    if (json['data'] != null) {
      data = <Data>[];
      json['data'].forEach((v) {
        data!.add(Data.fromJson(v));
      });
    }
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['status'] = status;
    if (this.data != null) {
      data['data'] = this.data!.map((v) => v.toJson()).toList();
    }
    return data;
  }
}

class Data {
  String? id;
  String? userMasterID;
  String? financialYear;
  String? fromMonth;
  String? toMonth;
  dynamic amount;
  String? address;
  String? city;
  String? attachment;
  String? ownerName;
  String? ownerAddress;
  String? ownerPAN;
  String? ownerAttachment;
  String? acceptRejectRemark;
  int? authStatus;
  int? status;
  String? createBy;
  Null createByIp;
  String? updateBy;
  Null updateByIp;
  Null deleteBy;
  Null deleteByIp;
  String? createdAt;
  String? updatedAt;
  Null deletedAt;
  String? fromMonth1;
  String? toMonth1;

  Data(
      {this.id,
        this.userMasterID,
        this.financialYear,
        this.fromMonth,
        this.toMonth,
        this.amount,
        this.address,
        this.city,
        this.attachment,
        this.ownerName,
        this.ownerAddress,
        this.ownerPAN,
        this.ownerAttachment,
        this.acceptRejectRemark,
        this.authStatus,
        this.status,
        this.createBy,
        this.createByIp,
        this.updateBy,
        this.updateByIp,
        this.deleteBy,
        this.deleteByIp,
        this.createdAt,
        this.updatedAt,
        this.deletedAt,
        this.fromMonth1,
        this.toMonth1});

  Data.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    userMasterID = json['userMasterID'];
    financialYear = json['financialYear'];
    fromMonth = json['fromMonth'];
    toMonth = json['toMonth'];
    amount = json['amount'];
    address = json['address'];
    city = json['city'];
    attachment = json['attachment'];
    ownerName = json['ownerName'];
    ownerAddress = json['ownerAddress'];
    ownerPAN = json['ownerPAN'];
    ownerAttachment = json['ownerAttachment'];
    acceptRejectRemark = json['acceptRejectRemark'];
    authStatus = json['authStatus'];
    status = json['status'];
    createBy = json['createBy'];
    createByIp = json['createByIp'];
    updateBy = json['updateBy'];
    updateByIp = json['updateByIp'];
    deleteBy = json['deleteBy'];
    deleteByIp = json['deleteByIp'];
    createdAt = json['createdAt'];
    updatedAt = json['updatedAt'];
    deletedAt = json['deletedAt'];
    fromMonth1 = json['fromMonth1'];
    toMonth1 = json['toMonth1'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['id'] = id;
    data['userMasterID'] = userMasterID;
    data['financialYear'] = financialYear;
    data['fromMonth'] = fromMonth;
    data['toMonth'] = toMonth;
    data['amount'] = amount;
    data['address'] = address;
    data['city'] = city;
    data['attachment'] = attachment;
    data['ownerName'] = ownerName;
    data['ownerAddress'] = ownerAddress;
    data['ownerPAN'] = ownerPAN;
    data['ownerAttachment'] = ownerAttachment;
    data['acceptRejectRemark'] = acceptRejectRemark;
    data['authStatus'] = authStatus;
    data['status'] = status;
    data['createBy'] = createBy;
    data['createByIp'] = createByIp;
    data['updateBy'] = updateBy;
    data['updateByIp'] = updateByIp;
    data['deleteBy'] = deleteBy;
    data['deleteByIp'] = deleteByIp;
    data['createdAt'] = createdAt;
    data['updatedAt'] = updatedAt;
    data['deletedAt'] = deletedAt;
    data['fromMonth1'] = fromMonth1;
    data['toMonth1'] = toMonth1;
    return data;
  }
}
