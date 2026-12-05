class ShiftWiseAttendanceModel {
  final int status;
  final String message;
  final List<Data> data;
  final int totalCount;

  ShiftWiseAttendanceModel({
    required this.status,
    required this.message,
    required this.data,
    required this.totalCount,
  });

  factory ShiftWiseAttendanceModel.fromJson(Map<String, dynamic> json) {
    var list = json['data'] as List;
    List<Data> dataList = list.map((i) => Data.fromJson(i)).toList();

    return ShiftWiseAttendanceModel(
      status: json['status'],
      message: json['message'],
      data: dataList,
      totalCount: json['totalcount'],
    );
  }
}

class Data {
  final String shiftName;
  final Map<String, int> dates;

  Data({
    required this.shiftName,
    required this.dates,
  });

  factory Data.fromJson(Map<String, dynamic> json) {
    Map<String, int> datesMap = {};
    json.forEach((key, value) {
      if (key != 'Shift Name') {
        datesMap[key] = value is int ? value : 0;
      }
    });

    return Data(
      shiftName: json['Shift Name'] ?? '',
      dates: datesMap,
    );
  }
}
