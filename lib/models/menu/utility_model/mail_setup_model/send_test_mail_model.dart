class SendTestMailModel {
  int? status;
  dynamic message; // Change type to dynamic

  SendTestMailModel({this.status, this.message});

  SendTestMailModel.fromJson(Map<String, dynamic> json) {
    status = json['status'];
    if (status == 200) {
      message = json['message'];
    } else {
      message = json['message'] != null ? new Message.fromJson(json['message']) : null;
    }
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['status'] = this.status;
    if (status == 200) {
      data['message'] = this.message;
    } else {
      if (this.message != null) {
        data['message'] = this.message!.toJson();
      }
    }
    return data;
  }
}

class Message {
  String? code;
  String? response;
  int? responseCode;
  String? command;

  Message({this.code, this.response, this.responseCode, this.command});

  Message.fromJson(Map<String, dynamic> json) {
    code = json['code'];
    response = json['response'];
    responseCode = json['responseCode'];
    command = json['command'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['code'] = this.code;
    data['response'] = this.response;
    data['responseCode'] = this.responseCode;
    data['command'] = this.command;
    return data;
  }
}
