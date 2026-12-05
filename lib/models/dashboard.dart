class Dashboard {
  Dashboard({
    required this.status,
    required this.message,
    required this.data,
  });

  int status;
  String message;
  Data data;

  factory Dashboard.fromJson(Map<String, dynamic> json) => Dashboard(
        status: json["status"],
        message: json["message"],
        data: Data.fromJson(json["data"]),
      );

  Map<String, dynamic> toJson() => {
        "status": status,
        "message": message,
        "data": data.toJson(),
      };
}

class Data {
  Data({
    required this.tracking,
    this.expensesubmittedindays,
    this.attendancepolicy,
    this.trackingInterval,
    this.biometricSerialNo,
    this.biometricCode,
    this.attendanceFrom,
    this.statusMonitoring,
    this.customizeProfileFields,
    this.punchInRemarks,
    this.punchOutRemarks,
    this.customerListPreference,
    this.punchInInputType,
    this.punchOutInputType,
    this.continuePunchInInputType,
  });

  bool? tracking;
  int? expensesubmittedindays;
  dynamic trackingInterval;
  Attendancepolicy? attendancepolicy;
  String? biometricSerialNo;
  String? biometricCode;
  String? attendanceFrom;
  int? statusMonitoring;
  List<String>? customizeProfileFields;
  bool? punchInRemarks;
  bool? punchOutRemarks;
  String? customerListPreference;
  String? punchInInputType;
  String? punchOutInputType;
  String? continuePunchInInputType;

  factory Data.fromJson(Map<String, dynamic> json) => Data(
        tracking: json["tracking"] == null ? false : json["tracking"],
        expensesubmittedindays: int.tryParse(json['expensesubmittedindays'].toString()),
        trackingInterval: json["trackingInterval"] == null ? "" : json["trackingInterval"],
        attendancepolicy: json["attendancepolicy"] == null
            ? Attendancepolicy.fromJson(Map())
            : Attendancepolicy.fromJson(json["attendancepolicy"]),
        biometricSerialNo: json['biometricSerialNo'],
        biometricCode: json['biometricCode'],
        attendanceFrom: json['attendanceFrom'],
        statusMonitoring: json['statusMonitoring'],
        customizeProfileFields:
            json['customizeProfileFields'] == null ? [] : json['customizeProfileFields']?.cast<String>(),
        punchInRemarks: json['punchInRemarks'],
        punchOutRemarks: json['punchOutRemarks'],
        customerListPreference: json['customerListPreference'],
        punchInInputType: json['punchIn_InputType'] ?? json['attendancepolicy']?['punchIn_InputType'],
        punchOutInputType: json['punchOut_InputType'] ?? json['attendancepolicy']?['punchOut_InputType'],
        continuePunchInInputType: json['continuePunchIn_InputType'] ?? json['attendancepolicy']?['continuePunchIn_InputType'],
      );

  Map<String, dynamic> toJson() => {
        "tracking": tracking,
        "trackingInterval": trackingInterval,
        "attendancepolicy": attendancepolicy!.toJson(),
        "expensesubmittedindays": expensesubmittedindays,
        "biometricSerialNo": biometricSerialNo,
        "biometricCode": biometricCode,
        'attendanceFrom': attendanceFrom,
        'statusMonitoring': statusMonitoring,
        'customizeProfileFields': customizeProfileFields,
        'punchInRemarks': punchInRemarks,
        'punchOutRemarks': punchOutRemarks,
        'customerListPreference': customerListPreference,
        'punchIn_InputType': punchInInputType,
        'punchOut_InputType': punchOutInputType,
        'continuePunchIn_InputType': continuePunchInInputType,
      };
}

class Attendancepolicy {
  Attendancepolicy({
    this.selfieAttendance,
    this.singleMultiplePunchInPunchOut,
    this.selfieWithFaceDetection,
    this.attendanceInMobile,
    this.showHomeWorkingHours,
    this.punchInInputType,
    this.punchOutInputType,
    this.continuePunchInInputType,
    this.companyMasterID,
  });

  int? selfieAttendance;
  int? selfieWithFaceDetection;
  String? singleMultiplePunchInPunchOut;
  String? attendanceInMobile;
  bool? showHomeWorkingHours;
  String? punchInInputType;
  String? punchOutInputType;
  String? continuePunchInInputType;
  int? companyMasterID;

  factory Attendancepolicy.fromJson(Map<String, dynamic> json) => Attendancepolicy(
      selfieAttendance: json["selfieAttendance"],
      selfieWithFaceDetection: json['selfieWithFaceDetection'],
      singleMultiplePunchInPunchOut: json["singleMultiplePunchInPunchOut"],
      attendanceInMobile: json["attendanceInMobile"],
      showHomeWorkingHours: json['showHomeWorkingHours'],
      punchInInputType: json['punchIn_InputType'],
      punchOutInputType: json['punchOut_InputType'],
      continuePunchInInputType: json['continuePunchIn_InputType'],
      companyMasterID: json['companyMasterID'] != null ? int.tryParse(json['companyMasterID'].toString()) : null);

  Map<String, dynamic> toJson() => {
        "selfieAttendance": selfieAttendance,
        "singleMultiplePunchInPunchOut": singleMultiplePunchInPunchOut,
        "attendanceInMobile": attendanceInMobile,
        "selfieWithFaceDetection": selfieWithFaceDetection,
        "showHomeWorkingHours": showHomeWorkingHours,
        "punchIn_InputType": punchInInputType,
        "punchOut_InputType": punchOutInputType,
        "continuePunchIn_InputType": continuePunchInInputType,
        "companyMasterID": companyMasterID,
      };
}
