class EmployeeShiftReport {
  final int status;
  final String message;
  final EmployeeShiftData data;

  EmployeeShiftReport({
    required this.status,
    required this.message,
    required this.data,
  });

  factory EmployeeShiftReport.fromJson(Map<String, dynamic> json) {
    return EmployeeShiftReport(
      status: json['status'],
      message: json['message'],
      data: EmployeeShiftData.fromJson(json['data']),
    );
  }
}

class EmployeeShiftData {
  final List<EmployeeRow> rows;
  final int count;
  final List<String> datesArray;

  EmployeeShiftData({
    required this.rows,
    required this.count,
    required this.datesArray,
  });

  factory EmployeeShiftData.fromJson(Map<String, dynamic> json) {
    return EmployeeShiftData(
      rows: (json['rows'] as List).map((e) => EmployeeRow.fromJson(e)).toList(),
      count: json['count'],
      datesArray: List<String>.from(json['datesArray']),
    );
  }
}

class EmployeeRow {
  final int userMasterID;
  final String? displayName;
  final String? userNumber;
  final String? companyName;
  final String? employeeCode;
  final String? designationName;
  final String? departmentName;
  final String? branchName;

  /// Dynamic date keys
  final Map<String, ShiftInfo> shifts;

  EmployeeRow({
    required this.userMasterID,
    this.displayName,
    this.userNumber,
    this.companyName,
    this.employeeCode,
    this.designationName,
    this.departmentName,
    this.branchName,
    required this.shifts,
  });

  factory EmployeeRow.fromJson(Map<String, dynamic> json) {
    final shiftMap = <String, ShiftInfo>{};

    json.forEach((key, value) {
      if (RegExp(r'^\d{2}-\d{2}-\d{4}$').hasMatch(key)) {
        shiftMap[key] = ShiftInfo.fromJson(value);
      }
    });

    return EmployeeRow(
      userMasterID: json['userMasterID'],
      displayName: json['displayName'],
      userNumber: json['userNumber'],
      companyName: json['companyName'],
      employeeCode: json['employeeCode'],
      designationName: json['designationName'],
      departmentName: json['departmentName'],
      branchName: json['branchName'],
      shifts: shiftMap,
    );
  }
}

class ShiftInfo {
  final String? roaster;
  final String? employeeShift;

  ShiftInfo({
    this.roaster,
    this.employeeShift,
  });

  factory ShiftInfo.fromJson(Map<String, dynamic> json) {
    return ShiftInfo(
      roaster: json['roaster'],
      employeeShift: json['employeeShift'],
    );
  }
}
