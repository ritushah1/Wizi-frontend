class ShiftRoasterSubmitModel {
  int? status;
  String? message;
  int? addedCount;

  ShiftRoasterSubmitModel({this.status, this.message, this.addedCount});

  ShiftRoasterSubmitModel.fromJson(Map<String, dynamic> json) {
    status = json['status'];
    message = json['message'];
    addedCount = json['addedCount'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['status'] = this.status;
    data['message'] = this.message;
    data['addedCount'] = this.addedCount;
    return data;
  }
}
