class EmployeeAttritionRatioModel {
  final int? status;
  final EmployeeAttritionRatioData? data;
  final String? message;

  EmployeeAttritionRatioModel({this.status, this.data, this.message});

  factory EmployeeAttritionRatioModel.fromJson(Map<String, dynamic> json) {
    return EmployeeAttritionRatioModel(
      status: json['status'] as int?,
      data: json['data'] is Map<String, dynamic>
          ? EmployeeAttritionRatioData.fromJson(json['data'] as Map<String, dynamic>)
          : null,
      message: json['message']?.toString(),
    );
  }
}

class EmployeeAttritionRatioData {
  final int currentActiveEmployee;
  final int lastMonthJoinedEmployee;
  final int lastMonthLeftEmployee;
  final String lastMonthAttritionRatio;
  final List<AttritionGraphPoint> graphData;

  EmployeeAttritionRatioData({
    required this.currentActiveEmployee,
    required this.lastMonthJoinedEmployee,
    required this.lastMonthLeftEmployee,
    required this.lastMonthAttritionRatio,
    required this.graphData,
  });

  factory EmployeeAttritionRatioData.fromJson(Map<String, dynamic> json) {
    return EmployeeAttritionRatioData(
      currentActiveEmployee: (json['currentActiveEmployee'] as num?)?.toInt() ?? 0,
      lastMonthJoinedEmployee: (json['lastMonthJoinedEmployee'] as num?)?.toInt() ?? 0,
      lastMonthLeftEmployee: (json['lastMonthLeftEmployee'] as num?)?.toInt() ?? 0,
      lastMonthAttritionRatio: json['lastMonthAttritionRatio']?.toString() ?? '0.00',
      graphData: (json['graphData'] as List<dynamic>? ?? [])
          .map((e) => AttritionGraphPoint.fromJson(e as Map<String, dynamic>))
          .toList(),
    );
  }
}

class AttritionGraphPoint {
  final String month;
  final int activeEmployeeCount;
  final double averageEmployee;
  final int joinedEmployeeCount;
  final int leftEmployeeCount;
  final double attritionRatio;
  final int monthStartEmployee;
  final int monthEndEmployee;

  AttritionGraphPoint({
    required this.month,
    required this.activeEmployeeCount,
    required this.averageEmployee,
    required this.joinedEmployeeCount,
    required this.leftEmployeeCount,
    required this.attritionRatio,
    required this.monthStartEmployee,
    required this.monthEndEmployee,
  });

  factory AttritionGraphPoint.fromJson(Map<String, dynamic> json) {
    return AttritionGraphPoint(
      month: json['month']?.toString() ?? '',
      activeEmployeeCount: (json['activeEmployeeCount'] as num?)?.toInt() ?? 0,
      averageEmployee: (json['averageEmployee'] as num?)?.toDouble() ?? 0.0,
      joinedEmployeeCount: (json['joinedEmployeeCount'] as num?)?.toInt() ?? 0,
      leftEmployeeCount: (json['leftEmployeeCount'] as num?)?.toInt() ?? 0,
      attritionRatio: double.tryParse(json['attritionRatio']?.toString() ?? '0') ?? 0.0,
      monthStartEmployee: (json['monthStartEmployee'] as num?)?.toInt() ?? 0,
      monthEndEmployee: (json['monthEndEmployee'] as num?)?.toInt() ?? 0,
    );
  }
}
