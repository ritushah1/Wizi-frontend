class DivisionDropListModel {
  int? status;
  List<DivisionData>? data;

  DivisionDropListModel({this.status, this.data});

  DivisionDropListModel.fromJson(Map<String, dynamic> json) {
    status = json['status'];
    if (json['data'] != null) {
      data = <DivisionData>[];
      json['data'].forEach((v) {
        data!.add(new DivisionData.fromJson(v));
      });
    }
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['status'] = this.status;
    return data;
  }
}

class DivisionData {
  int? id;
  String? divisionName;
  int? companyMasterID;
  int? status;

  DivisionData({
    this.id,
    this.divisionName,
    this.companyMasterID,
    this.status,
  });

  DivisionData.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    divisionName = json['divisionName'];
    companyMasterID = json['companyMasterID'];
    status = json['status'];
  }
}
