class ViewEmpWorkingAreaModel {
  int? status;
  List<Data>? data;

  ViewEmpWorkingAreaModel({this.status, this.data});

  ViewEmpWorkingAreaModel.fromJson(Map<String, dynamic> json) {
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
  String? workingAreaWorkingAreaName;
  String? workingAreaStatus;
  String? createdAt;
  String? updatedAt;
  String? createdByUserDetailsDisplayName;
  String? workingAreaCreatedAt;
  String? workingAreaUpdatedAt;
  String? workingAreaCreatedByUserDetailsDisplayName;
  String? workingAreaUpdatedByUserDetailsDisplayName;
  bool? showDelete;

  Data(
      {this.id,
      this.startDate,
      this.endDate,
      this.workingAreaWorkingAreaName,
      this.workingAreaStatus,
        this.createdAt,
        this.updatedAt,
        this.createdByUserDetailsDisplayName,
        this.workingAreaCreatedAt,
        this.workingAreaUpdatedAt,
        this.workingAreaCreatedByUserDetailsDisplayName,
        this.workingAreaUpdatedByUserDetailsDisplayName,
      this.showDelete});

  Data.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    startDate = json['startDate'];
    endDate = json['endDate'];
    workingAreaWorkingAreaName = json['workingArea.workingAreaName'];
    workingAreaStatus = json['workingAreaStatus'];
    showDelete = json['showDelete'];
    createdAt = json['createdAt'];
    updatedAt = json['updatedAt'];
    createdByUserDetailsDisplayName = json['createdByUserDetails.displayName'];
    workingAreaCreatedAt = json['workingArea.createdAt'];
    workingAreaUpdatedAt = json['workingArea.updatedAt'];
    workingAreaCreatedByUserDetailsDisplayName =
    json['workingArea.createdByUserDetails.displayName'];
    workingAreaUpdatedByUserDetailsDisplayName =
    json['workingArea.updatedByUserDetails.displayName'];

  }
}
