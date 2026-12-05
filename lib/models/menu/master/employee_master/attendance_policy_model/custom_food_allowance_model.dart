class EmpFoodAllowanceModel {
  int? status;
  int? totalcount;
  List<Data>? data;

  EmpFoodAllowanceModel({this.status, this.totalcount, this.data});

  EmpFoodAllowanceModel.fromJson(Map<String, dynamic> json) {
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
  int? id;
  String? foodAllowancePolicyName;
  String? branchScope;
  String? departmentScope;
  String? designationScope;
  int? companyMasterID;

  Data(
      {this.id,
        this.foodAllowancePolicyName,
        this.branchScope,
        this.departmentScope,
        this.designationScope,
        this.companyMasterID});

  Data.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    foodAllowancePolicyName = json['foodAllowancePolicyName'];
    branchScope = json['branch_scope'];
    departmentScope = json['department_scope'];
    designationScope = json['designation_scope'];
    companyMasterID = json['companyMasterID'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['id'] = this.id;
    data['foodAllowancePolicyName'] = this.foodAllowancePolicyName;
    data['branch_scope'] = this.branchScope;
    data['department_scope'] = this.departmentScope;
    data['designation_scope'] = this.designationScope;
    data['companyMasterID'] = this.companyMasterID;
    return data;
  }
}
