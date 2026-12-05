class ReviewViewModel {
  int status = 200;
  Data? data;
  String? message;

  ReviewViewModel({this.data, this.message});

  ReviewViewModel.fromJson(Map<String, dynamic> json) {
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
  String? createdAt;
  String? updatedAt;
  int? createBy;
  int? updateBy;
  String? performanceReviewId;
  int? reviewerId;
  int? revieweeId;
  PerformanceReview? performanceReview;
  CreatedByUser? createdByUser;
  CreatedByUser? reviewer;
  CreatedByUser? reviewee;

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
      this.performanceReview,
      this.createdByUser,
      this.reviewer,
      this.reviewee});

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
    performanceReview = json['performanceReview'] != null
        ? new PerformanceReview.fromJson(json['performanceReview'])
        : null;
    createdByUser =
        json['createdByUser'] != null ? new CreatedByUser.fromJson(json['createdByUser']) : null;
    reviewer = json['reviewer'] != null ? new CreatedByUser.fromJson(json['reviewer']) : null;
    reviewee = json['reviewee'] != null ? new CreatedByUser.fromJson(json['reviewee']) : null;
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
  String? description;
  String? createdAt;
  String? updatedAt;
  int? createBy;
  int? updateBy;
  int? companyMasterId;
  List<ReviewFormQuestionCategories>? reviewFormQuestionCategories;

  ReviewForm(
      {this.id,
      this.title,
      this.description,
      this.createdAt,
      this.updatedAt,
      this.createBy,
      this.updateBy,
      this.companyMasterId,
      this.reviewFormQuestionCategories});

  ReviewForm.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    title = json['title'];
    description = json['description'];
    createdAt = json['createdAt'];
    updatedAt = json['updatedAt'];
    createBy = json['createBy'];
    updateBy = json['updateBy'];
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
    data['createdAt'] = this.createdAt;
    data['updatedAt'] = this.updatedAt;
    data['createBy'] = this.createBy;
    data['updateBy'] = this.updateBy;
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
  int? creat;
  int? updat;
  String? revie;
  List<ReviewFormQuestions>? reviewFormQuestions;

  ReviewFormQuestionCategories(
      {this.id,
      this.title,
      this.descr,
      this.creat,
      this.updat,
      this.revie,
      this.reviewFormQuestions});

  ReviewFormQuestionCategories.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    title = json['title'];
    descr = json['descr'];
    creat = json['creat'];
    updat = json['updat'];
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
    data['creat'] = this.creat;
    data['updat'] = this.updat;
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
  String? createdAt;
  String? updatedAt;
  int? createBy;
  int? updateBy;
  String? reviewFormQuestionCategoryId;
  List<ReviewFormAnswers>? reviewFormAnswers;
  String answer = "";

  ReviewFormQuestions(
      {this.id,
      this.question,
      this.responseType,
      this.description,
      this.createdAt,
      this.updatedAt,
      this.createBy,
      this.updateBy,
      this.reviewFormQuestionCategoryId,
      this.reviewFormAnswers});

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
    if (json['reviewFormAnswers'] != null) {
      reviewFormAnswers = <ReviewFormAnswers>[];
      if (json['reviewFormAnswers'].isEmpty) {
        reviewFormAnswers!.add(ReviewFormAnswers(text: "", grade: ''));
      } else {
        json['reviewFormAnswers'].forEach((v) {
          reviewFormAnswers!.add(new ReviewFormAnswers.fromJson(v));
        });
      }
    }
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
    if (this.reviewFormAnswers != null) {
      data['reviewFormAnswers'] = this.reviewFormAnswers!.map((v) => v.toJson()).toList();
    }
    return data;
  }
}

class ReviewFormAnswers {
  String? id;
  String? text;
  int? rating;
  String? grade;
  String? reviewFormQuestionId;
  String? employeePerformanceReviewId;

  ReviewFormAnswers(
      {this.id,
      this.text,
      this.rating,
      this.grade,
      this.reviewFormQuestionId,
      this.employeePerformanceReviewId});

  ReviewFormAnswers.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    text = json['text'];
    rating = json['rating'];
    grade = json['grade'];

    reviewFormQuestionId = json['reviewFormQuestionId'];
    employeePerformanceReviewId = json['employeePerformanceReviewId'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['id'] = this.id;
    data['text'] = this.text;
    data['rating'] = this.rating;
    data['grade'] = this.grade;

    data['reviewFormQuestionId'] = this.reviewFormQuestionId;
    data['employeePerformanceReviewId'] = this.employeePerformanceReviewId;
    return data;
  }
}

class CreatedByUser {
  int? userMasterID;

  String? displayName;

  CreatedByUser({
    this.userMasterID,
    this.displayName,
  });

  CreatedByUser.fromJson(Map<String, dynamic> json) {
    userMasterID = json['userMasterID'];

    displayName = json['displayName'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['userMasterID'] = this.userMasterID;

    data['displayName'] = this.displayName;

    return data;
  }
}
