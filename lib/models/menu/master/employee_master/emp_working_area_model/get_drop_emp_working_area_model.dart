class GetEmpWorkingAreaModel {
  int? status;
  List<EmpWorkingAreaData>? data;

  GetEmpWorkingAreaModel({this.status, this.data});

  GetEmpWorkingAreaModel.fromJson(Map<String, dynamic> json) {
    status = json['status'];
    if (json['data'] != null) {
      data = <EmpWorkingAreaData>[];
      json['data'].forEach((v) {
        data!.add(new EmpWorkingAreaData.fromJson(v));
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

class EmpWorkingAreaData {
  int? id;
  String? workingAreaName;
  int? companyMasterID;
  int? status;

  EmpWorkingAreaData({
    this.id,
    this.workingAreaName,
    this.companyMasterID,
    this.status,
  });

  EmpWorkingAreaData.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    workingAreaName = json['workingAreaName'];
    companyMasterID = json['companyMasterID'];
    status = json['status'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['id'] = this.id;
    data['workingAreaName'] = this.workingAreaName;
    data['companyMasterID'] = this.companyMasterID;
    data['status'] = this.status;
    return data;
  }
}
