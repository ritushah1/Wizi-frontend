class EmpFoodAllowancePolicyModel {
  int? status;
  List<Data>? data;

  EmpFoodAllowancePolicyModel({this.status, this.data});

  EmpFoodAllowancePolicyModel.fromJson(Map<String, dynamic> json) {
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
  String? startDate;
  String? endDate;
  int? foodAllowancePolicyId;
  String? foodAllowancePolicyFoodAllowancePolicyName;
  String? foodAllowancePolicyStatus;
  String? createdAt;
  String? updatedAt;
  String? createdByUserDetailsDisplayName;
  String? foodAllowancePolicyCreatedAt;
  String? foodAllowancePolicyUpdatedAt;
  String? foodAllowancePolicyCreatedByUserDetailsDisplayName;
  String? foodAllowancePolicyUpdatedByUserDetailsDisplayName;

  Data(
      {this.id,
      this.startDate,
      this.endDate,
      this.createdAt,
      this.updatedAt,
      this.createdByUserDetailsDisplayName,
      this.foodAllowancePolicyId,
      this.foodAllowancePolicyFoodAllowancePolicyName,
      this.foodAllowancePolicyCreatedAt,
      this.foodAllowancePolicyUpdatedAt,
      this.foodAllowancePolicyCreatedByUserDetailsDisplayName,
      this.foodAllowancePolicyUpdatedByUserDetailsDisplayName,
      this.foodAllowancePolicyStatus});

  Data.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    startDate = json['startDate'];
    endDate = json['endDate'];
    createdAt = json['createdAt'];
    updatedAt = json['updatedAt'];
    createdByUserDetailsDisplayName = json['createdByUserDetails.displayName'];
    foodAllowancePolicyId = json['foodAllowancePolicy.id'];
    foodAllowancePolicyFoodAllowancePolicyName =
        json['foodAllowancePolicy.foodAllowancePolicyName'];
    foodAllowancePolicyCreatedByUserDetailsDisplayName =
        json['foodAllowancePolicy.createdByUserDetails.displayName'];
    foodAllowancePolicyUpdatedByUserDetailsDisplayName =
        json['foodAllowancePolicy.updatedByUserDetails.displayName'];
    foodAllowancePolicyStatus = json['foodAllowancePolicyStatus'];
    foodAllowancePolicyCreatedAt = json['foodAllowancePolicy.createdAt'];
    foodAllowancePolicyUpdatedAt = json['foodAllowancePolicy.updatedAt'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['id'] = this.id;
    data['startDate'] = this.startDate;
    data['endDate'] = this.endDate;
    data['foodAllowancePolicy.id'] = this.foodAllowancePolicyId;
    data['foodAllowancePolicy.foodAllowancePolicyName'] =
        this.foodAllowancePolicyFoodAllowancePolicyName;
    data['foodAllowancePolicyStatus'] = this.foodAllowancePolicyStatus;
    return data;
  }
}
