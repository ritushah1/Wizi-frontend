class Mypenalty_model {
  Mypenalty_model({
    required this.status,
    required this.data,
    required this.totalcount,
  });
  late final int status;
  late final List<Data> data;
  late final int totalcount;

  Mypenalty_model.fromJson(Map<String, dynamic> json) {
    status = json['status'];
    data = List.from(json['data']).map((e) => Data.fromJson(e)).toList();
    totalcount = json['totalcount'];
  }

  Map<String, dynamic> toJson() {
    final _data = <String, dynamic>{};
    _data['status'] = status;
    _data['data'] = data.map((e) => e.toJson()).toList();
    _data['totalcount'] = totalcount;
    return _data;
  }
}

class Data {
  Data({
    required this.employeePenaltyID,
    required this.userMasterID,
    required this.penaltyID,
    required this.penaltyDate,
    required this.penaltyAmount,
    required this.description,
    required this.status,
    required this.createBy,
    required this.updateBy,
    required this.createByIp,
    required this.updateByIp,
    required this.createdAt,
    required this.updatedAt,
    required this.penalty,
  });
  late final int? employeePenaltyID;
  late final int? userMasterID;
  late final int? penaltyID;
  late final String? penaltyDate;
  late final String? penaltyAmount;
  late final String? description;
  late final int? status;
  late final String? createBy;
  late final String? updateBy;
  late final String? createByIp;
  late final String? updateByIp;
  late final String? createdAt;
  late final String? updatedAt;
  late final Penalty penalty;
  String? attachment;

  Data.fromJson(Map<String, dynamic> json) {
    employeePenaltyID = json['employeePenaltyID'];
    userMasterID = json['userMasterID'];
    penaltyID = json['penaltyID'];
    penaltyDate = json['penaltyDate'];
    penaltyAmount = json['penaltyAmount'];
    description = json['description'];
    status = json['status'];
    createBy = json['createByIp'] == null ? "" : json['createByIp'];
    updateBy = json["updateBy"] == null ? "" : json["updateBy"];
    createByIp = json['createByIp'] == null ? "" : json['createByIp'];
    updateByIp = json['updateByIp'] == null ? "" : json["updateByIp"];
    createdAt = json['createdAt'] == null ? "" : json['createdAt'];
    updatedAt = json['updatedAt'] == null ? "" : json['updatedAt'];
    attachment = json['attachment'];
    penalty = Penalty.fromJson(json['penalty']);
  }

  Map<String, dynamic> toJson() {
    final _data = <String, dynamic>{};
    _data['employeePenaltyID'] = employeePenaltyID;
    _data['userMasterID'] = userMasterID;
    _data['penaltyID'] = penaltyID;
    _data['penaltyDate'] = penaltyDate;
    _data['penaltyAmount'] = penaltyAmount;
    _data['description'] = description;
    _data['status'] = status;
    _data['createBy'] = createBy;
    _data['updateBy'] = updateBy;
    _data['createByIp'] = createByIp;
    _data['updateByIp'] = updateByIp;
    _data['createdAt'] = createdAt;
    _data['updatedAt'] = updatedAt;
    _data['attachment'] = attachment;
    _data['penalty'] = penalty.toJson();
    return _data;
  }
}

class Penalty {
  Penalty({
    required this.penaltyID,
    required this.penaltyName,
    required this.penaltyAmount,
    required this.deductionFromSalary,
    required this.status,
    required this.createBy,
    this.updateBy,
    required this.createByIp,
    this.updateByIp,
    required this.createdAt,
    required this.updatedAt,
    required this.companyMasterID,
  });
  late final int? penaltyID;
  late final String? penaltyName;
  late final dynamic penaltyAmount;
  late final bool? deductionFromSalary;
  late final int? status;
  late final String? createBy;
  late final Null updateBy;
  late final String? createByIp;
  late final Null updateByIp;
  late final String? createdAt;
  late final String? updatedAt;
  late final int? companyMasterID;

  Penalty.fromJson(Map<String, dynamic> json) {
    penaltyID = json['penaltyID'];
    penaltyName = json['penaltyName'];
    penaltyAmount = json['penaltyAmount'];
    deductionFromSalary = json['deductionFromSalary'];
    status = json['status'];
    createBy = json['createBy'];
    updateBy = null;
    createByIp = json['createByIp'] == null ? "" : json['createByIp'];
    updateByIp = null;
    createdAt = json['createdAt'] == null ? "" : json['createdAt'];
    updatedAt = json['updatedAt'] == null ? "" : json['updatedAt'];
    companyMasterID = json['companyMasterID'];
  }

  Map<String, dynamic> toJson() {
    final _data = <String, dynamic>{};
    _data['penaltyID'] = penaltyID;
    _data['penaltyName'] = penaltyName;
    _data['penaltyAmount'] = penaltyAmount;
    _data['deductionFromSalary'] = deductionFromSalary;
    _data['status'] = status;
    _data['createBy'] = createBy;
    _data['updateBy'] = updateBy;
    _data['createByIp'] = createByIp;
    _data['updateByIp'] = updateByIp;
    _data['createdAt'] = createdAt;
    _data['updatedAt'] = updatedAt;
    _data['companyMasterID'] = companyMasterID;
    return _data;
  }
}
