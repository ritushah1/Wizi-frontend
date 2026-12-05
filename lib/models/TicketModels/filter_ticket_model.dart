class FilterTicketModel {
  int? status;
  String? message;
  List<Data>? data;
  int? totalcount;
  int? page;
  int? pageSize;

  FilterTicketModel({this.message, this.data, this.totalcount, this.page, this.pageSize});

  FilterTicketModel.fromJson(Map<String, dynamic> json) {
    message = json['message'];
    if (json['data'] != null) {
      data = <Data>[];
      json['data'].forEach((v) {
        data!.add(new Data.fromJson(v));
      });
    }
    totalcount = json['totalcount'];
    page = json['page'];
    pageSize = json['pageSize'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['message'] = this.message;
    if (this.data != null) {
      data['data'] = this.data!.map((v) => v.toJson()).toList();
    }
    data['totalcount'] = this.totalcount;
    data['page'] = this.page;
    data['pageSize'] = this.pageSize;
    return data;
  }
}

class Data {
  String? id;
  String? name;
  String? description;
  int? defaultAssignee;
  TicketCategory? ticketCategory;

  Data({
    this.id,
    this.name,
    this.description,
    this.defaultAssignee,
    this.ticketCategory,
  });

  Data.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    name = json['name'];
    description = json['description'];

    defaultAssignee = json['defaultAssignee'];
    ticketCategory =
        json['ticketCategory'] != null ? new TicketCategory.fromJson(json['ticketCategory']) : null;
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['id'] = this.id;
    data['name'] = this.name;
    data['description'] = this.description;

    data['defaultAssignee'] = this.defaultAssignee;
    if (this.ticketCategory != null) {
      data['ticketCategory'] = this.ticketCategory!.toJson();
    }

    return data;
  }
}

class TicketCategory {
  String? id;
  String? name;
  String? description;
  int? defaultAssignee;

  TicketCategory({
    this.id,
    this.name,
    this.description,
    this.defaultAssignee,
  });

  TicketCategory.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    name = json['name'];
    description = json['description'];
    defaultAssignee = json['defaultAssignee'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['id'] = this.id;
    data['name'] = this.name;
    data['description'] = this.description;
    data['defaultAssignee'] = this.defaultAssignee;
    return data;
  }
}
