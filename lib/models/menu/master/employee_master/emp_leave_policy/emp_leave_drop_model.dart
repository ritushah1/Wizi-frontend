class EmpLeavePolicyDropModel {
  int? status;
  List<Data>? data;

  EmpLeavePolicyDropModel({this.status, this.data});

  EmpLeavePolicyDropModel.fromJson(Map<String, dynamic> json) {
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
  String? leavePolicyName;
  bool? isSelected;

  Data({
    this.id,
    this.leavePolicyName,
    this.isSelected
  });

  Data.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    leavePolicyName = json['leavePolicyName'];
    isSelected = false;
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['id'] = this.id;
    data['leavePolicyName'] = this.leavePolicyName;
    return data;
  }
}
