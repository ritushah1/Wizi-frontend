class UserAuthList {
  int? status;
  List<UserList>? data;
  UserAuthList({this.status, this.data});

  UserAuthList.fromJson(Map<String, dynamic> json) {
    status = json['status'];
    if (json['data'] != null) {
      data = <UserList>[];
      json['data'].forEach((v) {
        data!.add(new UserList.fromJson(v));
      });
    }
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['status'] = this.status;

    if (this.data != null) {
      data['data'] = this.data!.map((v) => v.toJson()).toList();
    }
    return data;
  }
}

class UserList {
  bool? isSelected;
  int? userMasterID;
  String? userName;
  String? number;

  UserList({this.userMasterID, this.userName, this.number, this.isSelected});

  UserList.fromJson(Map<String, dynamic> json) {
    userMasterID = json['userMasterID'];
    userName = json['userName'];
    number = json['Number'];
    isSelected = false;
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['userMasterID'] = this.userMasterID;
    data['userName'] = this.userName;
    data['Number'] = this.number;
    return data;
  }
}
