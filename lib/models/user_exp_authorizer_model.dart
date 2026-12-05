class UserExpAuthorizerModel {
  int? status;
  List<Data>? data;

  UserExpAuthorizerModel({this.status, this.data});

  UserExpAuthorizerModel.fromJson(Map<String, dynamic> json) {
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
  bool isSelected = false;
  String? displayNameWithNumber;
  int? userMasterID;
  String? displayName;
  String? userNumber;

  Data({this.displayNameWithNumber, this.userMasterID, this.displayName, this.userNumber});

  Data.fromJson(Map<String, dynamic> json) {
    displayNameWithNumber = json['displayNameWithNumber'];
    userMasterID = json['userMasterID'];
    displayName = json['displayName'];
    userNumber = json['userNumber'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['displayNameWithNumber'] = displayNameWithNumber;
    data['userMasterID'] = userMasterID;
    data['displayName'] = displayName;
    data['userNumber'] = userNumber;
    return data;
  }
}
