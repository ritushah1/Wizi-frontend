class SentimentModel {
  int? status;
  Data? data;
  String? message;

  SentimentModel({this.data, this.message});

  SentimentModel.fromJson(Map<String, dynamic> json) {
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
  String? mood;
  int? userMasterId;

  Data({
    this.id,
    this.mood,
    this.userMasterId,
  });

  Data.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    mood = json['mood'];

    userMasterId = json['userMasterId'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['id'] = this.id;
    data['mood'] = this.mood;

    data['userMasterId'] = this.userMasterId;

    return data;
  }
}
