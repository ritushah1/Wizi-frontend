class ReviewFormModel {
  String? message;
  List<Data>? data;
  int? totalcount;
  int? page;
  int? pageSize;

  ReviewFormModel({this.message, this.data, this.totalcount, this.page, this.pageSize});

  ReviewFormModel.fromJson(Map<String, dynamic> json) {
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
  String? createdAt;
  String? updatedAt;
  int? createBy;
  int? updateBy;
  int? companyMasterId;
  CreatedByUser? createdByUser;
  CompanyMaster? companyMaster;
  List<ReviewFormQuestionCategories>? reviewFormQuestionCategories;

  Data(
      {this.id,
      this.title,
      this.description,
      this.createdAt,
      this.updatedAt,
      this.createBy,
      this.updateBy,
      this.companyMasterId,
      this.createdByUser,
      this.companyMaster,
      this.reviewFormQuestionCategories});

  Data.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    title = json['title'];
    description = json['description'];
    createdAt = json['createdAt'];
    updatedAt = json['updatedAt'];
    createBy = json['createBy'];
    updateBy = json['updateBy'];
    companyMasterId = json['companyMasterId'];
    createdByUser =
        json['createdByUser'] != null ? new CreatedByUser.fromJson(json['createdByUser']) : null;
    companyMaster =
        json['companyMaster'] != null ? new CompanyMaster.fromJson(json['companyMaster']) : null;
    if (json['reviewFormQuestionCategories'] != null) {
      reviewFormQuestionCategories = <ReviewFormQuestionCategories>[];
      json['reviewFormQuestionCategories'].forEach((v) {
        reviewFormQuestionCategories!.add(new ReviewFormQuestionCategories.fromJson(v));
      });
    }
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['id'] = this.id;
    data['title'] = this.title;
    data['description'] = this.description;
    data['createdAt'] = this.createdAt;
    data['updatedAt'] = this.updatedAt;
    data['createBy'] = this.createBy;
    data['updateBy'] = this.updateBy;
    data['companyMasterId'] = this.companyMasterId;
    if (this.createdByUser != null) {
      data['createdByUser'] = this.createdByUser!.toJson();
    }
    if (this.companyMaster != null) {
      data['companyMaster'] = this.companyMaster!.toJson();
    }
    if (this.reviewFormQuestionCategories != null) {
      data['reviewFormQuestionCategories'] =
          this.reviewFormQuestionCategories!.map((v) => v.toJson()).toList();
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

class CompanyMaster {
  int? companyMasterID;
  String? companyName;

  CompanyMaster({
    this.companyMasterID,
    this.companyName,
  });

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

class ReviewFormQuestionCategories {
  String? id;
  String? title;
  String? description;
  String? createdAt;
  String? updatedAt;
  int? createBy;
  int? updateBy;
  String? reviewFormId;
  List<ReviewFormQuestions>? reviewFormQuestions;

  ReviewFormQuestionCategories(
      {this.id,
      this.title,
      this.description,
      this.createdAt,
      this.updatedAt,
      this.createBy,
      this.updateBy,
      this.reviewFormId,
      this.reviewFormQuestions});

  ReviewFormQuestionCategories.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    title = json['title'];
    description = json['description'];
    createdAt = json['createdAt'];
    updatedAt = json['updatedAt'];
    createBy = json['createBy'];
    updateBy = json['updateBy'];
    reviewFormId = json['reviewFormId'];
    if (json['reviewFormQuestions'] != null) {
      reviewFormQuestions = <ReviewFormQuestions>[];
      json['reviewFormQuestions'].forEach((v) {
        reviewFormQuestions!.add(new ReviewFormQuestions.fromJson(v));
      });
    }
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['id'] = this.id;
    data['title'] = this.title;
    data['description'] = this.description;
    data['createdAt'] = this.createdAt;
    data['updatedAt'] = this.updatedAt;
    data['createBy'] = this.createBy;
    data['updateBy'] = this.updateBy;
    data['reviewFormId'] = this.reviewFormId;
    if (this.reviewFormQuestions != null) {
      data['reviewFormQuestions'] = this.reviewFormQuestions!.map((v) => v.toJson()).toList();
    }
    return data;
  }
}

class ReviewFormQuestions {
  String? id;
  String? question;
  String? responseType;
  String? description;
  String? createdAt;
  String? updatedAt;
  int? createBy;
  int? updateBy;
  String? reviewFormQuestionCategoryId;

  ReviewFormQuestions(
      {this.id,
      this.question,
      this.responseType,
      this.description,
      this.createdAt,
      this.updatedAt,
      this.createBy,
      this.updateBy,
      this.reviewFormQuestionCategoryId});

  ReviewFormQuestions.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    question = json['question'];
    responseType = json['responseType'];
    description = json['description'];
    createdAt = json['createdAt'];
    updatedAt = json['updatedAt'];
    createBy = json['createBy'];
    updateBy = json['updateBy'];
    reviewFormQuestionCategoryId = json['reviewFormQuestionCategoryId'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['id'] = this.id;
    data['question'] = this.question;
    data['responseType'] = this.responseType;
    data['description'] = this.description;
    data['createdAt'] = this.createdAt;
    data['updatedAt'] = this.updatedAt;
    data['createBy'] = this.createBy;
    data['updateBy'] = this.updateBy;
    data['reviewFormQuestionCategoryId'] = this.reviewFormQuestionCategoryId;
    return data;
  }
}
