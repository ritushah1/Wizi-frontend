class AttendanceLogModel {
  AttendanceLogModel({
    required this.status,
    required this.data,
  });
  late final int status;
  late final List<Data> data;

  AttendanceLogModel.fromJson(Map<String, dynamic> json) {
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
    required this.attendanceLogID,
    required this.userMasterID,
    required this.logDateTime,
    required this.direction,
    required this.photo,
    required this.attendnaceFrom,
    required this.longitude,
    required this.latitude,
    required this.address,
    this.userMasterUserMasterID,
    required this.AttendanceTransID,
  });
  late final String? attendanceLogID;
  late final String? userMasterID;
  late final String? logDateTime;
  late final String? direction;
  late final String? photo;
  late final String? attendnaceFrom;
  late final String? longitude;
  late final String? latitude;
  late final String? address;
  late final Null userMasterUserMasterID;
  late final String? AttendanceTransID;

  Data.fromJson(Map<String, dynamic> json) {
    attendanceLogID = json['attendanceLogID'];
    userMasterID = json['userMasterID'];
    logDateTime = json['logDateTime'];
    direction = json['direction'] == null ? "" : json['direction'];
    photo = json['photo'] == null ? "" : json['photo'];
    attendnaceFrom = json['attendnaceFrom'];
    longitude = json['longitude'] == null ? "" : json['longitude'];
    latitude = json['latitude'] == null ? "" : json['latitude'];
    address = json['address'] == null ? "" : json['address'];
    userMasterUserMasterID = null;
    AttendanceTransID = json['AttendanceTransID'];
  }

  Map<String, dynamic> toJson() {
    final _data = <String, dynamic>{};
    _data['attendanceLogID'] = attendanceLogID;
    _data['userMasterID'] = userMasterID;
    _data['logDateTime'] = logDateTime;
    _data['direction'] = direction;
    _data['photo'] = photo;
    _data['attendnaceFrom'] = attendnaceFrom;
    _data['longitude'] = longitude;
    _data['latitude'] = latitude;
    _data['address'] = address;
    _data['userMasterUserMasterID'] = userMasterUserMasterID;
    _data['AttendanceTransID'] = AttendanceTransID;
    return _data;
  }
}
