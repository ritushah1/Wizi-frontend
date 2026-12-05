class PendingAttendanceModel {
  int? status;
  String? message;
  List<Data>? data;
  int? totalcount;

  PendingAttendanceModel({this.status, this.message, this.data, this.totalcount});

  PendingAttendanceModel.fromJson(Map<String, dynamic> json) {
    status = json['status'];
    message = json['message'];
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
    data['message'] = this.message;
    if (this.data != null) {
      data['data'] = this.data!.map((v) => v.toJson()).toList();
    }
    data['totalcount'] = this.totalcount;
    return data;
  }
}

class Data {
  String? biomatriclogid;
  String? employeeCode;
  String? logdate;
  String? logtime;
  String? logdatetime;
  String? serialnumber;
  String? inOut;
  int? dataUploaded;
  String? image64;
  String? mode;

  Data(
      {this.biomatriclogid,
      this.employeeCode,
      this.logdate,
      this.logtime,
      this.logdatetime,
      this.serialnumber,
      this.inOut,
      this.dataUploaded,
      this.image64,
      this.mode});

  Data.fromJson(Map<String, dynamic> json) {
    biomatriclogid = json['Biomatriclogid'];
    employeeCode = json['EmployeeCode'];
    logdate = json['logdate'];
    logtime = json['logtime'];
    logdatetime = json['logdatetime'];
    serialnumber = json['Serialnumber'];
    inOut = json['InOut'];
    dataUploaded = json['DataUploaded'];
    image64 = json['Image64'];
    mode = json['Mode'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['Biomatriclogid'] = this.biomatriclogid;
    data['EmployeeCode'] = this.employeeCode;
    data['logdate'] = this.logdate;
    data['logtime'] = this.logtime;
    data['logdatetime'] = this.logdatetime;
    data['Serialnumber'] = this.serialnumber;
    data['InOut'] = this.inOut;
    data['DataUploaded'] = this.dataUploaded;
    data['Image64'] = this.image64;
    data['Mode'] = this.mode;
    return data;
  }
}
