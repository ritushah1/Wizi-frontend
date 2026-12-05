class PreboardingCalendarCountModel {
  int? status;
  List<PreboardingCalendarCountData>? data;

  PreboardingCalendarCountModel({this.status, this.data});

  PreboardingCalendarCountModel.fromJson(Map<String, dynamic> json) {
    status = json['status'];
    if (json['data'] != null) {
      data = <PreboardingCalendarCountData>[];
      json['data'].forEach((v) {
        data!.add(PreboardingCalendarCountData.fromJson(v));
      });
    }
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['status'] = status;
    if (this.data != null) {
      data['data'] = this.data!.map((v) => v.toJson()).toList();
    }
    return data;
  }
}

class PreboardingCalendarCountData {
  String? title;
  String? start;
  bool? allDay;
  int? count;

  PreboardingCalendarCountData({this.title, this.start, this.allDay, this.count});

  PreboardingCalendarCountData.fromJson(Map<String, dynamic> json) {
    title = json['title'];
    start = json['start'];
    allDay = json['allDay'];
    count = json['count'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['title'] = title;
    data['start'] = start;
    data['allDay'] = allDay;
    data['count'] = count;
    return data;
  }
}
