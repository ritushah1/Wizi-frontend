import 'edit_attendance_model.dart';

class EditAttendanceDataModel {
  String? attendanceType;
  List<Data>? finaldataarray;
  String? companyMasterID;

  EditAttendanceDataModel({this.attendanceType, this.finaldataarray, this.companyMasterID});

  EditAttendanceDataModel.fromJson(Map<String, dynamic> json) {
    attendanceType = json['attendanceType'];
    if (json['finaldataarray'] != null) {
      finaldataarray = <Data>[];
      json['finaldataarray'].forEach((v) {
        finaldataarray!.add(new Data.fromJson(v));
      });
    }
    companyMasterID = json['companyMasterID'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['attendanceType'] = this.attendanceType;
    if (this.finaldataarray != null) {
      data['finaldataarray'] = this.finaldataarray!.map((v) => v.toJson()).toList();
    }
    data['companyMasterID'] = this.companyMasterID;
    return data;
  }
}
