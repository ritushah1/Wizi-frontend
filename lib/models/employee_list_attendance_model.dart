// class EmployeeListAttendanceModel {
//   int? status;
//   String? message;
//   List<Data>? data;
//   int? totalcount;
//
//   EmployeeListAttendanceModel({this.status, this.message, this.data, this.totalcount});
//
//   EmployeeListAttendanceModel.fromJson(Map<String, dynamic> json) {
//     status = json['status'];
//     message = json['message'];
//     if (json['data'] != null) {
//       data = <Data>[];
//       json['data'].forEach((v) {
//         data!.add(new Data.fromJson(v));
//       });
//     }
//     totalcount = json['totalcount'];
//   }
//
//   Map<String, dynamic> toJson() {
//     final Map<String, dynamic> data = new Map<String, dynamic>();
//     data['status'] = this.status;
//     data['message'] = this.message;
//     if (this.data != null) {
//       data['data'] = this.data!.map((v) => v.toJson()).toList();
//     }
//     data['totalcount'] = this.totalcount;
//     return data;
//   }
// }
//
// class Data {
//   int? userMasterID;
//   String? displayName;
//   String? userNumber;
//   String? photo;
//   String? gender;
//   String? facePhoto;
//   String? email;
//   String? inDatetime;
//   String? outDateTime;
//   String? attendanceDate;
//   dynamic fulldayhalfday;
//   String? attendanceStatus;
//   EmpJoining? empJoining;
//   String? branchName;
//   String? departmentName;
//   String? designationName;
//
//   Data(
//       {this.userMasterID,
//       this.displayName,
//       this.userNumber,
//       this.photo,
//       this.gender,
//       this.facePhoto,
//       this.email,
//       this.inDatetime,
//       this.outDateTime,
//       this.attendanceDate,
//       this.fulldayhalfday,
//       this.attendanceStatus,
//       this.empJoining,
//       this.branchName,
//       this.departmentName,
//       this.designationName});
//
//   Data.fromJson(Map<String, dynamic> json) {
//     userMasterID = json['userMasterID'];
//     displayName = json['displayName'];
//     userNumber = json['userNumber'];
//     photo = json['photo'];
//     gender = json['gender'];
//     facePhoto = json['facePhoto'];
//     email = json['email'];
//     inDatetime = json['InDatetime'];
//     outDateTime = json['OutDateTime'];
//     attendanceDate = json['AttendanceDate'];
//     fulldayhalfday = json['fulldayhalfday'];
//     attendanceStatus = json['attendanceStatus'];
//     empJoining = json['empJoining'] != null ? new EmpJoining.fromJson(json['empJoining']) : null;
//     branchName = json['branchName'];
//     departmentName = json['departmentName'];
//     designationName = json['designationName'];
//   }
//
//   Map<String, dynamic> toJson() {
//     final Map<String, dynamic> data = new Map<String, dynamic>();
//     data['userMasterID'] = this.userMasterID;
//     data['displayName'] = this.displayName;
//     data['userNumber'] = this.userNumber;
//     data['photo'] = this.photo;
//     data['gender'] = this.gender;
//     data['facePhoto'] = this.facePhoto;
//     data['email'] = this.email;
//     data['InDatetime'] = this.inDatetime;
//     data['OutDateTime'] = this.outDateTime;
//     data['AttendanceDate'] = this.attendanceDate;
//     data['fulldayhalfday'] = this.fulldayhalfday;
//     data['attendanceStatus'] = this.attendanceStatus;
//     if (this.empJoining != null) {
//       data['empJoining'] = this.empJoining!.toJson();
//     }
//     data['branchName'] = this.branchName;
//     data['departmentName'] = this.departmentName;
//     data['designationName'] = this.designationName;
//     return data;
//   }
// }
//
// class EmpJoining {
//   String? employeeCode;
//   String? employment;
//   String? joiningDate;
//   String? dob;
//   String? biometricCode;
//   String? biometricSerialNo;
//
//   EmpJoining(
//       {this.employeeCode,
//       this.employment,
//       this.joiningDate,
//       this.dob,
//       this.biometricCode,
//       this.biometricSerialNo});
//
//   EmpJoining.fromJson(Map<String, dynamic> json) {
//     employeeCode = json['employeeCode'];
//     employment = json['employment'];
//     joiningDate = json['joiningDate'];
//     dob = json['dob'];
//     biometricCode = json['biometricCode'];
//     biometricSerialNo = json['biometricSerialNo'];
//   }
//
//   Map<String, dynamic> toJson() {
//     final Map<String, dynamic> data = new Map<String, dynamic>();
//     data['employeeCode'] = this.employeeCode;
//     data['employment'] = this.employment;
//     data['joiningDate'] = this.joiningDate;
//     data['dob'] = this.dob;
//     data['biometricCode'] = this.biometricCode;
//     data['biometricSerialNo'] = this.biometricSerialNo;
//     return data;
//   }
// }
