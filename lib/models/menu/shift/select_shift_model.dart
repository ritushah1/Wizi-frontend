class SelectShiftModel {
  int? status;
  List<ShiftData>? data;
  int? totalcount;

  SelectShiftModel({this.status, this.data, this.totalcount});

  SelectShiftModel.fromJson(Map<String, dynamic> json) {
    status = json['status'];
    if (json['data'] != null) {
      data = <ShiftData>[];
      json['data'].forEach((v) {
        data!.add(new ShiftData.fromJson(v));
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

class ShiftData {
  int? shiftID;
  String? shiftName;
  int? companyMasterID;
  bool? isSelected;

  ShiftData({this.shiftID, this.shiftName, this.companyMasterID, this.isSelected});

  ShiftData.fromJson(Map<String, dynamic> json) {
    shiftID = json['shiftID'];
    shiftName = json['shiftName'];
    companyMasterID = json['companyMasterID'];
    isSelected = false;
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['shiftID'] = this.shiftID;
    data['shiftName'] = this.shiftName;
    data['companyMasterID'] = this.companyMasterID;
    return data;
  }
}
