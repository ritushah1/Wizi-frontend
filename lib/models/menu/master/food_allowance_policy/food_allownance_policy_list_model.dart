class FoodAllowancePolicyListModel {
  int? status;
  List<Data>? data;
  int? totalcount;

  FoodAllowancePolicyListModel({this.status, this.data, this.totalcount});

  FoodAllowancePolicyListModel.fromJson(Map<String, dynamic> json) {
    status = json['status'];
    if (json['data'] != null) {
      data = <Data>[];
      json['data'].forEach((v) {
        data!.add(new Data.fromJson(v));
      });
    }
    totalcount = json['totalcount'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['status'] = this.status;
    if (this.data != null) {
      data['data'] = this.data!.map((v) => v.toJson()).toList();
    }
    data['totalcount'] = this.totalcount;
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
  String? dayShiftOutTime;
  String? nightShiftOutTime;
  dynamic shiftOutTimeAmount;
  int? status;
  int? createBy;
  int? updateBy;
  String? createdAt;
  String? updatedAt;
  String? createdByUserDetailsDisplayName;
  String? companyMasterCompanyName;
  String? updatedByUserDetailsDisplayName;


  Data(
      {this.id,
        this.foodAllowancePolicyName,
        this.companyMasterID,
        this.foodAllowanceType,
        this.foodAllowanceOnBasisOfInTime,
        this.foodAllowanceOnBasisOfOutTime,
        this.dayShiftOutTime,
        this.nightShiftOutTime,
        this.shiftOutTimeAmount,
        this.status,
        this.createBy,
        this.updateBy,
        this.createdAt,
        this.updatedAt,
        this.createdByUserDetailsDisplayName,
        this.updatedByUserDetailsDisplayName,
        this.companyMasterCompanyName});

  Data.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    foodAllowancePolicyName = json['foodAllowancePolicyName'];
    companyMasterID = json['companyMasterID'];
    foodAllowanceType = json['foodAllowanceType'];
    foodAllowanceOnBasisOfInTime = json['foodAllowanceOnBasisOfInTime'];
    foodAllowanceOnBasisOfOutTime = json['foodAllowanceOnBasisOfOutTime'];
    dayShiftOutTime = json['dayShiftOutTime'];
    nightShiftOutTime = json['nightShiftOutTime'];
    shiftOutTimeAmount = json['shiftOutTimeAmount'];
    status = json['status'];
    createBy = json['createBy'];
    updateBy = json['updateBy'];
    createdAt = json['createdAt'];
    updatedAt = json['updatedAt'];
    createdByUserDetailsDisplayName = json['createdByUserDetails.displayName'];
    updatedByUserDetailsDisplayName = json['updatedByUserDetails.displayName'];
    companyMasterCompanyName = json['companyMaster.companyName'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['id'] = this.id;
    data['foodAllowancePolicyName'] = this.foodAllowancePolicyName;
    data['companyMasterID'] = this.companyMasterID;
    data['foodAllowanceType'] = this.foodAllowanceType;
    data['foodAllowanceOnBasisOfInTime'] = this.foodAllowanceOnBasisOfInTime;
    data['foodAllowanceOnBasisOfOutTime'] = this.foodAllowanceOnBasisOfOutTime;
    data['dayShiftOutTime'] = this.dayShiftOutTime;
    data['nightShiftOutTime'] = this.nightShiftOutTime;
    data['shiftOutTimeAmount'] = this.shiftOutTimeAmount;
    data['status'] = this.status;
    data['createBy'] = this.createBy;
    data['updateBy'] = this.updateBy;
    data['createdAt'] = this.createdAt;
    data['updatedAt'] = this.updatedAt;
    data['companyMaster.companyName'] = this.companyMasterCompanyName;
    return data;
  }
}
