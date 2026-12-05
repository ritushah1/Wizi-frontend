class MyTeamStructureModel {
  int? status;
  String? message;
  List<Data>? data;

  MyTeamStructureModel({this.status, this.message, this.data});

  MyTeamStructureModel.fromJson(Map<String, dynamic> json) {
    status = json['status'];
    message = json['message'];
    if (json['data'] != null) {
      data = <Data>[];
      json['data'].forEach((v) {
        data!.add(new Data.fromJson(v));
      });
    }
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['status'] = this.status;
    data['message'] = this.message;
    if (this.data != null) {
      data['data'] = this.data!.map((v) => v.toJson()).toList();
    }
    return data;
  }
}

class Data {
  dynamic userMasterID;
  String? name;
  String? photo;
  String? title;
  List<Children>? children;

  Data({this.userMasterID, this.name, this.photo, this.title, this.children});

  Data.fromJson(Map<String, dynamic> json) {
    userMasterID = json['userMasterID'];
    name = json['name'];
    photo = json['photo'];
    title = json['title'];
    if (json['children'] != null) {
      children = <Children>[];
      json['children'].forEach((v) {
        children!.add(new Children.fromJson(v));
      });
    }
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['userMasterID'] = this.userMasterID;
    data['name'] = this.name;
    data['photo'] = this.photo;
    data['title'] = this.title;
    if (this.children != null) {
      data['children'] = this.children!.map((v) => v.toJson()).toList();
    }
    return data;
  }
}

class Children {
  int? userMasterID;
  String? name;
  String? photo;
  String? title;
  List<Children>? children;

  Children({this.userMasterID, this.name, this.photo, this.title, this.children});

  Children.fromJson(Map<String, dynamic> json) {
    userMasterID = json['userMasterID'];
    name = json['name'];
    photo = json['photo'];
    title = json['title'];
    if (json['children'] != null) {
      children = <Children>[];
      json['children'].forEach((v) {
        children!.add(new Children.fromJson(v));
      });
    }
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['userMasterID'] = this.userMasterID;
    data['name'] = this.name;
    data['photo'] = this.photo;
    data['title'] = this.title;
    if (this.children != null) {
      data['children'] = this.children!.map((v) => v.toJson()).toList();
    }
    return data;
  }
}
