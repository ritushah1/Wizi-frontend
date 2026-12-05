class ForgotPassModel {
  int? status;
  String? message;
  Data? data;

  ForgotPassModel({this.status, this.message, this.data});

  ForgotPassModel.fromJson(Map<String, dynamic> json) {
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
  String? mobile;
  String? displayMessage;
  String? verifyHeading;

  Data({this.mobile, this.displayMessage, this.verifyHeading});

  Data.fromJson(Map<String, dynamic> json) {
    mobile = json['mobile'];
    displayMessage = json['displayMessage'];
    verifyHeading = json['verifyHeading'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['mobile'] = this.mobile;
    data['displayMessage'] = this.displayMessage;
    data['verifyHeading'] = this.verifyHeading;
    return data;
  }
}
