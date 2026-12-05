class AppointmentLetterListModel {
  int? status;
  List<Data>? data;
  int? totalcount;

  AppointmentLetterListModel({this.status, this.data, this.totalcount});

  AppointmentLetterListModel.fromJson(Map<String, dynamic> json) {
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
    if (this.data != null) {
      data['data'] = this.data!.map((v) => v.toJson()).toList();
    }
    data['totalcount'] = this.totalcount;
    return data;
  }
}

class Data {
  int? appointmentLetterID;
  String? appointmentLetterName;
  String? letterTemplate;
  String? letterHead;
  int? status;
  int? createBy;
  int? updateBy;
  bool? setReferenceNumber;
  String? prefix;
  String? refNoFormat;
  int? startingSequence;
  int? currentSequence;
  int? companyMasterID;
  String? companyMasterCompanyName;

  Data(
      {this.appointmentLetterID,
      this.appointmentLetterName,
      this.letterTemplate,
      this.letterHead,
      this.status,
      this.createBy,
      this.updateBy,
      this.setReferenceNumber,
      this.prefix,
      this.refNoFormat,
      this.startingSequence,
      this.currentSequence,
      this.companyMasterID,
      this.companyMasterCompanyName});

  Data.fromJson(Map<String, dynamic> json) {
    appointmentLetterID = json['appointmentLetterID'];
    appointmentLetterName = json['appointmentLetterName'];
    letterTemplate = json['letterTemplate'];
    letterHead = json['letterHead'];
    status = json['status'];
    createBy = json['createBy'];
    updateBy = json['updateBy'];
    setReferenceNumber = json['setReferenceNumber'];
    prefix = json['prefix'];
    refNoFormat = json['refNoFormat'];
    startingSequence = json['startingSequence'];
    currentSequence = json['currentSequence'];
    companyMasterID = json['companyMasterID'];
    companyMasterCompanyName = json['companyMaster.companyName'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['appointmentLetterID'] = this.appointmentLetterID;
    data['appointmentLetterName'] = this.appointmentLetterName;
    data['letterTemplate'] = this.letterTemplate;
    data['letterHead'] = this.letterHead;
    data['status'] = this.status;
    data['createBy'] = this.createBy;
    data['updateBy'] = this.updateBy;

    data['setReferenceNumber'] = this.setReferenceNumber;
    data['prefix'] = this.prefix;
    data['refNoFormat'] = this.refNoFormat;
    data['startingSequence'] = this.startingSequence;
    data['currentSequence'] = this.currentSequence;

    data['companyMasterID'] = this.companyMasterID;
    data['companyMaster.companyName'] = this.companyMasterCompanyName;
    return data;
  }
}
