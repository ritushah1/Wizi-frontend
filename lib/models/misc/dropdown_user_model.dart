class DropDownUserModel {
  int? status;
  List<Data>? data;
  int? totalcount;

  DropDownUserModel({this.status, this.data, this.totalcount});

  DropDownUserModel.fromJson(Map<String, dynamic> json) {
    status = json['status'];
    if (json['data'] != null) {
      data = <Data>[];
      json['data'].forEach((v) {
        data!.add(new Data.fromJson(v));
      });
    }
    totalcount = json['totalcount'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['status'] = this.status;
    if (this.data != null) {
      data['data'] = this.data!.map((v) => v.toJson()).toList();
    }
    data['totalcount'] = this.totalcount;
    return data;
  }
}

class Data {
  int? userMasterID;
  bool isSelected = false;
  String? displayNameWithCodeAndNumber;

  Data({this.userMasterID, this.displayNameWithCodeAndNumber});

  Data.fromJson(Map<String, dynamic> json) {
    userMasterID = json['userMasterID'];
    displayNameWithCodeAndNumber = json['displayNameWithCodeAndNumber'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['userMasterID'] = this.userMasterID;
    data['displayNameWithCodeAndNumber'] = this.displayNameWithCodeAndNumber;
    return data;
  }
}
