class VisitCheckInOutReq {
  String? checkInDateTime;
  String? checkInLatitude;
  String? checkInLongitude;
  String? checkInLocation;
  String? checkOutDateTime;
  String? checkOutLatitude;
  String? checkOutLongitude;
  String? checkOutLocation;
  String? visitID;

  VisitCheckInOutReq(
      {this.checkInDateTime,
      this.checkInLatitude,
      this.checkInLongitude,
      this.checkInLocation,
      this.checkOutDateTime,
      this.checkOutLatitude,
      this.checkOutLongitude,
      this.checkOutLocation,
      this.visitID});

  VisitCheckInOutReq.fromJson(Map<String, dynamic> json) {
    checkInDateTime = json['checkInDateTime'];
    checkInLatitude = json['checkInLatitude'];
    checkInLongitude = json['checkInLongitude'];
    checkInLocation = json['checkInLocation'];
    checkOutDateTime = json['checkOutDateTime'];
    checkOutLatitude = json['checkOutLatitude'];
    checkOutLongitude = json['checkOutLongitude'];
    checkOutLocation = json['checkOutLocation'];
    visitID = json['visitID'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['checkInDateTime'] = this.checkInDateTime;
    data['checkInLatitude'] = this.checkInLatitude;
    data['checkInLongitude'] = this.checkInLongitude;
    data['checkInLocation'] = this.checkInLocation;
    data['checkOutDateTime'] = this.checkOutDateTime;
    data['checkOutLatitude'] = this.checkOutLatitude;
    data['checkOutLongitude'] = this.checkOutLongitude;
    data['checkOutLocation'] = this.checkOutLocation;
    data['visitID'] = this.visitID;
    return data;
  }
}
