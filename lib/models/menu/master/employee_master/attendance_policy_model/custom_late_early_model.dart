class EmpLateEarlyModel {
  int? status;
  int? totalcount;
  List<Data>? data;

  EmpLateEarlyModel({this.status, this.totalcount, this.data});

  EmpLateEarlyModel.fromJson(Map<String, dynamic> json) {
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
  int? lateEarlyPolicyMasterID;
  String? lateEarlyPolicyName;
  String? branchScope;
  String? departmentScope;
  String? designationScope;
  int? companyMasterID;

  Data(
      {this.lateEarlyPolicyMasterID,
        this.lateEarlyPolicyName,
        this.branchScope,
        this.departmentScope,
        this.designationScope,
        this.companyMasterID});

  Data.fromJson(Map<String, dynamic> json) {
    lateEarlyPolicyMasterID = json['lateEarlyPolicyMasterID'];
    lateEarlyPolicyName = json['lateEarlyPolicyName'];
    branchScope = json['branch_scope'];
    departmentScope = json['department_scope'];
    designationScope = json['designation_scope'];
    companyMasterID = json['companyMasterID'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['lateEarlyPolicyMasterID'] = this.lateEarlyPolicyMasterID;
    data['lateEarlyPolicyName'] = this.lateEarlyPolicyName;
    data['branch_scope'] = this.branchScope;
    data['department_scope'] = this.departmentScope;
    data['designation_scope'] = this.designationScope;
    data['companyMasterID'] = this.companyMasterID;
    return data;
  }
}
