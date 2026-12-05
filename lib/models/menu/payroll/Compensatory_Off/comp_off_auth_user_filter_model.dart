class CompOffAuthUserModel {
  int? status;
  List<Data>? data;

  CompOffAuthUserModel({this.status, this.data});

  CompOffAuthUserModel.fromJson(Map<String, dynamic> json) {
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
  String? userName;
  String? number;
  bool isSelected = false;

  Data({this.userMasterID, this.userName, this.number});

  Data.fromJson(Map<String, dynamic> json) {
    userMasterID = json['userMasterID'];
    userName = json['userName'];
    number = json['Number'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['userMasterID'] = this.userMasterID;
    data['userName'] = this.userName;
    data['Number'] = this.number;
    return data;
  }
}
