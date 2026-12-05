class DivisionListModel {
  int? status;
  List<Data>? data;
  int? totalcount;

  DivisionListModel({this.status, this.data, this.totalcount});

  DivisionListModel.fromJson(Map<String, dynamic> json) {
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
    data['totalcount'] = this.totalcount;
    return data;
  }
}

class Data {
  int? id;
  String? divisionName;
  int? companyMasterID;
  int? status;
  int? createBy;
  int? updateBy;
  String? createByIp;
  String? createdAt;
  String? updatedAt;
  String? companyMasterCompanyName;
  bool isSelected = false;


  Data(
      {this.id,
      this.divisionName,
      this.companyMasterID,
      this.status,
      this.createBy,
      this.updateBy,
      this.createByIp,
      this.createdAt,
      this.updatedAt,

      this.companyMasterCompanyName});

  Data.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    divisionName = json['divisionName'];
    companyMasterID = json['companyMasterID'];
    status = json['status'];
    createBy = json['createBy'];
    updateBy = json['updateBy'];
    createByIp = json['createByIp'];
    createdAt = json['createdAt'];
    updatedAt = json['updatedAt'];
    companyMasterCompanyName = json['companyMaster.companyName'];
  }
}
