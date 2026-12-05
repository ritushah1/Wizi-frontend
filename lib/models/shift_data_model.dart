class ShiftDataModel {
  int? status;
  List<Data>? data;

  ShiftDataModel({this.status, this.data});

  ShiftDataModel.fromJson(Map<String, dynamic> json) {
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
  int? shiftID;
  String? shiftName;

  Data({
    this.shiftID,
    this.shiftName,
  });

  Data.fromJson(Map<String, dynamic> json) {
    shiftID = json['shiftID'];
    shiftName = json['shiftName'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['shiftID'] = this.shiftID;
    data['shiftName'] = this.shiftName;

    return data;
  }
}
