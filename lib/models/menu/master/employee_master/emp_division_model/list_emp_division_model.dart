class EmpDivisionListModel {
  int? status;
  List<Data>? data;

  EmpDivisionListModel({this.status, this.data});

  EmpDivisionListModel.fromJson(Map<String, dynamic> json) {
    status = json['status'];
    if (json['data'] != null) {
      data = <Data>[];
      json['data'].forEach((v) {
        data!.add(new Data.fromJson(v));
      });
    }
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['status'] = this.status;
    return data;
  }
}

class Data {
  int? id;
  String? startDate;
  String? endDate;
  String? divisionDivisionName;
  String? divisionStatus;
  bool? showDelete;
  String? createdAt;
  String? updatedAt;
  String? divisionCreatedAt;
  String? divisionUpdatedAt;
  String? createdByUserDetailsDisplayName;
  String? divisionCreatedByUserDetailsDisplayName;
  String? divisionUpdatedByUserDetailsDisplayName;

  Data(
      {this.id,
      this.startDate,
      this.endDate,
      this.divisionDivisionName,
      this.divisionStatus,
      this.divisionCreatedAt,
      this.divisionUpdatedAt,
      this.divisionCreatedByUserDetailsDisplayName,
      this.divisionUpdatedByUserDetailsDisplayName,
      this.createdByUserDetailsDisplayName,
      this.createdAt,
      this.updatedAt,
      this.showDelete});

  Data.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    startDate = json['startDate'];
    endDate = json['endDate'];
    divisionDivisionName = json['division.divisionName'];
    divisionStatus = json['divisionStatus'];
    showDelete = json['showDelete'];
    createdByUserDetailsDisplayName = json['createdByUserDetails.displayName'];
    divisionCreatedAt = json['division.createdAt'];
    divisionUpdatedAt = json['division.updatedAt'];
    divisionCreatedByUserDetailsDisplayName =
        json['division.createdByUserDetails.displayName'];
    divisionUpdatedByUserDetailsDisplayName =
        json['division.updatedByUserDetails.displayName'];
    createdAt = json['createdAt'];
    updatedAt = json['updatedAt'];
  }
}
