class ViewShiftModel {
  int? status;
  Data? data;

  ViewShiftModel({this.status, this.data});

  ViewShiftModel.fromJson(Map<String, dynamic> json) {
    status = json['status'];
    data = json['data'] != null ? new Data.fromJson(json['data']) : null;
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['status'] = this.status;
    if (this.data != null) {
      data['data'] = this.data!.toJson();
    }
    return data;
  }
}

class Data {
  int? shiftID;
  String? shiftName;
  String? shiftCode;
  String? shiftDesc;
  int? status;
  String? createBy;
  String? updateBy;
  List<ShiftTime>? shiftTime;

  Data(
      {this.shiftID,
      this.shiftName,
      this.shiftCode,
      this.shiftDesc,
      this.status,
      this.createBy,
      this.updateBy,
      this.shiftTime});

  Data.fromJson(Map<String, dynamic> json) {
    shiftID = json['shiftID'] == null ? '' : json['shiftID'];
    shiftName = json['shiftName'];
    shiftCode = json['shiftCode'];
    shiftDesc = json['shiftDesc'];
    status = json['status'];
    createBy = json['createBy'];
    updateBy = json['updateBy'];
    if (json['shiftTime'] != null) {
      shiftTime = <ShiftTime>[];
      json['shiftTime'].forEach((v) {
        shiftTime!.add(new ShiftTime.fromJson(v));
      });
    }
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['shiftID'] = this.shiftID;
    data['shiftName'] = this.shiftName;
    data['shiftCode'] = this.shiftCode;
    data['shiftDesc'] = this.shiftDesc;
    data['status'] = this.status;
    data['createBy'] = this.createBy;
    data['updateBy'] = this.updateBy;
    if (this.shiftTime != null) {
      data['shiftTime'] = this.shiftTime!.map((v) => v.toJson()).toList();
    }
    return data;
  }
}

class ShiftTime {
  int? shiftTimeID;
  int? shiftID;
  String? day;
  String? statTime;
  String? firsthalfendtime;
  String? secondhalfstarttime;
  String? endtime;
  dynamic totalhours;
  String? createdAt;
  String? updatedAt;

  ShiftTime(
      {this.shiftTimeID,
      this.shiftID,
      this.day,
      this.statTime,
      this.firsthalfendtime,
      this.secondhalfstarttime,
      this.endtime,
      this.totalhours,
      this.createdAt,
      this.updatedAt});

  ShiftTime.fromJson(Map<String, dynamic> json) {
    shiftTimeID = json['shiftTimeID'];
    shiftID = json['shiftID'];
    day = json['day'];
    statTime = json['statTime'];
    firsthalfendtime = json['firsthalfendtime'];
    secondhalfstarttime = json['secondhalfstarttime'];
    endtime = json['endtime'];
    totalhours = json['totalhours'];
    createdAt = json['createdAt'];
    updatedAt = json['updatedAt'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['shiftTimeID'] = this.shiftTimeID;
    data['shiftID'] = this.shiftID;
    data['day'] = this.day;
    data['statTime'] = this.statTime;
    data['firsthalfendtime'] = this.firsthalfendtime;
    data['secondhalfstarttime'] = this.secondhalfstarttime;
    data['endtime'] = this.endtime;
    data['totalhours'] = this.totalhours;
    data['createdAt'] = this.createdAt;
    data['updatedAt'] = this.updatedAt;
    return data;
  }
}
