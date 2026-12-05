class ViewTicketModel {
  Data? data;
  String? message;

  ViewTicketModel({this.data, this.message});

  ViewTicketModel.fromJson(Map<String, dynamic> json) {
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
  int? createBy;
  int? assignee;
  TicketCategory? ticketCategory;
  TicketSubCategory? ticketSubCategory;
  TicketCreatedBy? ticketCreatedBy;
  TicketCreatedBy? ticketAssignedTo;

  Data(
      {this.id,
      this.title,
      this.description,
      this.status,
      this.priority,
      this.attachments,
      this.ticketCategoryId,
      this.ticketSubCategoryId,
      this.createBy,
      this.assignee,
      this.ticketCategory,
      this.ticketSubCategory,
      this.ticketCreatedBy,
      this.ticketAssignedTo});

  Data.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    title = json['title'];
    description = json['description'];
    status = json['status'];
    priority = json['priority'];
    attachments = json['attachments'] == null ? null : json['attachments']?.cast<String>();

    ticketCategoryId = json['ticketCategoryId'];
    ticketSubCategoryId = json['ticketSubCategoryId'];
    createBy = json['createBy'];
    assignee = json['assignee'];
    ticketCategory = json['ticketCategory'] != null ? TicketCategory.fromJson(json['ticketCategory']) : null;
    ticketSubCategory =
        json['ticketSubCategory'] != null ? TicketSubCategory.fromJson(json['ticketSubCategory']) : null;
    ticketCreatedBy = json['ticketCreatedBy'] != null ? new TicketCreatedBy.fromJson(json['ticketCreatedBy']) : null;
    ticketAssignedTo = json['ticketAssignedTo'] != null ? TicketCreatedBy.fromJson(json['ticketAssignedTo']) : null;
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = Map<String, dynamic>();
    data['id'] = id;
    data['title'] = title;
    data['description'] = description;
    data['status'] = status;
    data['priority'] = priority;
    data['attachments'] = this.attachments;

    data['ticketCategoryId'] = ticketCategoryId;
    data['ticketSubCategoryId'] = ticketSubCategoryId;
    data['createBy'] = this.createBy;
    data['assignee'] = this.assignee;
    if (ticketCategory != null) {
      data['ticketCategory'] = ticketCategory!.toJson();
    }
    if (ticketSubCategory != null) {
      data['ticketSubCategory'] = ticketSubCategory!.toJson();
    }
    if (this.ticketCreatedBy != null) {
      data['ticketCreatedBy'] = this.ticketCreatedBy!.toJson();
    }
    if (ticketAssignedTo != null) {
      data['ticketAssignedTo'] = ticketAssignedTo!.toJson();
    }
    return data;
  }
}

class TicketCategory {
  String? name;

  TicketCategory({
    this.name,
  });

  TicketCategory.fromJson(Map<String, dynamic> json) {
    name = json['name'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = Map<String, dynamic>();
    data['name'] = name;
    return data;
  }
}

class TicketSubCategory {
  String? name;

  TicketSubCategory({
    this.name,
  });

  TicketSubCategory.fromJson(Map<String, dynamic> json) {
    name = json['name'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = Map<String, dynamic>();
    data['name'] = name;
    return data;
  }
}

class TicketCreatedBy {
  int? userMasterID;

  TicketCreatedBy({
    this.userMasterID,
  });

  TicketCreatedBy.fromJson(Map<String, dynamic> json) {
    userMasterID = json['userMasterID'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = Map<String, dynamic>();
    data['userMasterID'] = userMasterID;

    return data;
  }
}
