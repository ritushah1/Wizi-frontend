class GetDesignationModel {
  int? status;
  List<Designation>? data;

  GetDesignationModel({this.status, this.data});

  GetDesignationModel.fromJson(Map<String, dynamic> json) {
    status = json['status'];
    if (json['data'] != null) {
      data = <Designation>[];
      json['data'].forEach((v) {
        data!.add(new Designation.fromJson(v));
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

class Designation {
  int? designationId;
  String? designationName;
  bool isSelected = false;

  Designation({
    this.designationId,
    this.designationName,
  });

  Designation.fromJson(Map<String, dynamic> json) {
    designationId = json['designationId'];
    designationName = json['designationName'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['designationId'] = this.designationId;
    data['designationName'] = this.designationName;
    return data;
  }
}
