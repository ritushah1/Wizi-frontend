class AcceptanceDocumentModel {
  int? status;
  int? count;
  List<Data>? data;

  AcceptanceDocumentModel({this.status, this.count, this.data});

  AcceptanceDocumentModel.fromJson(Map<String, dynamic> json) {
    status = json['status'];
    count = json['count'];
    if (json['data'] != null) {
      data = <Data>[];
      json['data'].forEach((v) {
        data!.add(Data.fromJson(v));
      });
    }
  }
}

class Data {
  String? id;
  String? name;
  String? description;
  String? document;
  bool? requireAcceptance;

  Data(
      {this.id,
        this.name,
        this.description,
        this.document,
        this.requireAcceptance});

  Data.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    name = json['name'];
    description = json['description'];
    document = json['document'];
    requireAcceptance = json['requireAcceptance'];
  }
}
