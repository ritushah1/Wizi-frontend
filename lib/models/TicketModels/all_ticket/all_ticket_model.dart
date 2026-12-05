class AllTicketModel {
  String? message;
  List<Data>? data;
  int? totalcount;
  int? page;
  int? pageSize;

  AllTicketModel(
      {this.message, this.data, this.totalcount, this.page, this.pageSize});

  AllTicketModel.fromJson(Map<String, dynamic> json) {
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
  int? updateBy;
  String? createdAt;
  String? updatedAt;
  String? ticketCategoryId;
  String? ticketSubCategoryId;
  int? createBy;
  int? assignee;
  TicketCategory? ticketCategory;
  TicketSubCategory? ticketSubCategory;
  TicketCreatedBy? ticketCreatedBy;
  TicketAssignedTo? ticketAssignedTo;

  Data(
      {this.id,
        this.title,
        this.description,
        this.status,
        this.priority,
        this.attachments,
        this.updateBy,
        this.createdAt,
        this.updatedAt,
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
    attachments = json['attachments']?.cast<String>();
    updateBy = json['updateBy'];
    createdAt = json['createdAt'];
    updatedAt = json['updatedAt'];
    ticketCategoryId = json['ticketCategoryId'];
    ticketSubCategoryId = json['ticketSubCategoryId'];
    createBy = json['createBy'];
    assignee = json['assignee'];
    ticketCategory = json['ticketCategory'] != null
        ? new TicketCategory.fromJson(json['ticketCategory'])
        : null;
    ticketSubCategory = json['ticketSubCategory'] != null
        ? new TicketSubCategory.fromJson(json['ticketSubCategory'])
        : null;
    ticketCreatedBy = json['ticketCreatedBy'] != null
        ? new TicketCreatedBy.fromJson(json['ticketCreatedBy'])
        : null;
    ticketAssignedTo = json['ticketAssignedTo'] != null
        ? new TicketAssignedTo.fromJson(json['ticketAssignedTo'])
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
    data['updateBy'] = this.updateBy;
    data['createdAt'] = this.createdAt;
    data['updatedAt'] = this.updatedAt;
    data['ticketCategoryId'] = this.ticketCategoryId;
    data['ticketSubCategoryId'] = this.ticketSubCategoryId;
    data['createBy'] = this.createBy;
    data['assignee'] = this.assignee;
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
  int? createBy;
  int? updateBy;
  String? createdAt;
  String? updatedAt;
  int? defaultAssignee;
  int? companyMasterId;
  CompanyMaster? companyMaster;

  TicketCategory(
      {this.id,
        this.name,
        this.description,
        this.createBy,
        this.updateBy,
        this.createdAt,
        this.updatedAt,
        this.defaultAssignee,
        this.companyMasterId,
        this.companyMaster});

  TicketCategory.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    name = json['name'];
    description = json['description'];
    createBy = json['createBy'];
    updateBy = json['updateBy'];
    createdAt = json['createdAt'];
    updatedAt = json['updatedAt'];
    defaultAssignee = json['defaultAssignee'];
    companyMasterId = json['companyMasterId'];
    companyMaster = json['companyMaster'] != null
        ? new CompanyMaster.fromJson(json['companyMaster'])
        : null;
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['id'] = this.id;
    data['name'] = this.name;
    data['description'] = this.description;
    data['createBy'] = this.createBy;
    data['updateBy'] = this.updateBy;
    data['createdAt'] = this.createdAt;
    data['updatedAt'] = this.updatedAt;
    data['defaultAssignee'] = this.defaultAssignee;
    data['companyMasterId'] = this.companyMasterId;
    if (this.companyMaster != null) {
      data['companyMaster'] = this.companyMaster!.toJson();
    }
    return data;
  }
}

class CompanyMaster {
  int? companyMasterID;
  String? companyName;

  CompanyMaster({this.companyMasterID, this.companyName});

  CompanyMaster.fromJson(Map<String, dynamic> json) {
    companyMasterID = json['companyMasterID'];
    companyName = json['companyName'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['companyMasterID'] = this.companyMasterID;
    data['companyName'] = this.companyName;
    return data;
  }
}

class TicketSubCategory {
  String? id;
  String? name;
  String? description;
  int? createBy;
  int? updateBy;
  String? createdAt;
  String? updatedAt;
  dynamic deletedAt;
  String? ticketCategoryId;
  int? defaultAssignee;

  TicketSubCategory(
      {this.id,
        this.name,
        this.description,
        this.createBy,
        this.updateBy,
        this.createdAt,
        this.updatedAt,
        this.deletedAt,
        this.ticketCategoryId,
        this.defaultAssignee});

  TicketSubCategory.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    name = json['name'];
    description = json['description'];
    createBy = json['createBy'];
    updateBy = json['updateBy'];
    createdAt = json['createdAt'];
    updatedAt = json['updatedAt'];
    deletedAt = json['deletedAt'];
    ticketCategoryId = json['ticketCategoryId'];
    defaultAssignee = json['defaultAssignee'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['id'] = this.id;
    data['name'] = this.name;
    data['description'] = this.description;
    data['createBy'] = this.createBy;
    data['updateBy'] = this.updateBy;
    data['createdAt'] = this.createdAt;
    data['updatedAt'] = this.updatedAt;
    data['deletedAt'] = this.deletedAt;
    data['ticketCategoryId'] = this.ticketCategoryId;
    data['defaultAssignee'] = this.defaultAssignee;
    return data;
  }
}

class TicketCreatedBy {
  int? userMasterID;
  String? displayName;
  String? companyMasterId;
  String? email;
  String? userNumber;
  String? photo;

  TicketCreatedBy(
      {this.userMasterID,
        this.displayName,
        this.companyMasterId,
        this.email,
        this.userNumber,
        this.photo});

  TicketCreatedBy.fromJson(Map<String, dynamic> json) {
    userMasterID = json['userMasterID'];
    displayName = json['displayName'];
    companyMasterId = json['companyMasterId'];
    email = json['email'];
    userNumber = json['userNumber'];
    photo = json['photo'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['userMasterID'] = this.userMasterID;
    data['displayName'] = this.displayName;
    data['companyMasterId'] = this.companyMasterId;
    data['email'] = this.email;
    data['userNumber'] = this.userNumber;
    data['photo'] = this.photo;
    return data;
  }
}

class TicketAssignedTo {
  int? userMasterID;
  String? firstName;
  String? middleName;
  String? lastName;
  String? displayName;
  String? companyMasterId;
  String? email;
  String? userNumber;
  String? photo;

  TicketAssignedTo(
      {this.userMasterID,
        this.firstName,
        this.middleName,
        this.lastName,
        this.displayName,
        this.companyMasterId,
        this.email,
        this.userNumber,
        this.photo});

  TicketAssignedTo.fromJson(Map<String, dynamic> json) {
    userMasterID = json['userMasterID'];
    firstName = json['firstName'];
    middleName = json['middleName'];
    lastName = json['lastName'];
    displayName = json['displayName'];
    companyMasterId = json['companyMasterId'];
    email = json['email'];
    userNumber = json['userNumber'];
    photo = json['photo'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['userMasterID'] = this.userMasterID;
    data['firstName'] = this.firstName;
    data['middleName'] = this.middleName;
    data['lastName'] = this.lastName;
    data['displayName'] = this.displayName;
    data['companyMasterId'] = this.companyMasterId;
    data['email'] = this.email;
    data['userNumber'] = this.userNumber;
    data['photo'] = this.photo;
    return data;
  }
}
