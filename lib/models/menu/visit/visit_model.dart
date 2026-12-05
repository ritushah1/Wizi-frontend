class VisitModel {
  int? status;
  String? message;
  VisitData? data;

  VisitModel({this.status, this.message, this.data});

  VisitModel.fromJson(Map<String, dynamic> json) {
    status = json['status'];
    message = json['message'];
    data = json['data'] != null ? VisitData.fromJson(json['data']) : null;
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['status'] = status;
    data['message'] = message;
    if (this.data != null) {
      data['data'] = this.data!.toJson();
    }
    return data;
  }
}

class VisitData {
  String? visitDate;
  String? status;
  int? visitID;
  int? assignID;
  String? visitTime;
  String? report;
  dynamic checkInDateTime;
  dynamic checkOutDateTime;
  int? companyMasterID;
  String? createBy;
  dynamic visitMinutes;
  String? checkInAttachment;
  String? checkOutAttachment;
  String? authorizationStatus;
  Customer? customer;
  List<Pov>? pov;
  List<VisitValue>? visitValue;

  VisitData(
      {this.status,
      this.visitID,
      this.visitDate,
      this.assignID,
      this.visitTime,
      this.checkInDateTime,
      this.checkOutDateTime,
      this.visitMinutes,
      this.checkInAttachment,
      this.checkOutAttachment,
      this.companyMasterID,
      this.createBy,
      this.authorizationStatus,
      this.customer,
      this.pov,
      this.visitValue,
      this.report});

  VisitData.fromJson(Map<String, dynamic> json) {
    status = json['status'];
    visitID = json['visitID'];
    visitDate = json['visitDate'];
    report = json['report'];
    assignID = json['assignID'];
    visitTime = json['visitTime'];
    checkInDateTime = json['checkInDateTime'];
    checkOutDateTime = json['checkOutDateTime'];
    visitMinutes = json['visitMinutes'];
    checkInAttachment = json['checkInAttachment'];
    checkOutAttachment = json['checkOutAttachment'];
    companyMasterID = json['companyMasterID'];
    createBy = json['createBy'];
    authorizationStatus = json['authorizationStatus']?.toString();
    customer = json['customer'] != null ? Customer.fromJson(json['customer']) : null;
    if (json['pov'] != null) {
      pov = <Pov>[];
      json['pov'].forEach((v) {
        pov!.add(Pov.fromJson(v));
      });
    }
    if (json['VisitValue'] != null) {
      visitValue = <VisitValue>[];
      json['VisitValue'].forEach((v) {
        visitValue!.add(new VisitValue.fromJson(v));
      });
    }
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['status'] = status;
    data['visitID'] = visitID;
    data['report'] = report;
    data['visitDate'] = visitDate;
    data['assignID'] = assignID;
    data['visitTime'] = visitTime;
    data['checkInDateTime'] = checkInDateTime;
    data['checkOutDateTime'] = checkOutDateTime;
    data['visitMinutes'] = this.visitMinutes;
    data['checkInAttachment'] = this.checkInAttachment;
    data['checkOutAttachment'] = this.checkOutAttachment;
    data['companyMasterID'] = companyMasterID;
    data['createBy'] = createBy;
    data['authorizationStatus'] = authorizationStatus;
    if (this.customer != null) {
      data['customer'] = this.customer!.toJson();
    }
    if (this.visitValue != null) {
      data['VisitValue'] = this.visitValue!.map((v) => v.toJson()).toList();
    }
    return data;
  }
}

class Pov {
  int? purposeOfVisitID;
  int? visitPurposeID;
  int? visitID;
  String? createBy;
  String? createdAt;
  String? updatedAt;
  VisitPurpose? visitPurpose;

  Pov(
      {this.purposeOfVisitID,
      this.visitPurposeID,
      this.visitID,
      this.createBy,
      this.createdAt,
      this.updatedAt,
      this.visitPurpose});

