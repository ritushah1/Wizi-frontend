class AddedWorkingLocationModel {
  int? status;
  String? message;

  AddedWorkingLocationModel({this.status, this.message});

  AddedWorkingLocationModel.fromJson(Map<String, dynamic> json) {
    status = json['status'];
    message = json['message'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['status'] = this.status;
    data['message'] = this.message;

    return data;
  }
}
