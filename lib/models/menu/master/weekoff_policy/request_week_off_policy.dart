class RequestWeekOffPolicyModel {
  String? weekOffPolicyID;
  String? weekOffPolicyName;
  String? description;
  List<WeekOffOptions>? weekOffOptions;
  int? companyMasterID;
  String? status;
  String? createBy;
  String? createByIp;

  RequestWeekOffPolicyModel(
      {this.weekOffPolicyID,
      this.weekOffPolicyName,
      this.description,
      this.weekOffOptions,
      this.companyMasterID,
      this.status,
      this.createBy,
      this.createByIp});

  RequestWeekOffPolicyModel.fromJson(Map<String, dynamic> json) {
    weekOffPolicyID = json['weekOffPolicyID'];
    weekOffPolicyName = json['weekOffPolicyName'];
    description = json['description'];
    if (json['weekOffOptions'] != null) {
      weekOffOptions = <WeekOffOptions>[];
      json['weekOffOptions'].forEach((v) {
        weekOffOptions!.add(new WeekOffOptions.fromJson(v));
      });
    }
    companyMasterID = json['companyMasterID'];
    status = json['status'];
    createBy = json['createBy'];
    createByIp = json['createByIp'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['weekOffPolicyID'] = this.weekOffPolicyID;
    data['weekOffPolicyName'] = this.weekOffPolicyName;
    data['description'] = this.description;
    if (this.weekOffOptions != null) {
      data['weekOffOptions'] = this.weekOffOptions!.map((v) => v.toJson()).toList();
    }
    data['companyMasterID'] = this.companyMasterID;
    data['status'] = this.status;
    data['createBy'] = this.createBy;
    data['createByIp'] = this.createByIp;
    return data;
  }
}

class WeekOffOptions {
  String? day;
  List<Options>? options;

  WeekOffOptions({this.day, this.options});

  WeekOffOptions.fromJson(Map<String, dynamic> json) {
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
