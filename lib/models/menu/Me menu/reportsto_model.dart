class reportsToModel {
  int? status;
  List<Data>? data;

  reportsToModel({this.status, this.data});

  reportsToModel.fromJson(Map<String, dynamic> json) {
    status = json['status'];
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
    if (this.data != null) {
      data['data'] = this.data!.map((v) => v.toJson()).toList();
    }
    return data;
  }
}

class Data {
  int? userMasterID;
  String? name;
  String? mobile;
  String? photo;

  Data({this.userMasterID, this.name, this.mobile, this.photo});

  Data.fromJson(Map<String, dynamic> json) {
    userMasterID = json['userMasterID'];
    name = json['name'];
    mobile = json['mobile'];
    photo = json['photo'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['userMasterID'] = this.userMasterID;
    data['name'] = this.name;
    data['mobile'] = this.mobile;
    data['photo'] = this.photo;
    return data;
  }
}
