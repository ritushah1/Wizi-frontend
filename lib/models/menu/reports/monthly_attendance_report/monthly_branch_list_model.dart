class UserListDateMonthWiseModel {
  int? status;
  List<DateWiseUser>? data;
  int? totalcount;

  UserListDateMonthWiseModel({this.status, this.data, this.totalcount});

  UserListDateMonthWiseModel.fromJson(Map<String, dynamic> json) {
    status = json['status'];
    if (json['data'] != null) {
      data = <DateWiseUser>[];
      json['data'].forEach((v) {
        data!.add(new DateWiseUser.fromJson(v));
      });
    }
    totalcount = json['totalcount'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['status'] = this.status;

    data['totalcount'] = this.totalcount;
    return data;
  }
}

class DateWiseUser {
  int? userMasterID;
  String? userMasterDisplayName;
  bool? isSelected;

  DateWiseUser({
    this.userMasterID,
    this.userMasterDisplayName,
    this.isSelected,
  });

  DateWiseUser.fromJson(Map<String, dynamic> json) {
    userMasterID = json['userMasterID'];
    userMasterDisplayName = json['userMaster.displayName'];
    isSelected = false;
  }
}
