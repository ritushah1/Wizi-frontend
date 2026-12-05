class AddWeekOffPolicyModel {
  int? status;
  String? message;
  Data? data;

  AddWeekOffPolicyModel({this.status, this.message, this.data});

  AddWeekOffPolicyModel.fromJson(Map<String, dynamic> json) {
    status = json['status'];
    message = json['message'];
    data = json['data'] != null ? new Data.fromJson(json['data']) : null;
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['status'] = this.status;
    data['message'] = this.message;
    if (this.data != null) {
      data['data'] = this.data!.toJson();
    }
    return data;
  }
}

class Data {
  String? status;
  int? weekOffPolicyID;
  String? weekOffPolicyName;
  String? description;
  int? companyMasterID;
  String? createBy;
  String? createByIp;
  String? updatedAt;
  String? weekoffType;
  String? createdAt;
  List<WeekOffOptions>? weekOffOptions;

  Data(
      {this.status,
      this.weekOffPolicyID,
      this.weekOffPolicyName,
      this.description,
      this.companyMasterID,
      this.createBy,
      this.createByIp,
      this.weekoffType,
      this.updatedAt,
      this.createdAt,
      this.weekOffOptions});

  Data.fromJson(Map<String, dynamic> json) {
    status = json['status'];
    weekOffPolicyID = json['weekOffPolicyID'];
    weekOffPolicyName = json['weekOffPolicyName'];
    description = json['description'];
    companyMasterID = json['companyMasterID'];
    createBy = json['createBy'];
    createByIp = json['createByIp'];
    updatedAt = json['updatedAt'];
    createdAt = json['createdAt'];
    weekoffType = json['weekoffType'];
    if (json['weekOffOptions'] != null) {
      weekOffOptions = <WeekOffOptions>[];
      json['weekOffOptions'].forEach((v) {
        weekOffOptions!.add(new WeekOffOptions.fromJson(v));
      });
    }
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['status'] = this.status;
    data['weekOffPolicyID'] = this.weekOffPolicyID;
    data['weekOffPolicyName'] = this.weekOffPolicyName;
    data['description'] = this.description;
    data['companyMasterID'] = this.companyMasterID;
    data['createBy'] = this.createBy;
    data['createByIp'] = this.createByIp;
    data['updatedAt'] = this.updatedAt;
    data['createdAt'] = this.createdAt;
    data['weekoffType'] = this.weekoffType;
    if (this.weekOffOptions != null) {
      data['weekOffOptions'] = this.weekOffOptions!.map((v) => v.toJson()).toList();
    }
    return data;
  }
}

class WeekOffOptions {
  int? weekOffOptionsID;
  String? day;
  List<Options>? options;
  int? weekOffPolicyID;
  String? createdAt;
  String? updatedAt;

  WeekOffOptions(
      {this.weekOffOptionsID,
      this.day,
      this.options,
      this.weekOffPolicyID,
      this.createdAt,
      this.updatedAt});

  WeekOffOptions.fromJson(Map<String, dynamic> json) {
    weekOffOptionsID = json['weekOffOptionsID'];
    day = json['day'];
    if (json['options'] != null) {
      options = <Options>[];
      json['options'].forEach((v) {
        options!.add(new Options.fromJson(v));
      });
    }
    weekOffPolicyID = json['weekOffPolicyID'];
    createdAt = json['createdAt'];
    updatedAt = json['updatedAt'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['weekOffOptionsID'] = this.weekOffOptionsID;
    data['day'] = this.day;
    if (this.options != null) {
      data['options'] = this.options!.map((v) => v.toJson()).toList();
    }
    data['weekOffPolicyID'] = this.weekOffPolicyID;
    data['createdAt'] = this.createdAt;
    data['updatedAt'] = this.updatedAt;
    return data;
  }
}

class Options {
  String? name;
  String? option;

  Options({this.name, this.option});

  Options.fromJson(Map<String, dynamic> json) {
    name = json['name'];
    option = json['option'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['name'] = this.name;
    data['option'] = this.option;
    return data;
  }
}
