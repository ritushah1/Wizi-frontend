class HolidayPolicyListModel {
  int? status;
  List<Data>? data;
  int? totalcount;

  HolidayPolicyListModel({this.status, this.data, this.totalcount});

  HolidayPolicyListModel.fromJson(Map<String, dynamic> json) {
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
  String? companyMasterCompanyName;
  List<HolidayList>? holidayList;
  List<HolidayCompensationRule>? holidayCompensationRules;

  Data({
    this.holidayPolicyID,
    this.holidayPolicyName,
    this.holidayYear,
    this.companyMasterID,
    this.status,
    this.companyMasterCompanyName,
    this.holidayList,
    this.holidayCompensationRules,
  });

  /// Returns true if at least one compensation rule has been set.
  bool get hasCompensationRules => holidayCompensationRules != null && holidayCompensationRules!.isNotEmpty;

  Data.fromJson(Map<String, dynamic> json) {
    holidayPolicyID = json['holidayPolicyID'];
    holidayPolicyName = json['holidayPolicyName'];
    holidayYear = json['holidayYear'];
    companyMasterID = json['companyMasterID'];
    status = json['status'];
    // Support both nested object and flat key formats
    if (json['companyMaster'] != null && json['companyMaster'] is Map) {
      companyMasterCompanyName = json['companyMaster']['companyName'];
    } else {
      companyMasterCompanyName = json['companyMaster.companyName'];
    }
    if (json['holidayList'] != null) {
      holidayList = <HolidayList>[];
      for (var v in json['holidayList']) {
        holidayList!.add(HolidayList.fromJson(v));
      }
    }
    if (json['holidayCompensationRules'] != null) {
      holidayCompensationRules = <HolidayCompensationRule>[];
      for (var v in json['holidayCompensationRules']) {
        holidayCompensationRules!.add(HolidayCompensationRule.fromJson(v));
      }
    }
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = {};
    data['holidayPolicyID'] = holidayPolicyID;
    data['holidayPolicyName'] = holidayPolicyName;
    data['holidayYear'] = holidayYear;
    data['companyMasterID'] = companyMasterID;
    data['status'] = status;
    data['companyMaster'] = {'companyName': companyMasterCompanyName};
    if (holidayList != null) {
      data['holidayList'] = holidayList!.map((v) => v.toJson()).toList();
    }
    if (holidayCompensationRules != null) {
      data['holidayCompensationRules'] = holidayCompensationRules!.map((v) => v.toJson()).toList();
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

  HolidayList({
    this.holidayListID,
    this.holidayListName,
    this.holidayDate,
    this.holidayPolicyID,
    this.status,
  });

  HolidayList.fromJson(Map<String, dynamic> json) {
    holidayListID = json['holidayListID'];
    holidayListName = json['holidayListName']?.cast<String>();
    holidayDate = json['holidayDate']?.cast<String>();
    holidayPolicyID = json['holidayPolicyID'];
    status = json['status'];
  }

  Map<String, dynamic> toJson() {
    return {
      'holidayListID': holidayListID,
      'holidayListName': holidayListName,
      'holidayDate': holidayDate,
      'holidayPolicyID': holidayPolicyID,
      'status': status,
    };
  }
}

class HolidayCompensationRule {
  int? holidayCompensationRuleID;

  HolidayCompensationRule({this.holidayCompensationRuleID});

  HolidayCompensationRule.fromJson(Map<String, dynamic> json) {
    holidayCompensationRuleID = json['holidayCompensationRuleID'];
  }

  Map<String, dynamic> toJson() {
    return {
      'holidayCompensationRuleID': holidayCompensationRuleID,
    };
  }
}
