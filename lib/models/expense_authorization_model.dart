class ExpenseAuthorizationStatus {
  ExpenseAuthorizationStatus({
    required this.status,
    required this.data,
  });
  late final int status;
  late final List<Data> data;

  ExpenseAuthorizationStatus.fromJson(Map<String, dynamic> json) {
    status = json['status'];
    data = List.from(json['data']).map((e) => Data.fromJson(e)).toList();
  }

  Map<String, dynamic> toJson() {
    final _data = <String, dynamic>{};
    _data['status'] = status;
    _data['data'] = data.map((e) => e.toJson()).toList();
    return _data;
  }
}

class Data {
  Data({
    required this.authstatus,
    required this.remarks,
    required this.username,
  });
  late final int? authstatus;
  late final String? remarks;
  late final String? username;

  Data.fromJson(Map<String, dynamic> json) {
    authstatus = json['authstatus'];
    remarks = json['remarks'] ?? "";

    username = json['username'];
  }

  Map<String, dynamic> toJson() {
    final _data = <String, dynamic>{};

    _data['authstatus'] = authstatus;
    _data['remarks'] = remarks;

    _data['username'] = username;
    return _data;
  }
}
