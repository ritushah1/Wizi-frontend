class TicketModel {
  int? status;
  String? message;
  List<Data>? data;
  int? totalcount;
  int? page;
  int? pageSize;

  TicketModel({this.message, this.data, this.totalcount, this.page, this.pageSize});

  TicketModel.fromJson(Map<String, dynamic> json) {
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
  String? title;
  String? description;
  String? status;
  String? priority;
  List<String>? attachments;
  String? ticketCategoryId;
  String? ticketSubCategoryId;
  String? createdAt;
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
      this.createdAt,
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
    attachments = json['attachments'] == null ? [] : json['attachments']?.cast<String>();

    ticketCategoryId = json['ticketCategoryId'];
    ticketSubCategoryId = json['ticketSubCategoryId'];
    createdAt = json['createdAt'];
    ticketCategory =
        json['ticketCategory'] != null ? new TicketCategory.fromJson(json['ticketCategory']) : null;
    ticketSubCategory = json['ticketSubCategory'] != null
        ? new TicketSubCategory.fromJson(json['ticketSubCategory'])
        : null;

    ticketCreatedBy = json['ticketCreatedBy'] != null
        ? new TicketCreatedBy.fromJson(json['ticketCreatedBy'])
        : null;
    ticketAssignedTo = json['ticketAssignedTo'] != null
        ? new TicketCreatedBy.fromJson(json['ticketAssignedTo'])
        : null;
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['id'] = this.id;
    data['title'] = this.title;
    data['description'] = this.description;
    data['status'] = this.status;
    data['priority'] = this.priority;
    data['attachments'] = this.attachments;

    data['ticketCategoryId'] = this.ticketCategoryId;
    data['ticketSubCategoryId'] = this.ticketSubCategoryId;
    data['createdAt'] = this.createdAt;
    if (this.ticketCategory != null) {
      data['ticketCategory'] = this.ticketCategory!.toJson();
    }
    if (this.ticketSubCategory != null) {
      data['ticketSubCategory'] = this.ticketSubCategory!.toJson();
    }

    if (this.ticketCreatedBy != null) {
      data['ticketCreatedBy'] = this.ticketCreatedBy!.toJson();
    }
    if (this.ticketAssignedTo != null) {
      data['ticketAssignedTo'] = this.ticketAssignedTo!.toJson();
    }
    return data;
  }
}

class TicketCategory {
  String? id;
  String? name;
  String? description;

  TicketCategory({
    this.id,
    this.name,
    this.description,
  });

  TicketCategory.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    name = json['name'];
    description = json['description'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['id'] = this.id;
    data['name'] = this.name;
    data['description'] = this.description;

    return data;
  }
}

class TicketSubCategory {
  String? id;
  String? name;
  String? description;

  TicketSubCategory({
    this.id,
    this.name,
    this.description,
  });

  TicketSubCategory.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    name = json['name'];
    description = json['description'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['id'] = this.id;
    data['name'] = this.name;
    data['description'] = this.description;

    return data;
  }
}

class TicketCreatedBy {
  int? userMasterID;
  String? displayName;
  String? companyMasterId;

  TicketCreatedBy({
    this.userMasterID,
    this.displayName,
    this.companyMasterId,
  });

  TicketCreatedBy.fromJson(Map<String, dynamic> json) {
    userMasterID = json['userMasterID'];
    displayName = json['displayName'];
    companyMasterId = json['companyMasterId'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['userMasterID'] = this.userMasterID;
    data['displayName'] = this.displayName;
    data['companyMasterId'] = this.companyMasterId;

    return data;
  }
}
