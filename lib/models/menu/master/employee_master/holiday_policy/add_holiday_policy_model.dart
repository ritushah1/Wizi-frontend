class AddHolidayPolicyModel {
  int? status;
  List<Data>? data;
  int? totalcount;

  AddHolidayPolicyModel({this.status, this.data, this.totalcount});

  AddHolidayPolicyModel.fromJson(Map<String, dynamic> json) {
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
  int? holidayPolicyID;
  String? holidayPolicyName;
  String? holidayYear;
  int? companyMasterID;
  String? status;
  String? createBy;
  String? createByIp;
  String? createdAt;
  String? updatedAt;
  List<HolidayList>? holidayList;

  Data(
      {this.holidayPolicyID,
      this.holidayPolicyName,
      this.holidayYear,
      this.companyMasterID,
      this.status,
      this.createBy,
      this.createByIp,
      this.createdAt,
      this.updatedAt,
      this.holidayList});

  Data.fromJson(Map<String, dynamic> json) {
    holidayPolicyID = json['holidayPolicyID'];
    holidayPolicyName = json['holidayPolicyName'];
    holidayYear = json['holidayYear'];
    companyMasterID = json['companyMasterID'];
    status = json['status'];
    createBy = json['createBy'];
    createByIp = json['createByIp'];
    createdAt = json['createdAt'];
    updatedAt = json['updatedAt'];
    if (json['holidayList'] != null) {
      holidayList = <HolidayList>[];
      json['holidayList'].forEach((v) {
        holidayList!.add(new HolidayList.fromJson(v));
      });
    }
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['holidayPolicyID'] = this.holidayPolicyID;
    data['holidayPolicyName'] = this.holidayPolicyName;
    data['holidayYear'] = this.holidayYear;
    data['companyMasterID'] = this.companyMasterID;
    data['status'] = this.status;
    data['createBy'] = this.createBy;
    data['createByIp'] = this.createByIp;
    data['createdAt'] = this.createdAt;
    data['updatedAt'] = this.updatedAt;
    if (this.holidayList != null) {
      data['holidayList'] = this.holidayList!.map((v) => v.toJson()).toList();
    }
    return data;
  }
}

class HolidayList {
  int? holidayListID;
  List<String>? holidayListName;
  List<String>? holidayDate;
  int? holidayPolicyID;
  String? status;
  String? createBy;
  String? createByIp;
  String? createdAt;
  String? updatedAt;

  HolidayList(
      {this.holidayListID,
      this.holidayListName,
      this.holidayDate,
      this.holidayPolicyID,
      this.status,
      this.createBy,
      this.createByIp,
      this.createdAt,
      this.updatedAt});

  HolidayList.fromJson(Map<String, dynamic> json) {
    holidayListID = json['holidayListID'];
    holidayListName = json['holidayListName']?.cast<String>();
    holidayDate = json['holidayDate']?.cast<String>();
    holidayPolicyID = json['holidayPolicyID'];
    status = json['status'];
    createBy = json['createBy'];
    createByIp = json['createByIp'];
    createdAt = json['createdAt'];
    updatedAt = json['updatedAt'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['holidayListID'] = this.holidayListID;
    data['holidayListName'] = this.holidayListName;
    data['holidayDate'] = this.holidayDate;
    data['holidayPolicyID'] = this.holidayPolicyID;
    data['status'] = this.status;
    data['createBy'] = this.createBy;
    data['createByIp'] = this.createByIp;
    data['createdAt'] = this.createdAt;
    data['updatedAt'] = this.updatedAt;
    return data;
  }
}
