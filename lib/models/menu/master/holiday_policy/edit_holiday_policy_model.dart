class EditHolidayPolicyModel {
  int? status;
  Data? data;

  EditHolidayPolicyModel({this.status, this.data});

  EditHolidayPolicyModel.fromJson(Map<String, dynamic> json) {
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
  String? branchScope;
  String? departmentScope;
  String? designationScope;
  String? createdAt;
  String? updatedAt;
  List<ApBranch>? apBranch;
  List<ApDept>? apDept;
  List<ApDesign>? apDesign;
  List<HolidayLists>? holidayLists;

  Data(
      {this.holidayPolicyID,
      this.holidayPolicyName,
      this.holidayYear,
      this.companyMasterID,
      this.status,
      this.branchScope,
      this.departmentScope,
      this.designationScope,
      this.createdAt,
      this.updatedAt,
      this.apBranch,
      this.apDept,
      this.apDesign,
      this.holidayLists});

  Data.fromJson(Map<String, dynamic> json) {
    holidayPolicyID = json['holidayPolicyID'];
    holidayPolicyName = json['holidayPolicyName'];
    holidayYear = json['holidayYear'];
    companyMasterID = json['companyMasterID'];
    status = json['status'];
    branchScope = json['branch_scope'];
    departmentScope = json['department_scope'];
    designationScope = json['designation_scope'];
    createdAt = json['createdAt'];
    updatedAt = json['updatedAt'];
    if (json['ap_branch'] != null) {
      apBranch = <ApBranch>[];
      json['ap_branch'].forEach((v) {
        apBranch!.add(new ApBranch.fromJson(v));
      });
    }
    if (json['ap_dept'] != null) {
      apDept = <ApDept>[];
      json['ap_dept'].forEach((v) {
        apDept!.add(new ApDept.fromJson(v));
      });
    }
    if (json['ap_design'] != null) {
      apDesign = <ApDesign>[];
      json['ap_design'].forEach((v) {
        apDesign!.add(new ApDesign.fromJson(v));
      });
    }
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
    data['branch_scope'] = this.branchScope;
    data['department_scope'] = this.departmentScope;
    data['designation_scope'] = this.designationScope;
    data['createdAt'] = this.createdAt;
    data['updatedAt'] = this.updatedAt;
    if (this.apBranch != null) {
      data['ap_branch'] = this.apBranch!.map((v) => v.toJson()).toList();
    }
    if (this.apDept != null) {
      data['ap_dept'] = this.apDept!.map((v) => v.toJson()).toList();
    }
    if (this.apDesign != null) {
      data['ap_design'] = this.apDesign!.map((v) => v.toJson()).toList();
    }
    if (this.holidayLists != null) {
      data['holidayLists'] = this.holidayLists!.map((v) => v.toJson()).toList();
    }
    return data;
  }
}

class ApBranch {
  String? id;
  String? branchMasterID;

  ApBranch({this.id, this.branchMasterID});

  ApBranch.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    branchMasterID = json['branchMasterID'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['id'] = this.id;
    data['branchMasterID'] = this.branchMasterID;
    return data;
  }
}

class ApDept {
  String? id;
  String? departmentId;

  ApDept({this.id, this.departmentId});

  ApDept.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    departmentId = json['departmentId'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['id'] = this.id;
    data['departmentId'] = this.departmentId;
    return data;
  }
}

class ApDesign {
  String? id;
  String? designationId;

  ApDesign({this.id, this.designationId});

  ApDesign.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    designationId = json['designationId'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['id'] = this.id;
    data['designationId'] = this.designationId;
    return data;
  }
}

class HolidayLists {
  int? holidayListID;
  List<String>? holidayListName;
  List<String>? holidayDate;
  int? holidayPolicyID;
  List<bool>? optionalHoliday;

  HolidayLists({
    this.holidayListID,
    this.holidayListName,
    this.holidayDate,
    this.holidayPolicyID,
    this.optionalHoliday,
  });

  HolidayLists.fromJson(Map<String, dynamic> json) {
    holidayListID = json['holidayListID'];
    holidayListName = json['holidayListName']?.cast<String>();
    holidayDate = json['holidayDate']?.cast<String>();
    holidayPolicyID = json['holidayPolicyID'];
    optionalHoliday = json['optionalHoliday']?.cast<bool>();
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['holidayListID'] = this.holidayListID;
    data['holidayListName'] = this.holidayListName;
    data['holidayDate'] = this.holidayDate;
    data['holidayPolicyID'] = this.holidayPolicyID;
    data['optionalHoliday'] = this.optionalHoliday;
    return data;
  }
}
