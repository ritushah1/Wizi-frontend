class DesignationResponsibilityModel {
  int? status;
  List<ResponsibilityData>? data;

  DesignationResponsibilityModel({this.status, this.data});

  DesignationResponsibilityModel.fromJson(Map<String, dynamic> json) {
    status = json['status'];
    if (json['data'] != null) {
      data = <ResponsibilityData>[];
      json['data'].forEach((v) {
        data!.add(ResponsibilityData.fromJson(v));
      });
    }
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['status'] = this.status;
    if (this.data != null) {
      data['data'] = this.data!.map((v) => v.toJson()).toList();
    }
    return data;
  }
}

class ResponsibilityData {
  int? id;
  int? designationId;
  String? responsibilityName;
  String? createBy;
  List<DRDData>? drd;

  ResponsibilityData({
    this.id,
    this.designationId,
    this.responsibilityName,
    this.createBy,
    this.drd,
  });

  ResponsibilityData.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    designationId = json['designationId'];
    responsibilityName = json['responsibilityName'];
    createBy = json['createBy']?.toString();
    if (json['DRD'] != null) {
      drd = <DRDData>[];
      json['DRD'].forEach((v) {
        drd!.add(DRDData.fromJson(v));
      });
    }
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['id'] = this.id;
    data['designationId'] = this.designationId;
    data['responsibilityName'] = this.responsibilityName;
    data['createBy'] = this.createBy;
    if (this.drd != null) {
      data['DRD'] = this.drd!.map((v) => v.toJson()).toList();
    }
    return data;
  }
}

class DRDData {
  int? id;
  String? responsibilityDescription;
  int? desigRespoID;
  String? createBy;

  DRDData({
    this.id,
    this.responsibilityDescription,
    this.desigRespoID,
    this.createBy,
  });

  DRDData.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    responsibilityDescription = json['responsibilityDescription'];
    desigRespoID = json['desigRespoID'];
    createBy = json['createBy']?.toString();
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['id'] = this.id;
    data['responsibilityDescription'] = this.responsibilityDescription;
    data['desigRespoID'] = this.desigRespoID;
    data['createBy'] = this.createBy;
    return data;
  }
}
