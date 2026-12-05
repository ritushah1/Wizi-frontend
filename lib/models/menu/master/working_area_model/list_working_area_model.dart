class WorkingAreaModel {
  int? status;
  List<Data>? data;
  int? totalcount;

  WorkingAreaModel({this.status, this.data, this.totalcount});

  WorkingAreaModel.fromJson(Map<String, dynamic> json) {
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
  String? workingAreaName;
  int? companyMasterID;
  int? status;
  String? companyMasterCompanyName;
  bool isSelected = false;

  Data(
      {this.id,
      this.workingAreaName,
      this.companyMasterID,
      this.status,
      this.companyMasterCompanyName});

  Data.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    workingAreaName = json['workingAreaName'];
    companyMasterID = json['companyMasterID'];
    status = json['status'];
    companyMasterCompanyName = json['companyMaster.companyName'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['id'] = this.id;
    data['workingAreaName'] = this.workingAreaName;
    data['companyMasterID'] = this.companyMasterID;
    data['status'] = this.status;
    data['companyMaster.companyName'] = this.companyMasterCompanyName;
    return data;
  }
}
