class GetHolidayListModel {
  int? status;
  Data? data;

  GetHolidayListModel({this.status, this.data});

  GetHolidayListModel.fromJson(Map<String, dynamic> json) {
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
  int? holidayPolicyID;
  String? holidayPolicyName;
  String? holidayYear;
  int? companyMasterID;
  String? status;
  String? createBy;
  String? createdAt;
  String? updatedAt;
  List<HolidayLists>? holidayLists;

  Data(
      {this.holidayPolicyID,
      this.holidayPolicyName,
      this.holidayYear,
      this.companyMasterID,
      this.status,
      this.createBy,
      this.createdAt,
      this.updatedAt,
      this.holidayLists});

  Data.fromJson(Map<String, dynamic> json) {
    holidayPolicyID = json['holidayPolicyID'];
    holidayPolicyName = json['holidayPolicyName'];
    holidayYear = json['holidayYear'];
    companyMasterID = json['companyMasterID'];
    status = json['status'];
    createBy = json['createBy'];
    createdAt = json['createdAt'];
    updatedAt = json['updatedAt'];
    if (json['holidayLists'] != null) {
      holidayLists = <HolidayLists>[];
      json['holidayLists'].forEach((v) {
        holidayLists!.add(new HolidayLists.fromJson(v));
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
    data['createdAt'] = this.createdAt;
    data['updatedAt'] = this.updatedAt;
    if (this.holidayLists != null) {
      data['holidayLists'] = this.holidayLists!.map((v) => v.toJson()).toList();
    }
    return data;
  }

  void forEach(Null Function(dynamic element) param0) {}

  void add(element) {}
}

class HolidayLists {
  int? holidayListID;
  List<String>? holidayListName;
  List<String>? holidayDate;
  int? holidayPolicyID;
  String? status;
  String? createBy;
  List<bool>? optionalHoliday;
  String? createdAt;
  String? updatedAt;

  HolidayLists(
      {this.holidayListID,
      this.holidayListName,
      this.holidayDate,
      this.holidayPolicyID,
      this.status,
      this.createBy,
      this.optionalHoliday,
      this.createdAt,
      this.updatedAt});

  HolidayLists.fromJson(Map<String, dynamic> json) {
    holidayListID = json['holidayListID'];
    holidayListName = json['holidayListName']?.cast<String>();
    holidayDate = json['holidayDate']?.cast<String>();
    holidayPolicyID = json['holidayPolicyID'];
    status = json['status'];
    createBy = json['createBy'];
    optionalHoliday = json['optionalHoliday']?.cast<bool>();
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
    data['optionalHoliday'] = this.optionalHoliday;
    data['createdAt'] = this.createdAt;
    data['updatedAt'] = this.updatedAt;
    return data;
  }
}
