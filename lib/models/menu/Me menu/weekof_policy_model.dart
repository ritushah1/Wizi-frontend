class WeekOfPolicyModel {
  int? status;
  Data? data;

  WeekOfPolicyModel({this.status, this.data});

  WeekOfPolicyModel.fromJson(Map<String, dynamic> json) {
    status = json['status'];
    data = json['data'] != null ? new Data.fromJson(json['data']) : null;
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['status'] = this.status;
    if (this.data != null) {
      data['data'] = this.data!.toJson();
    }
    return data;
  }
}

class Data {
  int? weekOffPolicyID;
  int? companyMasterID;
  String? createBy;
  List<WeekOffOptions>? weekOffOptions;
  bool? noWeekoffPolicy;

  Data(
      {this.weekOffPolicyID,
      this.companyMasterID,
      this.createBy,
      this.weekOffOptions,
      this.noWeekoffPolicy});

  Data.fromJson(Map<String, dynamic> json) {
    weekOffPolicyID = json['weekOffPolicyID'];
    companyMasterID = json['companyMasterID'];
    createBy = json['createBy'];
    if (json['weekOffOptions'] != null) {
      weekOffOptions = <WeekOffOptions>[];
      json['weekOffOptions'].forEach((v) {
        weekOffOptions!.add(new WeekOffOptions.fromJson(v));
      });
    }
    noWeekoffPolicy = json['noWeekoffPolicy'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['weekOffPolicyID'] = this.weekOffPolicyID;
    data['companyMasterID'] = this.companyMasterID;
    data['createBy'] = this.createBy;
    if (this.weekOffOptions != null) {
      data['weekOffOptions'] = this.weekOffOptions!.map((v) => v.toJson()).toList();
    }
    data['noWeekoffPolicy'] = this.noWeekoffPolicy;
    return data;
  }
}

class WeekOffOptions {
  int? weekOffOptionsID;
  int? weekOffPolicyID;
  String? day;
  List<Options>? options;

  WeekOffOptions({
    this.weekOffOptionsID,
    this.weekOffPolicyID,
    this.day,
    this.options,
  });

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
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['weekOffOptionsID'] = this.weekOffOptionsID;
    data['weekOffPolicyID'] = this.weekOffPolicyID;
    data['day'] = this.day;
    if (this.options != null) {
      data['options'] = this.options!.map((v) => v.toJson()).toList();
    }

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
