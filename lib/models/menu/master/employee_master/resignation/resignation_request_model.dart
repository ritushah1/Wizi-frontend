class ResignationReasonsModel {
  int? status;
  List<Data>? data;
  int? totalcount;

  ResignationReasonsModel({this.status, this.data, this.totalcount});

  ResignationReasonsModel.fromJson(Map<String, dynamic> json) {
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
  String? resigantionReasonID;
  String? reason;
  int? createBy;
  int? updateBy;
  String? createdAt;
  String? updatedAt;

  Data(
      {this.resigantionReasonID,
        this.reason,
        this.createBy,
        this.updateBy,
        this.createdAt,
        this.updatedAt,});

  Data.fromJson(Map<String, dynamic> json) {
    resigantionReasonID = json['resigantionReasonID'];
    reason = json['reason'];
    createBy = json['createBy'];
    updateBy = json['updateBy'];
    createdAt = json['createdAt'];
    updatedAt = json['updatedAt'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['resigantionReasonID'] = this.resigantionReasonID;
    data['reason'] = this.reason;
    data['createBy'] = this.createBy;
    data['updateBy'] = this.updateBy;
    data['createdAt'] = this.createdAt;
    data['updatedAt'] = this.updatedAt;
    return data;
  }
}
