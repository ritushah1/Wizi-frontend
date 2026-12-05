class TaskCountModel {
  int? status;
  TaskCountData? data;
  int? totalcount;

  TaskCountModel({this.status, this.data, this.totalcount});

  TaskCountModel.fromJson(Map<String, dynamic> json) {
    status = json['status'];
    data = json['data'] != null ? new TaskCountData.fromJson(json['data']) : null;
    totalcount = json['totalcount'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['status'] = this.status;
    if (this.data != null) {
      data['data'] = this.data!.toJson();
    }
    data['totalcount'] = this.totalcount;
    return data;
  }
}

class TaskCountData {
  int? pending;
  int? accepted;
  int? rejected;
  int? completed;

  TaskCountData({this.pending, this.accepted, this.rejected, this.completed});

  TaskCountData.fromJson(Map<String, dynamic> json) {
    pending = json['pending'];
    accepted = json['accepted'];
    rejected = json['rejected'];
    completed = json['completed'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['pending'] = this.pending;
    data['accepted'] = this.accepted;
    data['rejected'] = this.rejected;
    data['completed'] = this.completed;
    return data;
  }
}
