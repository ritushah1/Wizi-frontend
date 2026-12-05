class TicketUpdatesModel {
  int? status;
  Data? data;
  String? message;

  TicketUpdatesModel({this.data, this.message});

  TicketUpdatesModel.fromJson(Map<String, dynamic> json) {
    data = json['data'] != null ? new Data.fromJson(json['data']) : null;
    message = json['message'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    if (this.data != null) {
      data['data'] = this.data!.toJson();
    }
    data['message'] = this.message;
    return data;
  }
}

class Data {
  String? id;
  String? message;
  String? ticketId;
  List<String>? attachments;
  String? updatedAt;
  String? createdAt;
  int? createdBy;

  Data({
    this.id,
    this.message,
    this.ticketId,
    this.attachments,
    this.updatedAt,
    this.createdAt,
    this.createdBy,
  });

  Data.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    message = json['message'];
    ticketId = json['ticketId'];
    attachments = json['attachments']?.cast<String>();
    updatedAt = json['updatedAt'];
    createdAt = json['createdAt'];
    createdBy = json['createBy'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['id'] = this.id;
    data['message'] = this.message;
    data['ticketId'] = this.ticketId;
    data['attachments'] = this.attachments;
    data['updatedAt'] = this.updatedAt;
    data['createdAt'] = this.createdAt;
    data['createBy'] = this.createdBy;
    return data;
  }
}
