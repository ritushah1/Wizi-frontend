class SkillsModel {
  int? status;
  List<Data>? data;

  SkillsModel({this.status, this.data});

  SkillsModel.fromJson(Map<String, dynamic> json) {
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
  int? userSkillsID;
  String? type;
  String? details;
  int? status;
  int? userMasterID;

  Data({this.userSkillsID, this.type, this.details, this.status, this.userMasterID});

  Data.fromJson(Map<String, dynamic> json) {
    userSkillsID = json['userSkillsID'];
    type = json['type'];
    details = json['details'];
    status = json['status'];
    userMasterID = json['userMasterID'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['userSkillsID'] = this.userSkillsID;
    data['type'] = this.type;
    data['details'] = this.details;
    data['status'] = this.status;
    data['userMasterID'] = this.userMasterID;
    return data;
  }
}
