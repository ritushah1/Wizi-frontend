class MasterShiftModel {
  int? status;
  List<Data>? data;
  int? totalcount;

  MasterShiftModel({this.status, this.data, this.totalcount});

  MasterShiftModel.fromJson(Map<String, dynamic> json) {
    status = json['status'];
    if (json['data'] != null) {
      data = <Data>[];
      json['data'].forEach((v) {
        data!.add(Data.fromJson(v));
      });
    }
    totalcount = json['totalcount'];
  }
}

class Data {
  int? shiftID;
  String? shiftName;
  String? shiftCode;
  String? shiftDesc;
  int? companyMasterID;
  int? status;
  CompanyMaster? companyMaster;
  List<WorkerType>? workerType;

  Data(
      {this.shiftID,
      this.shiftName,
      this.shiftCode,
      this.shiftDesc,
      this.status,
      this.companyMasterID,
      this.companyMaster,
      this.workerType});

  Data.fromJson(Map<String, dynamic> json) {
    shiftID = json['shiftID'];
    shiftName = json['shiftName'];
    shiftCode = json['shiftCode'];
    shiftDesc = json['shiftDesc'];
    status = json['status'];
    companyMasterID = json['companyMasterID'];
    companyMaster = json['companyMaster'] != null ? new CompanyMaster.fromJson(json['companyMaster']) : null;
    if (json['workerType'] != null) {
      workerType = <WorkerType>[];
      json['workerType'].forEach((v) {
        workerType!.add(WorkerType.fromJson(v));
      });
    }
  }
}

class CompanyMaster {
  int? companyMasterID;
  String? companyName;

  CompanyMaster({
    this.companyMasterID,
    this.companyName,
  });

  CompanyMaster.fromJson(Map<String, dynamic> json) {
    companyMasterID = json['companyMasterID'];
    companyName = json['companyName'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['companyMasterID'] = this.companyMasterID;
    data['companyName'] = this.companyName;

    return data;
  }
}

class WorkerType {
  String? workerType;

  WorkerType({this.workerType});

  WorkerType.fromJson(Map<String, dynamic> json) {
    workerType = json['workerType'];
  }
}
