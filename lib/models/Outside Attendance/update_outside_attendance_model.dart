class OutsideAttendanceUpdateModel {
  int? status;
  int? msg;

  OutsideAttendanceUpdateModel({this.status, this.msg});

  OutsideAttendanceUpdateModel.fromJson(Map<String, dynamic> json) {
    status = json['status'];
    msg = json['msg'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['status'] = this.status;
    data['msg'] = this.msg;
    return data;
  }
}
