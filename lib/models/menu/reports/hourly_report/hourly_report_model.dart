class HourlyReportModel {
  int? status;
  String? message;
  dynamic data;

  HourlyReportModel({this.status, this.message, this.data});

  HourlyReportModel.fromJson(Map<String, dynamic> json) {
    status = json['status'];
    message = json['message'];

    if (json['data'] == null || json['data'] is List && json['data'].isEmpty) {
      data = "";
    } else {
      data = json['data'];
    }
  }
}
