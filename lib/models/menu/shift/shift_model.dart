class ShiftModel {
  int? status;
  List<Data>? data;

  ShiftModel({this.status, this.data});

  ShiftModel.fromJson(Map<String, dynamic> json) {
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
  dynamic shiftID;
  var shiftsID;
  String? startDate;
  String? endDate;
  Shift? shift;
  Shift2? shift2;

  Data({this.shiftID, this.shiftsID, this.startDate, this.endDate, this.shift, this.shift2});

  Data.fromJson(Map<String, dynamic> json) {
    shiftID = json['shiftID'];
    shiftsID = json['shiftsID'] != null ? json['shiftsID']?.cast<String>() : null;
    startDate = json['startDate'];
    endDate = json['endDate'];
    shift = json['shift'] != null
        ? json['shiftID'] == null
            ? new Shift.fromJson(json['shift'])
            : null
        : null;
    shift2 = json['shift'] != null
        ? json['shiftID'] != null
            ? new Shift2.fromJson(json['shift'])
            : null
        : null;
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();

    data['shiftID'] = this.shiftID;
    data['shiftsID'] = this.shiftsID;
    data['startDate'] = this.startDate;
    data['endDate'] = this.endDate;
    if (this.shift != null) {
      data['shift'] = this.shift!.toJson();
    }
    return data;
  }
}

class Shift {
  List<String>? shiftName;

  Shift({this.shiftName});

  Shift.fromJson(Map<String, dynamic> json) {
    shiftName = json['shiftName']?.cast<String>();
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['shiftName'] = this.shiftName;
    return data;
  }
}

class Shift2 {
  String? shiftName;

  Shift2({this.shiftName});

  Shift2.fromJson(Map<String, dynamic> json) {
    shiftName = json['shiftName'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['shiftName'] = this.shiftName;
    return data;
  }
}
