class DesignationModel {
  int? status;
  List<DesignationList>? data;

  DesignationModel({this.status, this.data});

  DesignationModel.fromJson(Map<String, dynamic> json) {
    status = json['status'];
    if (json['data'] != null) {
      data = <DesignationList>[];
      json['data'].forEach((v) {
        data!.add(new DesignationList.fromJson(v));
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

class DesignationList {
  int? designationId;
  String? designationName;
  int? companyMasterID;
  String? jobdescription;

  DesignationList({
    this.designationId,
    this.designationName,
    this.companyMasterID,
    this.jobdescription,
  });

  DesignationList.fromJson(Map<String, dynamic> json) {
    designationId = json['designationId'];
    designationName = json['designationName'];
    companyMasterID = json['companyMasterID'];
    jobdescription = json['jobdescription'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['designationId'] = this.designationId;
    data['designationName'] = this.designationName;
    data['companyMasterID'] = this.companyMasterID;
    data['jobdescription'] = this.jobdescription;

    return data;
  }
}