  Pov.fromJson(Map<String, dynamic> json) {
    purposeOfVisitID = json['purposeOfVisitID'];
    visitPurposeID = json['visitPurposeID'];
    visitID = json['visitID'];
    createBy = json['createBy'];
    createdAt = json['createdAt'];
    updatedAt = json['updatedAt'];
    visitPurpose = json['visitPurpose'] != null ? VisitPurpose.fromJson(json['visitPurpose']) : null;
  }
}

class VisitPurpose {
  String? visitPurpose;

  VisitPurpose({this.visitPurpose});

  VisitPurpose.fromJson(Map<String, dynamic> json) {
    visitPurpose = json['visitPurpose'];
  }
}

class Customer {
  int? customerID;
  String? companyName;
  String? customerName;
  String? currentLocation;
  String? mobileNumber1;
  String? mobileNumber2;
  String? email;
  String? website;
  String? latitude;
  String? longitude;
  String? address;
  int? zipcode;
  int? cityMasterID;
  int? companyMasterID;
  String? status;
  String? createBy;
  String? updateBy;
  String? createByIp;
  String? updateByIp;
  dynamic radius;
  String? createdAt;
  String? updatedAt;

  Customer(
      {this.customerID,
      this.companyName,
      this.customerName,
      this.currentLocation,
      this.mobileNumber1,
      this.mobileNumber2,
      this.email,
      this.website,
      this.latitude,
      this.longitude,
      this.address,
      this.zipcode,
      this.cityMasterID,
      this.companyMasterID,
      this.status,
      this.createBy,
      this.updateBy,
      this.createByIp,
      this.updateByIp,
      this.radius,
      this.createdAt,
      this.updatedAt});

  Customer.fromJson(Map<String, dynamic> json) {
    customerID = json['customerID'];
    companyName = json['companyName'];
    customerName = json['customerName'];
    currentLocation = json['currentLocation'];
    mobileNumber1 = json['mobileNumber1'];
    mobileNumber2 = json['mobileNumber2'];
    email = json['email'];
    website = json['website'];
    latitude = json['latitude'];
    longitude = json['longitude'];
    address = json['address'];
    zipcode = json['zipcode'];
    cityMasterID = json['cityMasterID'];
    companyMasterID = json['companyMasterID'];
    status = json['status'];
    createBy = json['createBy'];
    updateBy = json['updateBy'];
    createByIp = json['createByIp'];
    updateByIp = json['updateByIp'];
    radius = json['radius'];
    createdAt = json['createdAt'];
    updatedAt = json['updatedAt'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = Map<String, dynamic>();
    data['customerID'] = customerID;
    data['companyName'] = companyName;
    data['customerName'] = customerName;
    data['currentLocation'] = currentLocation;
    data['mobileNumber1'] = mobileNumber1;
    data['mobileNumber2'] = mobileNumber2;
    data['email'] = email;
    data['website'] = website;
    data['latitude'] = latitude;
    data['longitude'] = longitude;
    data['address'] = address;
    data['zipcode'] = zipcode;
    data['cityMasterID'] = cityMasterID;
    data['companyMasterID'] = companyMasterID;
    data['status'] = status;
    data['createBy'] = createBy;
    data['updateBy'] = updateBy;
    data['createByIp'] = createByIp;
    data['updateByIp'] = updateByIp;
    data['radius'] = radius;
    data['createdAt'] = createdAt;
    data['updatedAt'] = updatedAt;
    return data;
  }
}

class VisitValue {
  String? value;
  String? visitFormCustomizeFieldLabel;

  VisitValue({this.value, this.visitFormCustomizeFieldLabel});

  VisitValue.fromJson(Map<String, dynamic> json) {
    value = json['value'];
    visitFormCustomizeFieldLabel = json['visitFormCustomize.fieldLabel'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['value'] = this.value;
    data['visitFormCustomize.fieldLabel'] = this.visitFormCustomizeFieldLabel;
    return data;
  }
}
