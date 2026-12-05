class AddWeekoffPolicyModel {
  int? status;
  List<Data>? data;
  int? totalcount;

  AddWeekoffPolicyModel({this.status, this.data, this.totalcount});

  AddWeekoffPolicyModel.fromJson(Map<String, dynamic> json) {
    status = json['status'];
    if (json['data'] != null) {
      data = <Data>[];
      json['data'].forEach((v) {
        data!.add(new Data.fromJson(v));
      });
    }
    totalcount = json['totalcount'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['status'] = this.status;
    if (this.data != null) {
      data['data'] = this.data!.map((v) => v.toJson()).toList();
    }
    data['totalcount'] = this.totalcount;
    return data;
  }
}

class Data {
  int? weekOffPolicyID;
  String? weekOffPolicyName;
  String? description;
  int? companyMasterID;
  String? status;
  String? createBy;
  String? createByIp;
  String? createdAt;
  String? updatedAt;
  List<WeekOffOptions>? weekOffOptions;

  Data(
      {this.weekOffPolicyID,
      this.weekOffPolicyName,
      this.description,
      this.companyMasterID,
      this.status,
      this.createBy,
      this.createByIp,
      this.createdAt,
      this.updatedAt,
      this.weekOffOptions});

  Data.fromJson(Map<String, dynamic> json) {
    weekOffPolicyID = json['weekOffPolicyID'];
    weekOffPolicyName = json['weekOffPolicyName'];
    description = json['description'];
    companyMasterID = json['companyMasterID'];
    status = json['status'];
    createBy = json['createBy'];
    createByIp = json['createByIp'];
    createdAt = json['createdAt'];
    updatedAt = json['updatedAt'];
    if (json['weekOffOptions'] != null) {
      weekOffOptions = <WeekOffOptions>[];
      json['weekOffOptions'].forEach((v) {
        weekOffOptions!.add(new WeekOffOptions.fromJson(v));
      });
    }
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['weekOffPolicyID'] = this.weekOffPolicyID;
    data['weekOffPolicyName'] = this.weekOffPolicyName;
    data['description'] = this.description;
    data['companyMasterID'] = this.companyMasterID;
    data['status'] = this.status;
    data['createBy'] = this.createBy;

    data['createByIp'] = this.createByIp;

    data['createdAt'] = this.createdAt;
    data['updatedAt'] = this.updatedAt;
    if (this.weekOffOptions != null) {
      data['weekOffOptions'] = this.weekOffOptions!.map((v) => v.toJson()).toList();
    }
    return data;
  }
}

class WeekOffOptions {
  int? weekOffOptionsID;
  int? weekOffPolicyID;
  String? day;
  List<Options>? options;
  String? createdAt;
  String? updatedAt;

  WeekOffOptions(
      {this.weekOffOptionsID,
      this.weekOffPolicyID,
      this.day,
      this.options,
      this.createdAt,
      this.updatedAt});

  WeekOffOptions.fromJson(Map<String, dynamic> json) {
    weekOffOptionsID = json['weekOffOptionsID'];
    weekOffPolicyID = json['weekOffPolicyID'];
    day = json['day'];
    if (json['options'] != null) {
      options = <Options>[];
      json['options'].forEach((v) {
        options!.add(new Options.fromJson(v));
      });
    }
    createdAt = json['createdAt'];
    updatedAt = json['updatedAt'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['weekOffOptionsID'] = this.weekOffOptionsID;
    data['weekOffPolicyID'] = this.weekOffPolicyID;
    data['day'] = this.day;
    if (this.options != null) {
      data['options'] = this.options!.map((v) => v.toJson()).toList();
    }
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
