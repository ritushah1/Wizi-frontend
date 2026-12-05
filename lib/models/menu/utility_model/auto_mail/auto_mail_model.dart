class AutoMailModel {
  int? status;
  List<Data>? data;
  int? totalcount;

  AutoMailModel({this.status, this.data, this.totalcount});

  AutoMailModel.fromJson(Map<String, dynamic> json) {
    status = json['status'];
    if (json['data'] != null) {
      data = <Data>[];
      json['data'].forEach((v) {
        data!.add(Data.fromJson(v));
      });
    }
    totalcount = json['totalcount'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['status'] = status;
    if (this.data != null) {
      data['data'] = this.data!.map((v) => v.toJson()).toList();
    }
    data['totalcount'] = totalcount;
    return data;
  }
}

class Data {
  int? id;
  String? mailType;
  String? mailMode;
  String? time;
  String? day;
  int? status;
  int? companyMasterID;
  String? companyMasterCompanyName;

  Data(
      {this.id,
      this.mailType,
      this.mailMode,
      this.time,
      this.day,
      this.status,
      this.companyMasterID,
      this.companyMasterCompanyName});

  Data.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    mailType = json['mailType'];
    mailMode = json['mailMode'];
    time = json['time'];
    day = json['day'];
    status = json['status'];
    companyMasterID = json['companyMasterID'];
    companyMasterCompanyName = json['companyMaster.companyName'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['id'] = id;
    data['mailType'] = mailType;
    data['mailMode'] = mailMode;
    data['time'] = time;
    data['day'] = day;
    data['status'] = status;
    data['companyMasterID'] = companyMasterID;
    data['companyMaster.companyName'] = companyMasterCompanyName;
    return data;
  }
}
