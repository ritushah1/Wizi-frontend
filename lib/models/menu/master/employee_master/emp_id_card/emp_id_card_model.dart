class EmpIdCardModel {
  String? message;
  String? jpegBase64Path;
  String? data;
  int? status;
  int? totalcount;

  EmpIdCardModel({this.message, this.jpegBase64Path, this.data, this.status, this.totalcount});

  EmpIdCardModel.fromJson(Map<String, dynamic> json) {
    message = json['message'];
    jpegBase64Path = json['jpegBase64Path'];
    data = json['data'];
    status = json['status'];
    totalcount = json['totalcount'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['message'] = this.message;
    data['jpegBase64Path'] = this.jpegBase64Path;
    data['data'] = this.data;
    data['status'] = this.status;
    data['totalcount'] = this.totalcount;
    return data;
  }
}
