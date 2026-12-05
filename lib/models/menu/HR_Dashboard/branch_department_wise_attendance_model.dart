class BranchDepartmentWiseAttendanceModel {
  final int? status;
  final List<String>? headings;
  final List<BranchDepartmentAttendanceData>? data;
  final Map<String, dynamic>? total;
  final int? totalCount;
  final String? message;

  BranchDepartmentWiseAttendanceModel({
    this.status,
    this.headings,
    this.data,
    this.total,
    this.totalCount,
    this.message,
  });

  factory BranchDepartmentWiseAttendanceModel.fromJson(Map<String, dynamic> json) {
    return BranchDepartmentWiseAttendanceModel(
      status: json['status'] as int?,
      headings: List<String>.from(json['headings'] as List<dynamic>? ?? []),
      data: (json['data'] as List<dynamic>? ?? [])
          .map((e) => BranchDepartmentAttendanceData.fromJson(e as Map<String, dynamic>))
          .toList(),
      total: json['total'] as Map<String, dynamic>?,
      totalCount: json['totalCount'] as int?,
      message: json['message']?.toString(),
    );
  }
}

class BranchDepartmentAttendanceData {
  final String branch;
  final String department;
  final int p; // Present
  final int hfd; // Half Day
  final int a; // Absent
  final int w; // Weekly Off
  final int h; // Holiday
  final int presentOnWeekoff;
  final int presentOnHoliday;
  final int approvedLeave;
  final int pendingLeave;
  final int approvedOd;
  final int pendingOd;
  final int total;

  BranchDepartmentAttendanceData({
    required this.branch,
    required this.department,
    required this.p,
    required this.hfd,
    required this.a,
    required this.w,
    required this.h,
    required this.presentOnWeekoff,
    required this.presentOnHoliday,
    required this.approvedLeave,
    required this.pendingLeave,
    required this.approvedOd,
    required this.pendingOd,
    required this.total,
  });

  factory BranchDepartmentAttendanceData.fromJson(Map<String, dynamic> json) {
    return BranchDepartmentAttendanceData(
      branch: json['Branch']?.toString() ?? '',
      department: json['Department']?.toString() ?? '',
      p: (json['P'] as num?)?.toInt() ?? 0,
      hfd: (json['HFD'] as num?)?.toInt() ?? 0,
      a: (json['A'] as num?)?.toInt() ?? 0,
      w: (json['W'] as num?)?.toInt() ?? 0,
      h: (json['H'] as num?)?.toInt() ?? 0,
      presentOnWeekoff: (json['Present On Weekoff'] as num?)?.toInt() ?? 0,
      presentOnHoliday: (json['Present On Holiday'] as num?)?.toInt() ?? 0,
      approvedLeave: (json['Approved Leave'] as num?)?.toInt() ?? 0,
      pendingLeave: (json['Pending Leave'] as num?)?.toInt() ?? 0,
      approvedOd: (json['Approved OD'] as num?)?.toInt() ?? 0,
      pendingOd: (json['Pending OD'] as num?)?.toInt() ?? 0,
      total: (json['Total'] as num?)?.toInt() ?? 0,
    );
  }
}
