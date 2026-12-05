class PolicyDoumentModel {
  int? status;
  int? totalcount;
  List<Data>? data;

  PolicyDoumentModel({this.status, this.totalcount, this.data});

  PolicyDoumentModel.fromJson(Map<String, dynamic> json) {
    status = json['status'];
    totalcount = json['totalcount'];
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
    data['totalcount'] = this.totalcount;
    if (this.data != null) {
      data['data'] = this.data!.map((v) => v.toJson()).toList();
    }
    return data;
  }
}

class Data {
  String? name;
  String? document;
  String? description;

  Data({
    this.name,
    this.description,
    this.document,
  });

  Data.fromJson(Map<String, dynamic> json) {
    name = json['name'];
    description = json['description'];
    document = json['document'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();

    data['name'] = this.name;
    data['description'] = this.description;
    data['document'] = this.document;

    return data;
  }
}
