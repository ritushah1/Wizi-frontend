class AuthListModel {
  int? status;
  List<Data>? data;

  AuthListModel({this.status, this.data});

  AuthListModel.fromJson(Map<String, dynamic> json) {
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
  String? name;
  int? count;
  int? authorizationMasterID;

  Data({this.name, this.count, this.authorizationMasterID});

  Data.fromJson(Map<String, dynamic> json) {
    name = json['name'];
    count = json['count'];
    authorizationMasterID = json['authorizationMasterID'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['name'] = this.name;
    data['count'] = this.count;
    data['AuthorizedByUserMasterId'] = this.authorizationMasterID;
    return data;
  }
}
