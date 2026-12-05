class ComplainTypeModel {
  int? status;
  String? message;
  List<Data>? data;

  ComplainTypeModel({this.status, this.message, this.data});

  ComplainTypeModel.fromJson(Map<String, dynamic> json) {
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
  String? complainTypeId;
  String? complainType;

  Data({this.complainTypeId, this.complainType});

  Data.fromJson(Map<String, dynamic> json) {
    complainTypeId = json['complainTypeId'];
    complainType = json['complainType'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['complainTypeId'] = this.complainTypeId;
    data['complainType'] = this.complainType;
    return data;
  }
}
