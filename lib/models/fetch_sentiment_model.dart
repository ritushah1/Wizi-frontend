class FetchSentimentModel {
  int? status;
  String? message;
  List<Data>? data;

  FetchSentimentModel({
    this.message,
    this.data,
  });

  FetchSentimentModel.fromJson(Map<String, dynamic> json) {
    message = json['message'];
    if (json['data'] != null) {
      data = <Data>[];
      json['data'].forEach((v) {
        data!.add(new Data.fromJson(v));
      });
    }
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['message'] = this.message;
    if (this.data != null) {
      data['data'] = this.data!.map((v) => v.toJson()).toList();
    }

    return data;
  }
}

class Data {
  String? id;
  String? mood;

  Data({
    this.id,
    this.mood,
  });

  Data.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    mood = json['mood'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['id'] = this.id;
    data['mood'] = this.mood;

    return data;
  }
}
