class VisitCountUserWiseModel {
  int? status;
  VisitCountData? data;

  VisitCountUserWiseModel({this.status, this.data});

  VisitCountUserWiseModel.fromJson(Map<String, dynamic> json) {
    status = json['status'];
    data = json['data'] != null ? VisitCountData.fromJson(json['data']) : null;
  }
}

class VisitCountData {
  int? totalVisits;
  int? pendingVisits;
  int? completedVisits;

  VisitCountData({this.totalVisits, this.pendingVisits, this.completedVisits});

  VisitCountData.fromJson(Map<String, dynamic> json) {
    totalVisits = json['totalVisits'];
    pendingVisits = json['pendingVisits'];
    completedVisits = json['completedVisits'];
  }
}
