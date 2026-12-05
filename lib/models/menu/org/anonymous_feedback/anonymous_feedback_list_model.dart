class FeedBackViewModel {
  int? status;
  List<Data>? data;
  int? totalcount;

  FeedBackViewModel({this.status, this.data, this.totalcount});

  FeedBackViewModel.fromJson(Map<String, dynamic> json) {
    status = json['status'];
    if (json['data'] != null) {
      data = <Data>[];
      json['data'].forEach((v) {
        data!.add(new Data.fromJson(v));
      });
    }
    totalcount = json['totalcount'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['status'] = this.status;
    if (this.data != null) {
      data['data'] = this.data!.map((v) => v.toJson()).toList();
    }
    data['totalcount'] = this.totalcount;
    return data;
  }
}

class Data {
  String? anonymousFeedbackID;
  String? feedback;
  String? createdAt;

  Data({this.anonymousFeedbackID, this.feedback, this.createdAt});

  Data.fromJson(Map<String, dynamic> json) {
    anonymousFeedbackID = json['AnonymousFeedbackID'];
    feedback = json['feedback'];
    createdAt = json['createdAt'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['AnonymousFeedbackID'] = this.anonymousFeedbackID;
    data['feedback'] = this.feedback;
    data['createdAt'] = this.createdAt;
    return data;
  }
}
