class ShortLeaveModel {
  int? status;
  List<Data>? data;
  int? totalcount;

  ShortLeaveModel({this.status, this.data, this.totalcount});

  ShortLeaveModel.fromJson(Map<String, dynamic> json) {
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
  int? id;
  String? shortLeaveName;
  int? minutesForShortLeave;
  int? noOfShortLeave;
  int? companyMasterID;
  int? status;
  String? createBy;
  String? updateBy;
  String? createdAt;
  String? updatedAt;
  String? createdByUserDetailsDisplayName;
  String? updatedByUserDetailsDisplayName;
  String? companyMasterCompanyName;

  Data(
      {this.id,
      this.shortLeaveName,
      this.minutesForShortLeave,
      this.noOfShortLeave,
      this.companyMasterID,
      this.status,
      this.createBy,
      this.updateBy,
      this.createdAt,
      this.updatedAt,
      this.createdByUserDetailsDisplayName,
      this.updatedByUserDetailsDisplayName,
      this.companyMasterCompanyName});

  Data.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    shortLeaveName = json['shortLeaveName'];
    minutesForShortLeave = json['minutesForShortLeave'];
    noOfShortLeave = json['noOfShortLeave'];
    companyMasterID = json['companyMasterID'];
    status = json['status'];
    createBy = json['createBy'];
    updateBy = json['updateBy'];
    createdAt = json['createdAt'];
    updatedAt = json['updatedAt'];
    createdByUserDetailsDisplayName = json['createdByUserDetails.displayName'];
    updatedByUserDetailsDisplayName = json['updatedByUserDetails.displayName'];

    companyMasterCompanyName = json['companyMaster.companyName'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['id'] = this.id;
    data['shortLeaveName'] = this.shortLeaveName;
    data['minutesForShortLeave'] = this.minutesForShortLeave;
    data['noOfShortLeave'] = this.noOfShortLeave;
    data['companyMasterID'] = this.companyMasterID;
    data['status'] = this.status;
    data['createBy'] = this.createBy;
    data['updateBy'] = this.updateBy;
    data['createdAt'] = this.createdAt;
    data['updatedAt'] = this.updatedAt;
    data['companyMaster.companyName'] = this.companyMasterCompanyName;
    return data;
  }
}
