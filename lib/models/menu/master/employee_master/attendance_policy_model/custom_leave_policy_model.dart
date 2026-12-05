class EmpLeavePolicyModel {
  int? status;
  int? totalcount;
  List<Data>? data;

  EmpLeavePolicyModel({this.status, this.totalcount, this.data});

  EmpLeavePolicyModel.fromJson(Map<String, dynamic> json) {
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
  bool isSelected = false;
  int? id;
  String? leavePolicyName;
  String? branchScope;
  String? departmentScope;
  String? designationScope;
  int? companyMasterId;

  Data(
      {this.id,
      this.leavePolicyName,
      this.branchScope,
      this.departmentScope,
      this.designationScope,
      this.companyMasterId});

  Data.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    leavePolicyName = json['leavePolicyName'];
    branchScope = json['branch_scope'];
    departmentScope = json['department_scope'];
    designationScope = json['designation_scope'];
    companyMasterId = json['companyMasterId'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['id'] = this.id;
    data['leavePolicyName'] = this.leavePolicyName;
    data['branch_scope'] = this.branchScope;
    data['department_scope'] = this.departmentScope;
    data['designation_scope'] = this.designationScope;
    data['companyMasterId'] = this.companyMasterId;
    return data;
  }
}
