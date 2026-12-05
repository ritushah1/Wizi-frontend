class HraDeclarationModel {
  String? message;
  int? status;
  List<Data>? data;
  int? totalcount;

  HraDeclarationModel({this.message, this.status, this.data, this.totalcount});

  HraDeclarationModel.fromJson(Map<String, dynamic> json) {
    message = json['message'];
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
    data['message'] = this.message;
    data['status'] = this.status;
    if (this.data != null) {
      data['data'] = this.data!.map((v) => v.toJson()).toList();
    }
    data['totalcount'] = this.totalcount;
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
  dynamic ownerAttachment;
  dynamic acceptRejectRemark;
  int? authStatus;

  String? userMasterUserNumber;
  String? userMasterDisplayName;
  String? employeeBranch;
  String? employeeDepartment;
  String? employeeDesignation;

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
      this.userMasterUserNumber,
      this.userMasterDisplayName,
      this.employeeBranch,
      this.employeeDepartment,
      this.employeeDesignation});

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
    userMasterUserNumber = json['userMaster.userNumber'];
    userMasterDisplayName = json['userMaster.displayName'];
    employeeBranch = json['employeeBranch'];
    employeeDepartment = json['employeeDepartment'];
    employeeDesignation = json['employeeDesignation'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['id'] = this.id;
    data['userMasterID'] = this.userMasterID;
    data['financialYear'] = this.financialYear;
    data['fromMonth'] = this.fromMonth;
    data['toMonth'] = this.toMonth;
    data['amount'] = this.amount;
    data['address'] = this.address;
    data['city'] = this.city;
    data['attachment'] = this.attachment;
    data['ownerName'] = this.ownerName;
    data['ownerAddress'] = this.ownerAddress;
    data['ownerPAN'] = this.ownerPAN;
    data['ownerAttachment'] = this.ownerAttachment;
    data['acceptRejectRemark'] = this.acceptRejectRemark;
    data['authStatus'] = this.authStatus;

    data['userMaster.userNumber'] = this.userMasterUserNumber;
    data['userMaster.displayName'] = this.userMasterDisplayName;
    data['employeeBranch'] = this.employeeBranch;
    data['employeeDepartment'] = this.employeeDepartment;
    data['employeeDesignation'] = this.employeeDesignation;
    return data;
  }
}
