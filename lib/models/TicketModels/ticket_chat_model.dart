class TicketChatModel {
  Data? data;
  String? message;

  TicketChatModel({this.data, this.message});

  TicketChatModel.fromJson(Map<String, dynamic> json) {
    data = json['data'] != null ? Data.fromJson(json['data']) : null;
    message = json['message'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = Map<String, dynamic>();
    if (this.data != null) {
      data['data'] = this.data!.toJson();
    }
    data['message'] = message;
    return data;
  }
}

class Data {
  String? id;
  String? title;
  String? description;
  String? status;
  String? priority;
  List<String>? attachments;
  String? ticketCategoryId;
  String? ticketSubCategoryId;
  int? createdBy;
  List<TicketUpdates>? ticketUpdates;

  Data({
    this.id,
    this.title,
    this.description,
    this.status,
    this.priority,
    this.attachments,
    this.ticketCategoryId,
    this.ticketSubCategoryId,
    this.createdBy,
    this.ticketUpdates,
  });

  Data.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    title = json['title'];
    description = json['description'];
    status = json['status'];
    priority = json['priority'];
    attachments = (json['attachments'] as List<dynamic>).cast<String>();
    ticketCategoryId = json['ticketCategoryId'];
    ticketSubCategoryId = json['ticketSubCategoryId'];
    createdBy = json['createBy'] as int?;
    if (json['ticketUpdates'] != null) {
      ticketUpdates = <TicketUpdates>[];
      if (json['ticketUpdates'] is List) {
        for (var v in json['ticketUpdates']) {
          ticketUpdates!.add(TicketUpdates.fromJson(v as Map<String, dynamic>));
        }
      }
    }
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = Map<String, dynamic>();
    data['id'] = id;
    data['title'] = title;
    data['description'] = description;
    data['status'] = status;
    data['priority'] = priority;
    data['attachments'] = attachments;
    data['ticketCategoryId'] = ticketCategoryId;
    data['ticketSubCategoryId'] = ticketSubCategoryId;
    data['createBy'] = createdBy;
    if (ticketUpdates != null) {
      data['ticketUpdates'] = ticketUpdates!.map((v) => v.toJson()).toList();
    }
    return data;
  }
}

class TicketUpdates {
  String? id;
  String? message;
  String? comment;
  List<String>? attachments;
  String? createdAt;
  String? ticketId;
  int? createdBy;

  TicketUpdates(
      {this.id,
      this.message,
      this.comment,
      this.attachments,
      this.createdAt,
      this.ticketId,
      this.createdBy});

  TicketUpdates.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    message = json['message'];
    comment = json['comment'];

    attachments =
        json['attachments'] == null ? [] : (json['attachments'] as List<dynamic>).cast<String>();
    createdAt = json['createdAt'] == null ? "" : json['createdAt'];
    ticketId = json['ticketId'];
    createdBy = json['createBy'] == null ? -1 : json['createBy'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = Map<String, dynamic>();
    data['id'] = id;
    data['comment'] = this.comment;

    data['message'] = message;
    data['attachments'] = attachments;
    data['createdAt'] = createdAt;
    data['ticketId'] = ticketId;
    data['createBy'] = this.createdBy;
    return data;
  }
}
