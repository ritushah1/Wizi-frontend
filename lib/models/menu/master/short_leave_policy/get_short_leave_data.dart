class GetShortLeaveModel {
  int? status;
  Data? data;

  GetShortLeaveModel({this.status, this.data});

  GetShortLeaveModel.fromJson(Map<String, dynamic> json) {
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
  String? branchScope;
  String? departmentScope;
  String? designationScope;
  bool? onlySameDay;
  int? advanceDays;
  int? pastDays;
  bool? autoApprove;
  List<ApBranch>? apBranch;
  List<ApDept>? apDept;
  List<ApDesign>? apDesign;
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
      this.branchScope,
      this.departmentScope,
      this.designationScope,
      this.onlySameDay,
      this.advanceDays,
      this.pastDays,
      this.autoApprove,
      this.apBranch,
      this.apDept,
      this.apDesign});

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
    branchScope = json['branch_scope'];
    departmentScope = json['department_scope'];
    designationScope = json['designation_scope'];
    onlySameDay = json['onlySameDay'];
    advanceDays = json['advanceDays'];
    pastDays = json['pastDays'];
    autoApprove = json['autoApprove'];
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
    data['branch_scope'] = this.branchScope;
    data['department_scope'] = this.departmentScope;
    data['designation_scope'] = this.designationScope;
    data['onlySameDay'] = this.onlySameDay;
    data['advanceDays'] = this.advanceDays;
    data['pastDays'] = this.pastDays;
    data['autoApprove'] = this.autoApprove;
    if (this.apBranch != null) {
      data['ap_branch'] = this.apBranch!.map((v) => v.toJson()).toList();
    }
    if (this.apDept != null) {
      data['ap_dept'] = this.apDept!.map((v) => v.toJson()).toList();
    }
    if (this.apDesign != null) {
      data['ap_design'] = this.apDesign!.map((v) => v.toJson()).toList();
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
