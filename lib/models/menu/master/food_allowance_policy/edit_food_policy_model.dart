class getFoodAllowncePolicyModel {
  int? status;
  Data? data;

  getFoodAllowncePolicyModel({this.status, this.data});

  getFoodAllowncePolicyModel.fromJson(Map<String, dynamic> json) {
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
  String? foodAllowancePolicyName;
  int? companyMasterID;
  String? foodAllowanceType;
  bool? foodAllowanceOnBasisOfInTime;
  bool? foodAllowanceOnBasisOfOutTime;
  bool? foodAllowanceCompleteHours;
  int? minimumWorkingMinutes;
  dynamic workingTimeAmount;
  String? teaAllowanceType;
  dynamic teaHalfDayAmount;
  dynamic teaFullDayAmount;
  int? status;
  dynamic whMinWorkingMin;
  dynamic whWorkingTimeAmt;
  CompanyMaster? companyMaster;
  String? branchScope;
  String? departmentScope;
  String? designationScope;
  List<FoodAllowancePolicyDetails>? foodAllowancePolicyDetails;
  List<ApBranch>? apBranch;
  List<ApDept>? apDept;
  List<ApDesign>? apDesign;
  Data(
      {this.id,
      this.foodAllowancePolicyName,
      this.companyMasterID,
      this.foodAllowanceType,
      this.foodAllowanceOnBasisOfInTime,
      this.foodAllowanceOnBasisOfOutTime,
      this.foodAllowanceCompleteHours,
      this.minimumWorkingMinutes,
      this.workingTimeAmount,
      this.teaAllowanceType,
      this.teaHalfDayAmount,
      this.teaFullDayAmount,
      this.status,
      this.whMinWorkingMin,
      this.whWorkingTimeAmt,
      this.branchScope,
      this.departmentScope,
      this.designationScope,
      this.companyMaster,
      this.foodAllowancePolicyDetails,
      this.apBranch,
      this.apDept,
      this.apDesign});

  Data.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    foodAllowancePolicyName = json['foodAllowancePolicyName'];
    companyMasterID = json['companyMasterID'];
    foodAllowanceType = json['foodAllowanceType'];
    foodAllowanceOnBasisOfInTime = json['foodAllowanceOnBasisOfInTime'];
    foodAllowanceOnBasisOfOutTime = json['foodAllowanceOnBasisOfOutTime'];
    foodAllowanceCompleteHours = json['foodAllowanceCompleteHours'];
    minimumWorkingMinutes = json['minimumWorkingMinutes'];
    workingTimeAmount = json['workingTimeAmount'];
    teaAllowanceType = json['teaAllowanceType'];
    teaHalfDayAmount = json['teaHalfDayAmount'];
    teaFullDayAmount = json['teaFullDayAmount'];
    status = json['status'];
    whMinWorkingMin = json['wh_minWorkingMin'];
    whWorkingTimeAmt = json['wh_workingTimeAmt'];
    companyMaster = json['companyMaster'] != null ? new CompanyMaster.fromJson(json['companyMaster']) : null;
    branchScope = json['branch_scope'];
    departmentScope = json['department_scope'];
    designationScope = json['designation_scope'];
    if (json['foodAllowancePolicyDetails'] != null) {
      foodAllowancePolicyDetails = <FoodAllowancePolicyDetails>[];
      json['foodAllowancePolicyDetails'].forEach((v) {
        foodAllowancePolicyDetails!.add(new FoodAllowancePolicyDetails.fromJson(v));
      });
    }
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
    data['foodAllowancePolicyName'] = this.foodAllowancePolicyName;
    data['companyMasterID'] = this.companyMasterID;
    data['foodAllowanceType'] = this.foodAllowanceType;
    data['foodAllowanceOnBasisOfInTime'] = this.foodAllowanceOnBasisOfInTime;
    data['foodAllowanceOnBasisOfOutTime'] = this.foodAllowanceOnBasisOfOutTime;
    data['foodAllowanceCompleteHours'] = this.foodAllowanceCompleteHours;
    data['minimumWorkingMinutes'] = this.minimumWorkingMinutes;
    data['workingTimeAmount'] = this.workingTimeAmount;
    data['teaAllowanceType'] = this.teaAllowanceType;
    data['teaHalfDayAmount'] = this.teaHalfDayAmount;
    data['teaFullDayAmount'] = this.teaFullDayAmount;
    data['status'] = this.status;
    data['wh_minWorkingMin'] = this.whMinWorkingMin;
    data['wh_workingTimeAmt'] = this.whWorkingTimeAmt;
    data['branch_scope'] = this.branchScope;
    data['department_scope'] = this.departmentScope;
    data['designation_scope'] = this.designationScope;
    if (this.companyMaster != null) {
      data['companyMaster'] = this.companyMaster!.toJson();
    }
    if (this.foodAllowancePolicyDetails != null) {
      data['foodAllowancePolicyDetails'] = this.foodAllowancePolicyDetails!.map((v) => v.toJson()).toList();
    }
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

class CompanyMaster {
  String? companyName;

  CompanyMaster({this.companyName});

  CompanyMaster.fromJson(Map<String, dynamic> json) {
    companyName = json['companyName'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['companyName'] = this.companyName;
    return data;
  }
}

class FoodAllowancePolicyDetails {
  int? id;
  String? foodAllowanceType;
  String? foodAllowanceTime;
  dynamic foodAllowanceAmount;
  int? shiftID;
  String? allowanceType;
  String? foodAllowanceTime1;
  dynamic foodAllowanceAmount1;

  FoodAllowancePolicyDetails(
      {this.id,
      this.foodAllowanceType,
      this.foodAllowanceTime,
      this.foodAllowanceAmount,
      this.shiftID,
      this.allowanceType,
      this.foodAllowanceTime1,
      this.foodAllowanceAmount1});

  FoodAllowancePolicyDetails.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    foodAllowanceType = json['foodAllowanceType'];
    foodAllowanceTime = json['foodAllowanceTime'];
    foodAllowanceAmount = json['foodAllowanceAmount'];
    shiftID = json['shiftID'];
    allowanceType = json['allowanceType'];
    foodAllowanceTime1 = json['foodAllowanceTime1'];
    foodAllowanceAmount1 = json['foodAllowanceAmount1'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['id'] = this.id;
    data['foodAllowanceType'] = this.foodAllowanceType;
    data['foodAllowanceTime'] = this.foodAllowanceTime;
    data['foodAllowanceAmount'] = this.foodAllowanceAmount;
    data['shiftID'] = this.shiftID;
    data['allowanceType'] = this.allowanceType;
    data['foodAllowanceTime1'] = this.foodAllowanceTime1;
    data['foodAllowanceAmount1'] = this.foodAllowanceAmount1;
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
