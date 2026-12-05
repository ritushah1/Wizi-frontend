class AttendanceSummaryModel {
  int? status;
  List<Data>? data;
  String? message;

  AttendanceSummaryModel({this.status, this.data, this.message});

  AttendanceSummaryModel.fromJson(Map<String, dynamic> json) {
    status = json['status'];
    if (json['data'] != null) {
      data = <Data>[];
      json['data'].forEach((v) {
        data!.add(new Data.fromJson(v));
      });
    }
    message = json['message'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['status'] = this.status;
    if (this.data != null) {
      data['data'] = this.data!.map((v) => v.toJson()).toList();
    }
    data['message'] = this.message;
    return data;
  }
}

class Data {
  String? month;
  List<UserLeave>? userLeave;

  Data({ this.month, this.userLeave});

  Data.fromJson(Map<String, dynamic> json) {
    month = json['month'];
    if (json['user_leave'] != null && json['user_leave'] != '') {
      userLeave = <UserLeave>[];
      json['user_leave'].forEach((v) {
        userLeave!.add(new UserLeave.fromJson(v));
      });
    }else{
      userLeave = [];
    }
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['month'] = this.month;
    if (this.userLeave != null) {
      data['user_leave'] = this.userLeave!.map((v) => v.toJson()).toList();
    }
    return data;
  }
}

class UserLeave {
  String? leaveDec;
  String? leaveName;
  dynamic values;
  UserLeave({this.leaveDec,this.leaveName, this.values});

  UserLeave.fromJson(Map<String, dynamic> json) {
    leaveDec = json['leave_dec'];
    leaveName = json['leave_name'];
    values = json['values'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['leave_dec'] = this.leaveDec;
    data['leave_name'] = this.leaveName;
    data['values'] = this.values;
    return data;
  }
}
