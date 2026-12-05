class ChildMenuPermissionModel {
  int? status;
  String? message;
  List<Data>? data;

  ChildMenuPermissionModel({this.status, this.message, this.data});

  ChildMenuPermissionModel.fromJson(Map<String, dynamic> json) {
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
  List<OperationId>? operationId;
  List<OperationName>? operationName;

  Data({this.formId, this.formName, this.operationId, this.operationName});

  Data.fromJson(Map<String, dynamic> json) {
    formId = json['formId'];
    formName = json['formName'];
    if (json['operationId'] != null) {
      operationId = <OperationId>[];
      json['operationId'].forEach((v) {
        operationId!.add(new OperationId.fromJson(v));
      });
    }
    if (json['operationName'] != null) {
      operationName = <OperationName>[];
      json['operationName'].forEach((v) {
        operationName!.add(new OperationName.fromJson(v));
      });
    }
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['formId'] = this.formId;
    data['formName'] = this.formName;
    if (this.operationId != null) {
      data['operationId'] = this.operationId!.map((v) => v.toJson()).toList();
    }
    if (this.operationName != null) {
      data['operationName'] = this.operationName!.map((v) => v.toJson()).toList();
    }
    return data;
  }
}

class OperationId {
  int? operationId;

  OperationId({this.operationId});

  OperationId.fromJson(Map<String, dynamic> json) {
    operationId = json['operationId'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['operationId'] = this.operationId;
    return data;
  }
}

class OperationName {
  String? operationName;

  OperationName({this.operationName});

  OperationName.fromJson(Map<String, dynamic> json) {
    operationName = json['operationName'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['operationName'] = this.operationName;
    return data;
  }
}
