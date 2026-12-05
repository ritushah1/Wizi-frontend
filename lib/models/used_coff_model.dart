class UsedCoffModel {
  int? status;
  List<UsedCoffData>? data;

  UsedCoffModel({this.status, this.data});

  UsedCoffModel.fromJson(Map<String, dynamic> json) {
    status = json['status'];
    if (json['data'] != null) {
      data = <UsedCoffData>[];
      json['data'].forEach((v) {
        data!.add(UsedCoffData.fromJson(v));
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

class UsedCoffData {
  String? leaveDate;
  List<CoffData>? coffData;

  UsedCoffData({this.leaveDate, this.coffData});

  UsedCoffData.fromJson(Map<String, dynamic> json) {
    leaveDate = json['leaveDate'];
    if (json['coffData'] != null) {
      coffData = <CoffData>[];
      json['coffData'].forEach((v) {
        coffData!.add(CoffData.fromJson(v));
      });
    }
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['leaveDate'] = leaveDate;
    if (coffData != null) {
      data['coffData'] = coffData!.map((v) => v.toJson()).toList();
    }
    return data;
  }
}

class CoffData {
  num? leaveDays;
  String? coffDate;

  CoffData({this.leaveDays, this.coffDate});

  CoffData.fromJson(Map<String, dynamic> json) {
    leaveDays = json['leaveDays'];
    coffDate = json['coffDate'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['leaveDays'] = leaveDays;
    data['coffDate'] = coffDate;
    return data;
  }
}
