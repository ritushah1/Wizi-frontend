import 'package:hrms/base/common_methods.dart';

class RoleListModel {
  int? status;
  List<Data>? data;
  List<int>? ids;

  RoleListModel({this.status, this.data, this.ids});

  RoleListModel.fromJson(Map<String, dynamic> json) {
    status = json['status'];
    if (json['data'] != null) {
      data = <Data>[];
      json['data'].forEach((v) {
        data!.add(Data.fromJson(v));
      });
    }
    ids = json['ids']?.cast<int>();
  }
}

class Data {
  bool formSelected = false;
  int? formMasterID;
  String? formName;
  String? description;
  List<String>? operation;
  bool? defaultRight;
  String? icon;
  String? path;
  int? status;
  String? menuName;
  bool? isWorkerTypeBased;
  String? createdAt;
  String? updatedAt;
  List<ParentFormMasterID>? parentFormMasterID;

  Data(
      {this.formMasterID,
      this.formName,
      this.description,
      this.operation,
      this.defaultRight,
      this.icon,
      this.path,
      this.status,
      this.menuName,
      this.isWorkerTypeBased,
      this.createdAt,
      this.updatedAt,
      this.parentFormMasterID});

  Data.fromJson(Map<String, dynamic> json) {
    formMasterID = json['formMasterID'];
    formName = json['formName'];
    description = json['description'];
    operation = json['operation']?.cast<String>();
    defaultRight = json['defaultRight'];
    icon = json['icon'];
    path = json['path'];
    status = json['status'];
    menuName = json['menuName'];
    isWorkerTypeBased = json['isWorkerTypeBased'];
    createdAt = json['createdAt'];
    updatedAt = json['updatedAt'];
    if (json['children'] != null) {
      parentFormMasterID = <ParentFormMasterID>[];
      json['children'].forEach((v) {
        parentFormMasterID!.add(ParentFormMasterID.fromJson(v));
      });
    }
  }
}

class ParentFormMasterID {
  bool formSelected = false;
  bool workerTypeSelected = false;
  List<WorkerType> selectedWorkers = [];
  int? formMasterID;
  String? formName;
  String? description;
  List<Operation>? operation;
  bool? defaultRight;
  String? icon;
  String? path;
  int? status;
  String? menuName;
  bool? isWorkerTypeBased;
  String? createdAt;
  String? updatedAt;
  int? parentFormMasterID;

  ParentFormMasterID(
      {this.formMasterID,
      this.formName,
      this.description,
      this.operation,
      this.defaultRight,
      this.icon,
      this.path,
      this.status,
      this.menuName,
      this.isWorkerTypeBased,
      this.createdAt,
      this.updatedAt,
      this.parentFormMasterID});

  ParentFormMasterID.fromJson(Map<String, dynamic> json) {
    formMasterID = json['formMasterID'];
    formName = json['formName'];
    description = json['description'];
    if (json['operation'] != null) {
      operation = <Operation>[];
      json['operation'].forEach((v) {
        operation!.add(Operation.fromJson(v));
      });
    }
    defaultRight = json['defaultRight'];
    icon = json['icon'];
    path = json['path'];
    status = json['status'];
    menuName = json['menuName'];
    isWorkerTypeBased = json['isWorkerTypeBased'];
    createdAt = json['createdAt'];
    updatedAt = json['updatedAt'];
    parentFormMasterID = json['parentFormMasterID'];
  }
}

class Operation {
  bool formSelected = false;
  int? operationID;
  String? operationName;

  Operation({this.operationID, this.operationName});

  Operation.fromJson(Map<String, dynamic> json) {
    operationID = json['operationID'];
    operationName = json['operationName'];
  }
}
