class EditSetPerfomanceReviewModel {
  Data? data;
  String? message;

  EditSetPerfomanceReviewModel({this.data, this.message});

  EditSetPerfomanceReviewModel.fromJson(Map<String, dynamic> json) {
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
  String? notes;
  bool? isCompleted;
  String? performanceReviewId;
  int? reviewerId;
  int? revieweeId;
  PerformanceReview? performanceReview;
  CreatedByUser? createdByUser;
  Reviewer? reviewer;
  Reviewee? reviewee;

  Data(
      {this.id,
      this.notes,
      this.isCompleted,
      this.performanceReviewId,
      this.reviewerId,
      this.revieweeId,
      this.performanceReview,
      this.createdByUser,
      this.reviewer,
      this.reviewee});

  Data.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    notes = json['notes'];
    isCompleted = json['isCompleted'];
    performanceReviewId = json['performanceReviewId'];
    reviewerId = json['reviewerId'];
    revieweeId = json['revieweeId'];
    performanceReview = json['performanceReview'] != null
        ? new PerformanceReview.fromJson(json['performanceReview'])
        : null;
    createdByUser =
        json['createdByUser'] != null ? new CreatedByUser.fromJson(json['createdByUser']) : null;
    reviewer = json['reviewer'] != null ? new Reviewer.fromJson(json['reviewer']) : null;
    reviewee = json['reviewee'] != null ? new Reviewee.fromJson(json['reviewee']) : null;
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['id'] = this.id;
    data['notes'] = this.notes;
    data['isCompleted'] = this.isCompleted;
    data['performanceReviewId'] = this.performanceReviewId;
    data['reviewerId'] = this.reviewerId;
    data['revieweeId'] = this.revieweeId;
    if (this.performanceReview != null) {
      data['performanceReview'] = this.performanceReview!.toJson();
    }
    if (this.createdByUser != null) {
      data['createdByUser'] = this.createdByUser!.toJson();
    }
    if (this.reviewer != null) {
      data['reviewer'] = this.reviewer!.toJson();
    }
    if (this.reviewee != null) {
      data['reviewee'] = this.reviewee!.toJson();
    }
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
  String? description;
  int? companyMasterId;
  List<ReviewFormQuestionCategories>? reviewFormQuestionCategories;

  ReviewForm(
      {this.id,
      this.title,
      this.description,
      this.companyMasterId,
      this.reviewFormQuestionCategories});

  ReviewForm.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    title = json['title'];
    description = json['description'];
    companyMasterId = json['companyMasterId'];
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
    data['companyMasterId'] = this.companyMasterId;
    if (this.reviewFormQuestionCategories != null) {
      data['reviewFormQuestionCategories'] =
          this.reviewFormQuestionCategories!.map((v) => v.toJson()).toList();
    }
    return data;
  }
}

class ReviewFormQuestionCategories {
  String? id;
  String? title;
  String? descr;
  String? revie;
  List<ReviewFormQuestions>? reviewFormQuestions;

  ReviewFormQuestionCategories(
      {this.id, this.title, this.descr, this.revie, this.reviewFormQuestions});

  ReviewFormQuestionCategories.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    title = json['title'];
    descr = json['descr'];
    revie = json['revie'];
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
    data['descr'] = this.descr;
    data['revie'] = this.revie;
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
  String? reviewFormQuestionCategoryId;

  ReviewFormQuestions({
    this.id,
    this.question,
    this.responseType,
    this.description,
    this.reviewFormQuestionCategoryId,
  });

  ReviewFormQuestions.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    question = json['question'];
    responseType = json['responseType'];
    description = json['description'];
    reviewFormQuestionCategoryId = json['reviewFormQuestionCategoryId'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['id'] = this.id;
    data['question'] = this.question;
    data['responseType'] = this.responseType;
    data['description'] = this.description;
    data['reviewFormQuestionCategoryId'] = this.reviewFormQuestionCategoryId;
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

class Reviewer {
  int? userMasterID;
  String? firstName;
  String? middleName;
  String? lastName;
  String? displayName;
  String? companyMasterId;
  String? email;
  String? userNumber;
  String? photo;

  Reviewer(
      {this.userMasterID,
      this.firstName,
      this.middleName,
      this.lastName,
      this.displayName,
      this.companyMasterId,
      this.email,
      this.userNumber,
      this.photo});

  Reviewer.fromJson(Map<String, dynamic> json) {
    userMasterID = json['userMasterID'];
    firstName = json['firstName'];
    middleName = json['middleName'] == null || json['middleName'] == "" ? "" : json['middleName'];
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

class Reviewee {
  int? userMasterID;
  String? firstName;
  String? middleName;
  String? lastName;
  String? displayName;
  String? companyMasterId;
  String? userNumber;

  Reviewee({
    this.userMasterID,
    this.firstName,
    this.middleName,
    this.lastName,
    this.displayName,
    this.companyMasterId,
    this.userNumber,
  });

  Reviewee.fromJson(Map<String, dynamic> json) {
    userMasterID = json['userMasterID'];
    firstName = json['firstName'];
    middleName = json['middleName'] == null || json['middleName'] == "" ? "" : json['middleName'];
    lastName = json['lastName'];
    displayName = json['displayName'];
    companyMasterId = json['companyMasterId'];
    userNumber = json['userNumber'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['userMasterID'] = this.userMasterID;
    data['firstName'] = this.firstName;
    data['middleName'] = this.middleName;
    data['lastName'] = this.lastName;
    data['displayName'] = this.displayName;
    data['companyMasterId'] = this.companyMasterId;

    data['userNumber'] = this.userNumber;

    return data;
  }
}
