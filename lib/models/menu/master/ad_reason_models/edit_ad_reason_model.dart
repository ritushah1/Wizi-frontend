class EditAdReasonModel {
  int? status;
  Data? data;

  EditAdReasonModel({this.status, this.data});

  EditAdReasonModel.fromJson(Map<String, dynamic> json) {
    status = json['status'];
    data = json['data'] != null ? new Data.fromJson(json['data']) : null;
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['status'] = this.status;
    if (this.data != null) {
      data['data'] = this.data!.toJson();
    }
    return data;
  }
}

class Data {
  String? attendanceCorrectionReasonID;
  String? reason;
  bool? isDefault;
  int? companyMasterID;
  int? createBy;


  Data(
      {this.attendanceCorrectionReasonID,
        this.reason,
        this.isDefault,
        this.companyMasterID,
        this.createBy});

  Data.fromJson(Map<String, dynamic> json) {
    attendanceCorrectionReasonID = json['attendanceCorrectionReasonID'];
    reason = json['reason'];
    isDefault = json['isDefault'];
    companyMasterID = json['companyMasterID'];
    createBy = json['createBy'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['attendanceCorrectionReasonID'] = this.attendanceCorrectionReasonID;
    data['reason'] = this.reason;
    data['isDefault'] = this.isDefault;
    data['companyMasterID'] = this.companyMasterID;
    data['createBy'] = this.createBy;
    return data;
  }
}

