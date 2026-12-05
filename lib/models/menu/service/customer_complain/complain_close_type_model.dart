class ComplainCloseTypeModel {
  int? status;
  String? message;
  List<ComplainCloseTypeData>? data;

  ComplainCloseTypeModel({this.status, this.message, this.data});

  ComplainCloseTypeModel.fromJson(Map<String, dynamic> json) {
    status = json['status'];
    message = json['message'];
    if (json['data'] != null) {
      data = <ComplainCloseTypeData>[];
      json['data'].forEach((v) {
        data!.add(ComplainCloseTypeData.fromJson(v));
      });
    }
  }
}

class ComplainCloseTypeData {
  int? complainTypeId;
  String? typeName;
  String? description;
  bool? textFieldVisible;

  ComplainCloseTypeData({
    this.complainTypeId,
    this.typeName,
    this.description,
    this.textFieldVisible,
  });

  ComplainCloseTypeData.fromJson(Map<String, dynamic> json) {
    complainTypeId = json['complainTypeId'];
    typeName = json['typeName'];
    description = json['description'];
    textFieldVisible = json['textFieldVisible'];
  }
}
