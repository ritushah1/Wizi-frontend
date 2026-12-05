class SetPerformanceReviewModel {
  String? message;
  List<Data>? data;
  int? totalcount;
  int? page;
  int? pageSize;

  SetPerformanceReviewModel({this.message, this.data, this.totalcount, this.page, this.pageSize});

  SetPerformanceReviewModel.fromJson(Map<String, dynamic> json) {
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
  String? notes;
  bool? isCompleted;
  String? createdAt;
  String? updatedAt;
  int? createBy;
  int? updateBy;
  String? performanceReviewId;
  int? reviewerId;
  int? revieweeId;
  CreatedByUser? createdByUser;
  CreatedByUser? reviewer;
  CreatedByUser? reviewee;
  PerformanceReview? performanceReview;

  Data(
      {this.id,
      this.notes,
      this.isCompleted,
      this.createdAt,
      this.updatedAt,
      this.createBy,
      this.updateBy,
      this.performanceReviewId,
      this.reviewerId,
      this.revieweeId,
      this.createdByUser,
      this.reviewer,
      this.reviewee,
      this.performanceReview});

  Data.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    notes = json['notes'];
    isCompleted = json['isCompleted'];
    createdAt = json['createdAt'];
    updatedAt = json['updatedAt'];
    createBy = json['createBy'];
    updateBy = json['updateBy'];
    performanceReviewId = json['performanceReviewId'];
    reviewerId = json['reviewerId'];
    revieweeId = json['revieweeId'];
    createdByUser =
        json['createdByUser'] != null ? new CreatedByUser.fromJson(json['createdByUser']) : null;
    reviewer = json['reviewer'] != null ? new CreatedByUser.fromJson(json['reviewer']) : null;
    reviewee = json['reviewee'] != null ? new CreatedByUser.fromJson(json['reviewee']) : null;
    performanceReview = json['performanceReview'] != null
        ? new PerformanceReview.fromJson(json['performanceReview'])
        : null;
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['id'] = this.id;
    data['notes'] = this.notes;
    data['isCompleted'] = this.isCompleted;
    data['createdAt'] = this.createdAt;
    data['updatedAt'] = this.updatedAt;
    data['createBy'] = this.createBy;
    data['updateBy'] = this.updateBy;
    data['performanceReviewId'] = this.performanceReviewId;
    data['reviewerId'] = this.reviewerId;
    data['revieweeId'] = this.revieweeId;
    if (this.createdByUser != null) {
      data['createdByUser'] = this.createdByUser!.toJson();
    }
    if (this.reviewer != null) {
      data['reviewer'] = this.reviewer!.toJson();
    }
    if (this.reviewee != null) {
      data['reviewee'] = this.reviewee!.toJson();
    }
    if (this.performanceReview != null) {
      data['performanceReview'] = this.performanceReview!.toJson();
    }
    return data;
  }
}

class CreatedByUser {
  int? userMasterID;
  String? firstName;
  String? middleName;
  String? lastName;
  String? displayName;
  String? companyMasterId;
  String? email;
  String? userNumber;
  String? photo;

  CreatedByUser(
      {this.userMasterID,
      this.firstName,
      this.middleName,
      this.lastName,
      this.displayName,
      this.companyMasterId,
      this.email,
      this.userNumber,
      this.photo});

  CreatedByUser.fromJson(Map<String, dynamic> json) {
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

class PerformanceReview {
  String? id;
  String? title;
  String? status;
  String? description;
  String? startDate;
  String? endDate;
  String? createdAt;
  String? updatedAt;
  int? createBy;
  int? updateBy;
  int? companyMasterId;
  String? reviewFormId;
  ReviewForm? reviewForm;

  PerformanceReview(
      {this.id,
      this.title,
      this.status,
      this.description,
      this.startDate,
      this.endDate,
      this.createdAt,
      this.updatedAt,
      this.createBy,
      this.updateBy,
      this.companyMasterId,
      this.reviewFormId,
      this.reviewForm});

  PerformanceReview.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    title = json['title'];
    status = json['status'];
    description = json['description'];
    startDate = json['startDate'];
    endDate = json['endDate'];
    createdAt = json['createdAt'];
    updatedAt = json['updatedAt'];
    createBy = json['createBy'];
    updateBy = json['updateBy'];
    companyMasterId = json['companyMasterId'];
    reviewFormId = json['reviewFormId'];
    reviewForm = json['reviewForm'] != null ? new ReviewForm.fromJson(json['reviewForm']) : null;
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['id'] = this.id;
    data['title'] = this.title;
    data['status'] = this.status;
    data['description'] = this.description;
    data['startDate'] = this.startDate;
    data['endDate'] = this.endDate;
    data['createdAt'] = this.createdAt;
    data['updatedAt'] = this.updatedAt;
    data['createBy'] = this.createBy;
    data['updateBy'] = this.updateBy;
    data['companyMasterId'] = this.companyMasterId;
    data['reviewFormId'] = this.reviewFormId;
    if (this.reviewForm != null) {
      data['reviewForm'] = this.reviewForm!.toJson();
    }
    return data;
  }
}

class ReviewForm {
  String? id;
  String? title;

  ReviewForm({this.id, this.title});

  ReviewForm.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    title = json['title'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['id'] = this.id;
    data['title'] = this.title;
    return data;
  }
}
