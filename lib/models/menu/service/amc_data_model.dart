class AmcDataModel {
  int? status;
  String? message;
  Data? data;

  AmcDataModel({this.status, this.message, this.data});

  AmcDataModel.fromJson(Map<String, dynamic> json) {
    status = json['status'];
    message = json['message'];
    data = json['data'] != null ? new Data.fromJson(json['data']) : null;
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['status'] = this.status;
    data['message'] = this.message;
    if (this.data != null) {
      data['data'] = this.data!.toJson();
    }
    return data;
  }
}

class Data {
  List<Rows>? rows;
  int? count;

  Data({this.rows, this.count});

  Data.fromJson(Map<String, dynamic> json) {
    if (json['rows'] != null) {
      rows = <Rows>[];
      json['rows'].forEach((v) {
        rows!.add(new Rows.fromJson(v));
      });
    }
    count = json['count'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    if (this.rows != null) {
      data['rows'] = this.rows!.map((v) => v.toJson()).toList();
    }
    data['count'] = this.count;
    return data;
  }
}

class Rows {
  String? amcMasterId;
  String? amcName;
  dynamic price;
  int? duration;
  int? status;
  int? createdBy;
  int? updatedBy;
  String? createdAt;
  String? updatedAt;
  int? companyMasterId;
  Created? created;
  Created? updated;
  CompanyMaster? companyMaster;

  Rows(
      {this.amcMasterId,
        this.amcName,
        this.price,
        this.duration,
        this.status,
        this.createdBy,
        this.updatedBy,
        this.createdAt,
        this.updatedAt,
        this.companyMasterId,
        this.created,
        this.updated,
        this.companyMaster});

  Rows.fromJson(Map<String, dynamic> json) {
    amcMasterId = json['amcMasterId'];
    amcName = json['amcName'];
    price = json['price'];
    duration = json['duration'];
    status = json['status'];
    createdBy = json['createdBy'];
    updatedBy = json['updatedBy'];
    createdAt = json['createdAt'];
    updatedAt = json['updatedAt'];
    companyMasterId = json['companyMasterId'];
    created =
    json['created'] != null ? new Created.fromJson(json['created']) : null;
    updated =
    json['updated'] != null ? new Created.fromJson(json['updated']) : null;
    companyMaster = json['companyMaster'] != null
        ? new CompanyMaster.fromJson(json['companyMaster'])
        : null;
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['amcMasterId'] = this.amcMasterId;
    data['amcName'] = this.amcName;
    data['price'] = this.price;
    data['duration'] = this.duration;
    data['status'] = this.status;
    data['createdBy'] = this.createdBy;
    data['updatedBy'] = this.updatedBy;
    data['createdAt'] = this.createdAt;
    data['updatedAt'] = this.updatedAt;
    data['companyMasterId'] = this.companyMasterId;
    if (this.created != null) {
      data['created'] = this.created!.toJson();
    }
    if (this.updated != null) {
      data['updated'] = this.updated!.toJson();
    }
    if (this.companyMaster != null) {
      data['companyMaster'] = this.companyMaster!.toJson();
    }
    return data;
  }
}

class Created {
  int? userMasterID;
  String? displayName;
  int? companyMasterId;

  Created(
      {this.userMasterID,
        this.displayName,
        this.companyMasterId,
  });

  Created.fromJson(Map<String, dynamic> json) {
    userMasterID = json['userMasterID'];
    displayName = json['displayName'];
    companyMasterId = json['companyMasterId'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['userMasterID'] = this.userMasterID;
    data['displayName'] = this.displayName;
    data['companyMasterId'] = this.companyMasterId;
    return data;
  }
}

class CompanyMaster {
  int? companyMasterID;
  String? companyName;

  CompanyMaster(
      {this.companyMasterID,
        this.companyName,
  });

  CompanyMaster.fromJson(Map<String, dynamic> json) {
    companyMasterID = json['companyMasterID'];
    companyName = json['companyName'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['companyMasterID'] = this.companyMasterID;
    data['companyName'] = this.companyName;
    return data;
  }
}
