class Branch_Model {
  int? status;
  List<Data>? data;

  Branch_Model({this.status, this.data});

  Branch_Model.fromJson(Map<String, dynamic> json) {
    status = json['status'];
    if (json['data'] != null) {
      data = <Data>[];
      json['data'].forEach((v) {
        data!.add(new Data.fromJson(v));
      });
    }
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['status'] = this.status;
    if (this.data != null) {
      data['data'] = this.data!.map((v) => v.toJson()).toList();
    }
    return data;
  }
}

class Data {
  int? employeeBranchID;
  int? userMasterID;
  int? branchID;
  String? applicableDate;
  String? endDate;
  int? status;
  String? createdAt;
  String? updatedAt;
  BranchMaster? branchMaster;
  CreatedByUserDetails? createdByUserDetails;
  String? branchpolicystatus;
  bool? showDelete;

  Data(
      {this.employeeBranchID,
      this.userMasterID,
      this.branchID,
      this.applicableDate,
      this.endDate,
      this.status,
      this.branchMaster,
      this.createdAt,
      this.updatedAt,
      this.createdByUserDetails,
      this.branchpolicystatus,
      this.showDelete});

  Data.fromJson(Map<String, dynamic> json) {
    employeeBranchID = json['employeeBranchID'];
    userMasterID = json['userMasterID'];
    branchID = json['branchID'];
    applicableDate = json['applicableDate'];
    endDate = json['endDate'];
    status = json['status'];
    createdAt = json['createdAt'];
    updatedAt = json['updatedAt'];
    branchMaster = json['branchMaster'] != null
        ? new BranchMaster.fromJson(json['branchMaster'])
        : null;
    createdByUserDetails = json['createdByUserDetails'] != null
        ? new CreatedByUserDetails.fromJson(json['createdByUserDetails'])
        : null;
    branchpolicystatus = json['branchpolicystatus'];
    showDelete = json['showDelete'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['employeeBranchID'] = this.employeeBranchID;
    data['userMasterID'] = this.userMasterID;
    data['branchID'] = this.branchID;
    data['applicableDate'] = this.applicableDate;
    data['endDate'] = this.endDate;
    data['status'] = this.status;
    data['createdAt'] = this.createdAt;
    data['updatedAt'] = this.updatedAt;
    if (this.branchMaster != null) {
      data['branchMaster'] = this.branchMaster!.toJson();
    }
    if (this.createdByUserDetails != null) {
      data['createdByUserDetails'] = this.createdByUserDetails!.toJson();
    }
    data['branchpolicystatus'] = this.branchpolicystatus;
    data['showDelete'] = this.showDelete;
    return data;
  }
}

class BranchMaster {
  int? branchMasterID;
  String? branchName;
  String? branchCode;
  String? branchAddress;
  int? status;
  int? cityMasterID;
  int? companyMasterID;
  String? createdAt;
  String? updatedAt;
  CreatedByUserDetails? createdByUserDetails;
  CreatedByUserDetails? updatedByUserDetails;

  BranchMaster(
      {this.branchMasterID,
      this.branchName,
      this.branchCode,
      this.branchAddress,
      this.status,
      this.cityMasterID,
      this.createdAt,
      this.updatedAt,
      this.createdByUserDetails,
      this.updatedByUserDetails,
      this.companyMasterID});

  BranchMaster.fromJson(Map<String, dynamic> json) {
    branchMasterID = json['branchMasterID'];
    branchName = json['branchName'];
    branchCode = json['branchCode'];
    branchAddress = json['branchAddress'];
    status = json['status'];
    cityMasterID = json['cityMasterID'];
    createdAt = json['createdAt'];
    updatedAt = json['updatedAt'];
    createdByUserDetails = json['createdByUserDetails'] != null
        ? new CreatedByUserDetails.fromJson(json['createdByUserDetails'])
        : null;
    updatedByUserDetails = json['updatedByUserDetails'] != null
        ? new CreatedByUserDetails.fromJson(json['updatedByUserDetails'])
        : null;
    companyMasterID = json['companyMasterID'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['branchMasterID'] = this.branchMasterID;
    data['branchName'] = this.branchName;
    data['branchCode'] = this.branchCode;
    data['branchAddress'] = this.branchAddress;
    data['status'] = this.status;

    return data;
  }
}

class CreatedByUserDetails {
  int? userMasterID;
  String? firstName;
  String? lastName;
  String? displayName;
  String? companyMasterId;
  String? email;
  String? userNumber;
  String? photo;

  CreatedByUserDetails(
      {this.userMasterID,
      this.firstName,
      this.lastName,
      this.displayName,
      this.companyMasterId,
      this.email,
      this.userNumber,
      this.photo});

  CreatedByUserDetails.fromJson(Map<String, dynamic> json) {
    userMasterID = json['userMasterID'];
    firstName = json['firstName'];
    lastName = json['lastName'];
    displayName = json['displayName'];
    companyMasterId = json['companyMasterId'];
    email = json['email'];
    userNumber = json['userNumber'];
    photo = json['photo'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['userMasterID'] = this.userMasterID;
    data['firstName'] = this.firstName;
    data['lastName'] = this.lastName;
    data['displayName'] = this.displayName;
    data['companyMasterId'] = this.companyMasterId;
    data['email'] = this.email;
    data['userNumber'] = this.userNumber;
    data['photo'] = this.photo;
    return data;
  }
}
