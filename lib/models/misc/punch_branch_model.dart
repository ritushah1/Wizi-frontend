class PunchBranchModel {
  int? status;
  List<Data>? data;

  PunchBranchModel({this.status, this.data});

  PunchBranchModel.fromJson(Map<String, dynamic> json) {
    status = json['status'];
    if (json['data'] != null) {
      data = <Data>[];
      json['data'].forEach((v) {
        data!.add(Data.fromJson(v));
      });
    }
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['status'] = status;
    if (this.data != null) {
      data['data'] = this.data!.map((v) => v.toJson()).toList();
    }
    return data;
  }
}

class Data {
  String? latitude;
  String? longitude;
  String? radius;
  int? companyMasterID;

  Data({this.latitude, this.longitude, this.radius, this.companyMasterID});

  Data.fromJson(Map<String, dynamic> json) {
    latitude = json['latitude'];
    longitude = json['longitude'];
    radius = json['radius'];
    companyMasterID = json['companyMasterID'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['latitude'] = latitude;
    data['longitude'] = longitude;
    data['radius'] = radius;
    data['companyMasterID'] = companyMasterID;
    return data;
  }
}
