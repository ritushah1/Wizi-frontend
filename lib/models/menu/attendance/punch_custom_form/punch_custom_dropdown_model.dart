class PunchInOutCustomizeDropdownModel {
  int? status;
  List<PunchInOutCustomizeDropdownData>? data;
  String? message;

  PunchInOutCustomizeDropdownModel({this.status, this.data, this.message});

  PunchInOutCustomizeDropdownModel.fromJson(Map<String, dynamic> json) {
    status = json['status'];
    if (json['data'] != null) {
      data = <PunchInOutCustomizeDropdownData>[];
      json['data'].forEach((v) {
        data!.add(PunchInOutCustomizeDropdownData.fromJson(v));
      });
    }
    message = json['message'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['status'] = status;
    if (this.data != null) {
      data['data'] = this.data!.map((v) => v.toJson()).toList();
    }
    data['message'] = message;
    return data;
  }
}

class PunchInOutCustomizeDropdownData {
  String? punchInOutCustomizeFormID;
  String? name;

  PunchInOutCustomizeDropdownData({this.punchInOutCustomizeFormID, this.name});

  PunchInOutCustomizeDropdownData.fromJson(Map<String, dynamic> json) {
    punchInOutCustomizeFormID = json['punchInOutCustomizeFormID']?.toString();
    name = json['name'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['punchInOutCustomizeFormID'] = punchInOutCustomizeFormID;
    data['name'] = name;
    return data;
  }
}
