class MainMenuPermissionModel {
  int? status;
  String? message;
  List<Data>? data;

  MainMenuPermissionModel({this.status, this.message, this.data});

  MainMenuPermissionModel.fromJson(Map<String, dynamic> json) {
    status = json['status'];
    message = json['message'];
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
    data['message'] = this.message;
    if (this.data != null) {
      data['data'] = this.data!.map((v) => v.toJson()).toList();
    }
    return data;
  }
}

class Data {
  int? formId;
  String? formName;
  int? operationId;
  String? operationName;

  Data({this.formId, this.formName, this.operationId, this.operationName});

  Data.fromJson(Map<String, dynamic> json) {
    formId = json['formId'];
    formName = json['formName'];
    operationId = json['operationId'];
    operationName = json['operationName'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['formId'] = this.formId;
    data['formName'] = this.formName;
    data['operationId'] = this.operationId;
    data['operationName'] = this.operationName;
    return data;
  }
}
