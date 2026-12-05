class AddInterviewModel {
  int? status;
  String? message;
  Data? data;

  AddInterviewModel({this.status, this.message, this.data});

  AddInterviewModel.fromJson(Map<String, dynamic> json) {
    status = json['status'];
    message = json['message'];
    data = json['data'] != null ? new Data.fromJson(json['data']) : null;
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['status'] = this.status;
    data['message'] = this.message;
    if (this.data != null) {
      data['data'] = this.data!.toJson();
    }
    return data;
  }
}

class Data {
  int? preboardingRequestID;
  int? userMasterID;
  int? preboardingID;
  String? remarks;
  String? requeststatus;

  Data({
    this.preboardingRequestID,
    this.userMasterID,
    this.preboardingID,
    this.remarks,
    this.requeststatus,
  });

  Data.fromJson(Map<String, dynamic> json) {
    preboardingRequestID = json['preboardingRequestID'];
    userMasterID = json['userMasterID'];
    preboardingID = json['preboardingID'];
    remarks = json['remarks'];
    requeststatus = json['requeststatus'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['preboardingRequestID'] = this.preboardingRequestID;
    data['userMasterID'] = this.userMasterID;
    data['preboardingID'] = this.preboardingID;
    data['remarks'] = this.remarks;
    data['requeststatus'] = this.requeststatus;
    return data;
  }
}
