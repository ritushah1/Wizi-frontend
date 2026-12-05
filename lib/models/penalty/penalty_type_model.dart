class PenaltyTypeModel {
  int? status;
  List<Data>? data;

  PenaltyTypeModel({this.status, this.data});

  PenaltyTypeModel.fromJson(Map<String, dynamic> json) {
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
  int? penaltyID;
  String? penaltyName;
  dynamic penaltyAmount;
  bool? deductionFromSalary;
  int? status;

  Data({
    this.penaltyID,
    this.penaltyName,
    this.penaltyAmount,
    this.deductionFromSalary,
    this.status,
  });

  Data.fromJson(Map<String, dynamic> json) {
    penaltyID = json['penaltyID'];
    penaltyName = json['penaltyName'];
    penaltyAmount = json['penaltyAmount'];
    deductionFromSalary = json['deductionFromSalary'];
    status = json['status'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['penaltyID'] = this.penaltyID;
    data['penaltyName'] = this.penaltyName;
    data['penaltyAmount'] = this.penaltyAmount;
    data['deductionFromSalary'] = this.deductionFromSalary;
    data['status'] = this.status;
    return data;
  }
}
