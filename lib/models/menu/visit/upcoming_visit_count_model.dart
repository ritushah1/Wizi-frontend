class UpcomingVisitCountModel {
  int? status;
  UpcomingVisitCountData? data;

  UpcomingVisitCountModel({this.status, this.data});

  UpcomingVisitCountModel.fromJson(Map<String, dynamic> json) {
    status = json['status'];
    data = json['data'] != null ? UpcomingVisitCountData.fromJson(json['data']) : null;
  }
}

class UpcomingVisitCountData {
  int? upcomingVisitCount;

  UpcomingVisitCountData({this.upcomingVisitCount});

  UpcomingVisitCountData.fromJson(Map<String, dynamic> json) {
    upcomingVisitCount = json['upcomingVisitCount'];
  }
}
