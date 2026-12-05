class SelfieVerificationModel {
  int? status;
  Data? data;
  String? message;
  SelfieVerificationModel({this.status, this.data, this.message});

  SelfieVerificationModel.fromJson(Map<String, dynamic> json) {
    status = json['status'];
    message = json['message'] == null ? "" : json['message'];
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
  bool? matchResult;
  String? error;

  Data({this.matchResult, this.error});

  Data.fromJson(Map<String, dynamic> json) {
    error = json['error'] ?? null;
    matchResult = json['match_result'] ?? false;
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['match_result'] = this.matchResult;
    data['error'] = this.error;
    return data;
  }
}
