class EmpAttendanceBonusModel {
  int? status;
  int? totalcount;
  List<Data>? data;

  EmpAttendanceBonusModel({this.status, this.totalcount, this.data});

  EmpAttendanceBonusModel.fromJson(Map<String, dynamic> json) {
    status = json['status'];
    totalcount = json['totalcount'];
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
    data['totalcount'] = this.totalcount;
    if (this.data != null) {
      data['data'] = this.data!.map((v) => v.toJson()).toList();
    }
    return data;
  }
}

class Data {
  int? attendanceBonusPolicyId;
  String? attendanceBonusPolicyName;
  String? branchScope;
  String? departmentScope;
  String? designationScope;
  int? companyMasterID;

  Data(
      {this.attendanceBonusPolicyId,
        this.attendanceBonusPolicyName,
        this.branchScope,
        this.departmentScope,
        this.designationScope,
        this.companyMasterID});

  Data.fromJson(Map<String, dynamic> json) {
    attendanceBonusPolicyId = json['attendanceBonusPolicyId'];
    attendanceBonusPolicyName = json['attendanceBonusPolicyName'];
    branchScope = json['branch_scope'];
    departmentScope = json['department_scope'];
    designationScope = json['designation_scope'];
    companyMasterID = json['companyMasterID'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['attendanceBonusPolicyId'] = this.attendanceBonusPolicyId;
    data['attendanceBonusPolicyName'] = this.attendanceBonusPolicyName;
    data['branch_scope'] = this.branchScope;
    data['department_scope'] = this.departmentScope;
    data['designation_scope'] = this.designationScope;
    data['companyMasterID'] = this.companyMasterID;
    return data;
  }
}
