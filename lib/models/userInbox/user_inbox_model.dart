class UserInboxModel {
  int? status;
  List<Data>? data;
  int? totalcount;

  UserInboxModel({this.status, this.data, this.totalcount});

  UserInboxModel.fromJson(Map<String, dynamic> json) {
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
  String? id;
  String? activityTable;
  String? activityTablePK;
  String? message;
  String? createdAt;
  String? updatedAt;
  int? assignedTo;
  int? assignedBy;

  Data(
      {this.id,
      this.activityTable,
      this.activityTablePK,
      this.message,
      this.createdAt,
      this.updatedAt,
      this.assignedTo,
      this.assignedBy});

  Data.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    activityTable = json['activityTable'];
    activityTablePK = json['activityTablePK'];
    message = json['message'];
    createdAt = json['createdAt'];
    updatedAt = json['updatedAt'];
    assignedTo = json['assignedTo'];
    assignedBy = json['assignedBy'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['id'] = this.id;
    data['activityTable'] = this.activityTable;
    data['activityTablePK'] = this.activityTablePK;
    data['message'] = this.message;
    data['createdAt'] = this.createdAt;
    data['updatedAt'] = this.updatedAt;
    data['assignedTo'] = this.assignedTo;
    data['assignedBy'] = this.assignedBy;
    return data;
  }
}
