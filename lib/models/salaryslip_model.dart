class SalarySlip_model {
  SalarySlip_model({
    required this.status,
    required this.message,
    required this.data,
  });
  late final int? status;
  late final String? message;
  late final Data? data;

  SalarySlip_model.fromJson(Map<String, dynamic> json) {
    status = json['status'];
    message = json['message'];
    data = json['data'] == null ? null : Data.fromJson(json['data']);
  }

  Map<String, dynamic> toJson() {
    final _data = <String, dynamic>{};
    _data['status'] = status;
    _data['message'] = message;
    _data['data'] = data?.toJson();
    return _data;
  }
}

class Data {
  Data({
    required this.hrSalarySlipID,
    required this.userMasterID,
    required this.salaryYYYYMM,
    required this.path,
    required this.createdAt,
    required this.updatedAt,
  });
  late final String? hrSalarySlipID;
  late final String? userMasterID;
  late final int? salaryYYYYMM;
  late final String path;
  late final String? createdAt;
  late final String? updatedAt;

  Data.fromJson(Map<String, dynamic> json) {
    hrSalarySlipID = json['hrSalarySlipID'];
    userMasterID = json['userMasterID'];
    salaryYYYYMM = json['salaryYYYYMM'];
    path = json['path'];
    createdAt = json['createdAt'];
    updatedAt = json['updatedAt'];
  }

  Map<String, dynamic> toJson() {
    final _data = <String, dynamic>{};
    _data['hrSalarySlipID'] = hrSalarySlipID;
    _data['userMasterID'] = userMasterID;
    _data['salaryYYYYMM'] = salaryYYYYMM;
    _data['path'] = path;
    _data['createdAt'] = createdAt;
    _data['updatedAt'] = updatedAt;
    return _data;
  }
}
