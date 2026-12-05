class EmpHolidayPolicyModel {
  int? status;
  int? totalcount;
  List<Data>? data;

  EmpHolidayPolicyModel({this.status, this.totalcount, this.data});

  EmpHolidayPolicyModel.fromJson(Map<String, dynamic> json) {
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
  int? holidayPolicyID;
  String? holidayPolicyName;
  String? branchScope;
  String? departmentScope;
  String? designationScope;
  int? companyMasterID;
  String? holidayYear;

  Data(
      {this.holidayPolicyID,
      this.holidayPolicyName,
      this.branchScope,
      this.departmentScope,
      this.designationScope,
      this.companyMasterID,
      this.holidayYear});

  Data.fromJson(Map<String, dynamic> json) {
    holidayPolicyID = json['holidayPolicyID'];
    holidayPolicyName = json['holidayPolicyName'];
    branchScope = json['branch_scope'];
    departmentScope = json['department_scope'];
    designationScope = json['designation_scope'];
    companyMasterID = json['companyMasterID'];
    holidayYear = json['holidayYear'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['holidayPolicyID'] = this.holidayPolicyID;
    data['holidayPolicyName'] = this.holidayPolicyName;
    data['branch_scope'] = this.branchScope;
    data['department_scope'] = this.departmentScope;
    data['designation_scope'] = this.designationScope;
    data['companyMasterID'] = this.companyMasterID;
    data['holidayYear'] = this.holidayYear;
    return data;
  }
}
