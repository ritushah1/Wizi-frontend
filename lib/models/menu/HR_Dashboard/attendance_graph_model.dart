class AttendanceGraphModel {
  int? status;
  String? message;
  List<String>? label;
  List<Data>? data;

  AttendanceGraphModel({this.status, this.message, this.label, this.data});

  AttendanceGraphModel.fromJson(Map<String, dynamic> json) {
    status = json['status'];
    message = json['message'];
    label = (json['label'] as List?)?.cast<String>(); // Check for null before casting
    if (json['data'] != null) {
      data = <Data>[];
      json['data'].forEach((v) {
        data!.add(Data.fromJson(v));
      });
    }
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = Map<String, dynamic>();
    data['status'] = status;
    data['message'] = message;
    data['label'] = label;
    if (this.data != null) {
      data['data'] = this.data!.map((v) => v.toJson()).toList();
    }
    return data;
  }
}

class Data {
  List<int>? data;
  String? label;

  Data({this.data, this.label});

  Data.fromJson(Map<String, dynamic> json) {
    data = (json['data'] as List?)?.cast<int>(); // Check for null before casting
    label = json['label'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = Map<String, dynamic>();
    data['data'] = this.data;
    data['label'] = this.label;
    return data;
  }
}
