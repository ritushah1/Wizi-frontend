class MasterMenuPermissionModel {
  int? status;
  String? message;
  List<String>? master;
  List<MasterMenuData>? data;

  MasterMenuPermissionModel({
    this.status,
    this.message,
    this.master,
    this.data,
  });

  MasterMenuPermissionModel.fromJson(Map<String, dynamic> json) {
    status = json['status'];
    message = json['message'];
    master = json['master'] != null ? json['master']?.cast<String>() : [];
    if (json['data'] != null) {
      data = <MasterMenuData>[];
      json['data'].forEach((v) {
        data!.add(new MasterMenuData.fromJson(v));
      });
    }
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['status'] = this.status;
    data['message'] = this.message;
    data['master'] = this.master;
    if (this.data != null) {
      data['data'] = this.data!.map((v) => v.toJson()).toList();
    }
    return data;
  }
}

class MasterMenuData {
  String? formName;
  List<String>? operationName;

  MasterMenuData({this.formName, this.operationName});

  MasterMenuData.fromJson(Map<String, dynamic> json) {
    formName = json['formName'];
    operationName = json['operationName']?.cast<String>();
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['formName'] = this.formName;
    data['operationName'] = this.operationName;
    return data;
  }
}
