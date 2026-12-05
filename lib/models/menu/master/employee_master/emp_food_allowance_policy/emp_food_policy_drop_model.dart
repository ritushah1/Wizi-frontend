class EmpFoodPolicyDropModel {
  int? status;
  List<Data>? data;

  EmpFoodPolicyDropModel({this.status, this.data});

  EmpFoodPolicyDropModel.fromJson(Map<String, dynamic> json) {
    status = json['status'];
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
    if (this.data != null) {
      data['data'] = this.data!.map((v) => v.toJson()).toList();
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
  int? status;

  Data({
    this.id,
    this.foodAllowancePolicyName,
    this.companyMasterID,
    this.foodAllowanceType,
    this.foodAllowanceOnBasisOfInTime,
    this.foodAllowanceOnBasisOfOutTime,
    this.foodAllowanceCompleteHours,
    this.minimumWorkingMinutes,
    this.workingTimeAmount,
    this.status,
  });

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
    status = json['status'];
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
    data['status'] = this.status;
    return data;
  }
}
