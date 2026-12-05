class SalaryFieldsModel {
  int? status;
  List<Data>? data;
  int? totalcount;

  SalaryFieldsModel({this.status, this.data, this.totalcount});

  SalaryFieldsModel.fromJson(Map<String, dynamic> json) {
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
    data['totalcount'] = this.totalcount;
    return data;
  }
}

class Data {
  int? salaryFieldID;
  int? payheadMasterId;
  String? salaryFieldSrNo;
  int? companyMasterID;
  Payheadmaster? payheadmaster;

  Data(
      {this.salaryFieldID,
        this.payheadMasterId,
        this.salaryFieldSrNo,
        this.companyMasterID,
        this.payheadmaster,
      });

  Data.fromJson(Map<String, dynamic> json) {
    salaryFieldID = json['salaryFieldID'];
    payheadMasterId = json['payheadMasterId'];
    salaryFieldSrNo = json['salaryFieldSrNo'];
    companyMasterID = json['companyMasterID'];
    payheadmaster = json['Payheadmaster'] != null
        ? new Payheadmaster.fromJson(json['Payheadmaster'])
        : null;
    }
}


class Payheadmaster {
  String? payheadName;

  Payheadmaster(
      {
        this.payheadName,
      });

  Payheadmaster.fromJson(Map<String, dynamic> json) {

    payheadName = json['payheadName'];
    }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['payheadName'] = this.payheadName;

    return data;
  }
}

