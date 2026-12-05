class BiometricStatusModel {
  int status;
  OnlineData online;
  List<OfflineData> offline;

  BiometricStatusModel({
    required this.status,
    required this.online,
    required this.offline,
  });

  factory BiometricStatusModel.fromJson(Map<String, dynamic> json) {
    return BiometricStatusModel(
      status: int.parse(json['status']),
      online: OnlineData.fromJson(json['online']),
      offline: (json['offline'] as List)
          .map((item) => OfflineData.fromJson(item))
          .toList(),
    );
  }
}

class OnlineData {
  Map<String, OnlineRecord> serials;

  OnlineData({required this.serials});

  factory OnlineData.fromJson(Map<String, dynamic> json) {
    var serialMap = <String, OnlineRecord>{};

    json.forEach((key, value) {
      serialMap[key] = OnlineRecord.fromJson(value);
    });

    return OnlineData(serials: serialMap);
  }
}

class OnlineRecord {
  String ret;
  String sn;
  bool result;
  int count;
  int from;
  int to;
  List<UserRecord> record;

  OnlineRecord({
    required this.ret,
    required this.sn,
    required this.result,
    required this.count,
    required this.from,
    required this.to,
    required this.record,
  });

  factory OnlineRecord.fromJson(Map<String, dynamic> json) {
    return OnlineRecord(
      ret: json['ret'],
      sn: json['sn'],
      result: json['result'],
      count: json['count'],
      from: json['from'],
      to: json['to'],
      record: (json['record'] as List)
          .map((item) => UserRecord.fromJson(item))
          .toList(),
    );
  }
}

class UserRecord {
  int enrollid;
  String admin;
  List<int> backupnum;

  UserRecord({
    required this.enrollid,
    required this.admin,
    required this.backupnum,
  });

  factory UserRecord.fromJson(Map<String, dynamic> json) {
    return UserRecord(
      enrollid: json['enrollid'],
      admin: json['admin'],
      backupnum: List<int>.from(json['backupnum']),
    );
  }
}

class OfflineData {
  String sn;
  String error;

  OfflineData({
    required this.sn,
    required this.error,
  });

  factory OfflineData.fromJson(Map<String, dynamic> json) {
    return OfflineData(
      sn: json['sn'],
      error: json['error'],
    );
  }
}
