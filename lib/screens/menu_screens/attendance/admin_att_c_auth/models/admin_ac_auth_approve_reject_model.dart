class AdminAcAuthApproveRejectRequest {
  List<int>? attendanceCorrectionRequestId;
  int? authstatus;
  String? rejectionRemarks;

  AdminAcAuthApproveRejectRequest({
    this.attendanceCorrectionRequestId,
    this.authstatus,
    this.rejectionRemarks,
  });

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['attendanceCorrectionRequestId'] = attendanceCorrectionRequestId;
    data['authstatus'] = authstatus;
    data['rejectionRemarks'] = rejectionRemarks ?? '';
    return data;
  }
}

class AdminAcAuthApproveRejectResponse {
  int? status;
  String? message;
  List<SkippedUser>? skippedUser;
  int? skippedCount;
  int? authorizedCount;
  int? totalRequests;

  AdminAcAuthApproveRejectResponse({
    this.status,
    this.message,
    this.skippedUser,
    this.skippedCount,
    this.authorizedCount,
    this.totalRequests,
  });

  AdminAcAuthApproveRejectResponse.fromJson(Map<String, dynamic> json) {
    status = json['status'];
    message = json['message'];
    if (json['skippedUser'] != null) {
      skippedUser = <SkippedUser>[];
      json['skippedUser'].forEach((v) {
        skippedUser!.add(SkippedUser.fromJson(v));
      });
    }
    skippedCount = json['skippedCount'];
    authorizedCount = json['authorizedCount'];
    totalRequests = json['totalRequests'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['status'] = status;
    data['message'] = message;
    if (skippedUser != null) {
      data['skippedUser'] = skippedUser!.map((v) => v.toJson()).toList();
    }
    data['skippedCount'] = skippedCount;
    data['authorizedCount'] = authorizedCount;
    data['totalRequests'] = totalRequests;
    return data;
  }
}

class SkippedUser {
  String? name;
  String? reason;
  int? count;

  SkippedUser({this.name, this.reason, this.count});

  SkippedUser.fromJson(Map<String, dynamic> json) {
    name = json['name'];
    reason = json['reason'];
    count = json['count'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['name'] = name;
    data['reason'] = reason;
    data['count'] = count;
    return data;
  }
}
