class AttendanceDateWiseModel {
  final int? status;
  final AttendanceDateWiseData? data;
  final String? message;

  AttendanceDateWiseModel({this.status, this.data, this.message});

  factory AttendanceDateWiseModel.fromJson(Map<String, dynamic> json) {
    return AttendanceDateWiseModel(
      status: json['status'] as int?,
      data: json['data'] != null ? AttendanceDateWiseData.fromJson(json['data'] as Map<String, dynamic>) : null,
      message: json['message']?.toString(),
    );
  }
}

class AttendanceDateWiseData {
  final bool showPresent;
  final bool showHalfDay;
  final bool showAbsent;
  final bool showWeekoff;
  final bool showHoliday;
  final bool showPresentOnWeekoff;
  final bool showPresentOnHoliday;
  final bool showApprovedLeave;
  final bool showPendingLeave;
  final bool showApprovedOD;
  final bool showPendingOD;
  final List<AttendanceDateWiseEntry> dateWiseData;

  AttendanceDateWiseData({
    required this.showPresent,
    required this.showHalfDay,
    required this.showAbsent,
    required this.showWeekoff,
    required this.showHoliday,
    required this.showPresentOnWeekoff,
    required this.showPresentOnHoliday,
    required this.showApprovedLeave,
    required this.showPendingLeave,
    required this.showApprovedOD,
    required this.showPendingOD,
    required this.dateWiseData,
  });

  factory AttendanceDateWiseData.fromJson(Map<String, dynamic> json) {
    return AttendanceDateWiseData(
      showPresent: json['showPresent'] as bool? ?? false,
      showHalfDay: json['showHalfDay'] as bool? ?? false,
      showAbsent: json['showAbsent'] as bool? ?? false,
      showWeekoff: json['showWeekoff'] as bool? ?? false,
      showHoliday: json['showHoliday'] as bool? ?? false,
      showPresentOnWeekoff: json['showPresentOnWeekoff'] as bool? ?? false,
      showPresentOnHoliday: json['showPresentOnHoliday'] as bool? ?? false,
      showApprovedLeave: json['showApprovedLeave'] as bool? ?? false,
      showPendingLeave: json['showPendingLeave'] as bool? ?? false,
      showApprovedOD: json['showApprovedOD'] as bool? ?? false,
      showPendingOD: json['showPendingOD'] as bool? ?? false,
      dateWiseData: (json['dateWiseData'] as List<dynamic>? ?? [])
          .map((e) => AttendanceDateWiseEntry.fromJson(e as Map<String, dynamic>))
          .toList(),
    );
  }
}

class AttendanceDateWiseEntry {
  final String attendanceDate;
  final String formattedDate;
  final int p;
  final int hfd;
  final int a;
  final int w;
  final int h;
  final int presentOnWeekoff;
  final int presentOnHoliday;
  final int approvedLeave;
  final int pendingLeave;
  final int approvedOD;
  final int pendingOD;

  AttendanceDateWiseEntry({
    required this.attendanceDate,
    required this.formattedDate,
    required this.p,
    required this.hfd,
    required this.a,
    required this.w,
    required this.h,
    required this.presentOnWeekoff,
    required this.presentOnHoliday,
    required this.approvedLeave,
    required this.pendingLeave,
    required this.approvedOD,
    required this.pendingOD,
  });

  factory AttendanceDateWiseEntry.fromJson(Map<String, dynamic> json) {
    return AttendanceDateWiseEntry(
      attendanceDate: json['attendanceDate']?.toString() ?? '',
      formattedDate: json['formattedDate']?.toString() ?? '',
      p: (json['P'] as num?)?.toInt() ?? 0,
      hfd: (json['HFD'] as num?)?.toInt() ?? 0,
      a: (json['A'] as num?)?.toInt() ?? 0,
      w: (json['W'] as num?)?.toInt() ?? 0,
      h: (json['H'] as num?)?.toInt() ?? 0,
      presentOnWeekoff: (json['Present On Weekoff'] as num?)?.toInt() ?? 0,
      presentOnHoliday: (json['Present On Holiday'] as num?)?.toInt() ?? 0,
      approvedLeave: (json['Approved Leave'] as num?)?.toInt() ?? 0,
      pendingLeave: (json['Pending Leave'] as num?)?.toInt() ?? 0,
      approvedOD: (json['Approved OD'] as num?)?.toInt() ?? 0,
      pendingOD: (json['Pending OD'] as num?)?.toInt() ?? 0,
    );
  }
}
