class BranchDesignationEmployeeCountModel {
  final int? status;
  final List<String> headings;
  final List<BranchDesignationEmployeeCountData> data;
  final BranchDesignationEmployeeCountTotal? total;
  final int totalCount;
  final String? message;

  BranchDesignationEmployeeCountModel({
    this.status,
    this.headings = const [],
    this.data = const [],
    this.total,
    this.totalCount = 0,
    this.message,
  });

  factory BranchDesignationEmployeeCountModel.fromJson(Map<String, dynamic> json) {
    return BranchDesignationEmployeeCountModel(
      status: json['status'] as int?,
      headings: (json['headings'] as List<dynamic>? ?? const [])
          .map((heading) => heading.toString())
          .toList(),
      data: (json['data'] as List<dynamic>? ?? const [])
          .map((item) => BranchDesignationEmployeeCountData.fromJson(item as Map<String, dynamic>))
          .toList(),
      total: json['total'] is Map<String, dynamic>
          ? BranchDesignationEmployeeCountTotal.fromJson(json['total'] as Map<String, dynamic>)
          : null,
      totalCount: (json['totalCount'] as num?)?.toInt() ?? 0,
      message: json['message']?.toString(),
    );
  }
}

class BranchDesignationEmployeeCountData {
  final String branch;
  final String designation;
  final int employeeCount;

  BranchDesignationEmployeeCountData({
    required this.branch,
    required this.designation,
    required this.employeeCount,
  });

  factory BranchDesignationEmployeeCountData.fromJson(Map<String, dynamic> json) {
    return BranchDesignationEmployeeCountData(
      branch: json['Branch']?.toString() ?? '',
      designation: json['Designation']?.toString() ?? '',
      employeeCount: (json['Employee Count'] as num?)?.toInt() ?? 0,
    );
  }
}

class BranchDesignationEmployeeCountTotal {
  final int employeeCount;

  BranchDesignationEmployeeCountTotal({required this.employeeCount});

  factory BranchDesignationEmployeeCountTotal.fromJson(Map<String, dynamic> json) {
    return BranchDesignationEmployeeCountTotal(
      employeeCount: (json['Employee Count'] as num?)?.toInt() ?? 0,
    );
  }
}
