class ExpenseVisiDataModel {
  int? status;
  Data? data;

  ExpenseVisiDataModel({this.status, this.data});

  ExpenseVisiDataModel.fromJson(Map<String, dynamic> json) {
    status = json['status'];
    data = json['data'] != null ? new Data.fromJson(json['data']) : null;
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['status'] = this.status;
    if (this.data != null) {
      data['data'] = this.data!.toJson();
    }
    return data;
  }
}

class Data {
  int? visitID;
  int? customerID;
  int? assignID;
  List<CoPersonID>? coPersonID;
  String? visitDate;
  String? visitTime;
  String? checkInDateTime;
  String? checkInLatitude;
  String? checkInLongitude;
  String? checkInLocation;
  String? checkOutDateTime;
  String? checkOutLatitude;
  String? checkOutLongitude;
  String? checkOutLocation;
  String? visitStatus;
  String? status;
  String? createBy;
  String? updateBy;
  String? createdAt;
  int? companyMasterID;
  Customer? customer;
  Assign? assign;
  Product? product;
  VisitPurpose? visitPurpose;

  Data(
      {this.visitID,
      this.customerID,
      this.assignID,
      this.coPersonID,
      this.visitDate,
      this.visitTime,
      this.checkInDateTime,
      this.checkInLatitude,
      this.checkInLongitude,
      this.checkInLocation,
      this.checkOutDateTime,
      this.checkOutLatitude,
      this.checkOutLongitude,
      this.checkOutLocation,
      this.visitStatus,
      this.status,
      this.createBy,
      this.updateBy,
      this.createdAt,
      this.companyMasterID,
      this.customer,
      this.assign,
      this.product,
      this.visitPurpose});

  Data.fromJson(Map<String, dynamic> json) {
    visitID = json['visitID'];
    customerID = json['customerID'];
    assignID = json['assignID'];
    if (json['coPersonID'] != null) {
      coPersonID = <CoPersonID>[];
      json['coPersonID'].forEach((v) {
        coPersonID!.add(new CoPersonID.fromJson(v));
      });
    }
    visitDate = json['visitDate'];
    visitTime = json['visitTime'];
    checkInDateTime = json['checkInDateTime'] == null ? "" : json['checkInDateTime'];
    checkInLatitude = json['checkInLatitude'] == null ? "" : json['checkInLatitude'];
    checkInLongitude = json['checkInLongitude'] == null ? "" : json['checkInLongitude'];
    checkInLocation = json['checkInLocation'] == null ? "" : json['checkInLocation'];
    checkOutDateTime = json['checkOutDateTime'] == null ? "" : json['checkOutDateTime'];
    checkOutLatitude = json['checkOutLatitude'] == null ? "" : json['checkOutLatitude'];
    checkOutLongitude = json['checkOutLongitude'] == null ? "" : json['checkOutLongitude'];
    checkOutLocation = json['checkOutLocation'] == null ? "" : json['checkOutLocation'];
    visitStatus = json['visitStatus'] == null ? "" : json['visitStatus'];
    status = json['status'];
    createBy = json['createBy'];
    updateBy = json['updateBy'] == null ? "" : json['updateBy'];
    createdAt = json['createdAt'];
    companyMasterID = json['companyMasterID'];
    customer = json['customer'] != null ? new Customer.fromJson(json['customer']) : null;
    assign = json['assign'] != null ? new Assign.fromJson(json['assign']) : null;
    product = json['product'] != null ? new Product.fromJson(json['product']) : null;
    visitPurpose =
        json['visitPurpose'] != null ? new VisitPurpose.fromJson(json['visitPurpose']) : null;
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['visitID'] = this.visitID;
    data['customerID'] = this.customerID;
    data['assignID'] = this.assignID;
    if (this.coPersonID != null) {
      data['coPersonID'] = this.coPersonID!.map((v) => v.toJson()).toList();
    }
    data['visitDate'] = this.visitDate;
    data['visitTime'] = this.visitTime;
    data['checkInDateTime'] = this.checkInDateTime;
    data['checkInLatitude'] = this.checkInLatitude;
    data['checkInLongitude'] = this.checkInLongitude;
    data['checkInLocation'] = this.checkInLocation;
    data['checkOutDateTime'] = this.checkOutDateTime;
    data['checkOutLatitude'] = this.checkOutLatitude;
    data['checkOutLongitude'] = this.checkOutLongitude;
    data['checkOutLocation'] = this.checkOutLocation;
    data['visitStatus'] = this.visitStatus;
    data['status'] = this.status;
    data['createBy'] = this.createBy;
    data['updateBy'] = this.updateBy;
    data['createdAt'] = this.createdAt;
    data['companyMasterID'] = this.companyMasterID;
    if (this.customer != null) {
      data['customer'] = this.customer!.toJson();
    }
    if (this.assign != null) {
      data['assign'] = this.assign!.toJson();
    }
    if (this.product != null) {
      data['product'] = this.product!.toJson();
    }
    if (this.visitPurpose != null) {
      data['visitPurpose'] = this.visitPurpose!.toJson();
    }

    return data;
  }
}

class CoPersonID {
  int? userMasterID;
  String? firstName;
  String? middleName;
  String? lastName;
  String? displayName;
  String? userNumber;
  String? photo;
  String? companyMasterId;
  String? gender;
  String? dob;

  CoPersonID(
      {this.userMasterID,
      this.firstName,
      this.middleName,
      this.lastName,
      this.displayName,
      this.userNumber,
      this.photo,
      this.companyMasterId,
      this.gender,
      this.dob});

  CoPersonID.fromJson(Map<String, dynamic> json) {
    userMasterID = json['userMasterID'];
    firstName = json['firstName'];
    middleName = json['middleName'];
    lastName = json['lastName'];
    displayName = json['displayName'];
    userNumber = json['userNumber'];
    photo = json['photo'];
    companyMasterId = json['companyMasterId'];
    gender = json['gender'];
    dob = json['dob'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['userMasterID'] = this.userMasterID;
    data['firstName'] = this.firstName;
    data['middleName'] = this.middleName;
    data['lastName'] = this.lastName;
    data['displayName'] = this.displayName;
    data['userNumber'] = this.userNumber;
    data['photo'] = this.photo;
    data['companyMasterId'] = this.companyMasterId;
    data['gender'] = this.gender;
    data['dob'] = this.dob;
    return data;
  }
}

class Customer {
  String? companyName;
  String? customerName;

  Customer({
    this.companyName,
    this.customerName,
  });

  Customer.fromJson(Map<String, dynamic> json) {
    companyName = json['companyName'];
    customerName = json['customerName'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['companyName'] = this.companyName;
    data['customerName'] = this.customerName;

    return data;
  }
}

class Assign {
  int? userMasterID;
  String? firstName;
  String? middleName;
  String? lastName;
  String? displayName;
  String? userNumber;
  String? photo;
  String? companyMasterId;
  String? createBy;
  String? updateBy;

  Assign(
      {this.userMasterID,
      this.firstName,
      this.middleName,
      this.lastName,
      this.displayName,
      this.userNumber,
      this.photo,
      this.companyMasterId,
      this.createBy,
      this.updateBy});

  Assign.fromJson(Map<String, dynamic> json) {
    userMasterID = json['userMasterID'];
    firstName = json['firstName'];
    middleName = json['middleName'];
    lastName = json['lastName'];
    displayName = json['displayName'];
    userNumber = json['userNumber'];
    photo = json['photo'];
    companyMasterId = json['companyMasterId'];
    createBy = json['createBy'];
    updateBy = json['updateBy'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['userMasterID'] = this.userMasterID;
    data['firstName'] = this.firstName;
    data['middleName'] = this.middleName;
    data['lastName'] = this.lastName;
    data['displayName'] = this.displayName;
    data['userNumber'] = this.userNumber;
    data['photo'] = this.photo;
    data['companyMasterId'] = this.companyMasterId;
    data['createBy'] = this.createBy;
    data['updateBy'] = this.updateBy;

    return data;
  }
}

class Product {
  int? productID;
  String? productName;
  String? productPhoto;
  int? companyMasterID;
  String? status;
  String? createBy;
  String? updateBy;

  Product(
      {this.productID,
      this.productName,
      this.productPhoto,
      this.companyMasterID,
      this.status,
      this.createBy,
      this.updateBy});

  Product.fromJson(Map<String, dynamic> json) {
    productID = json['productID'];
    productName = json['productName'];
    productPhoto = json['productPhoto'] == null ? "" : json['productPhoto'];
    companyMasterID = json['companyMasterID'];
    status = json['status'];
    createBy = json['createBy'];
    updateBy = json['updateBy'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['productID'] = this.productID;
    data['productName'] = this.productName;
    data['productPhoto'] = this.productPhoto;
    data['companyMasterID'] = this.companyMasterID;
    data['status'] = this.status;
    data['createBy'] = this.createBy;
    data['updateBy'] = this.updateBy;

    return data;
  }
}

class VisitPurpose {
  int? visitPurposeID;
  String? visitPurpose;
  int? companyMasterID;
  String? status;
  dynamic authorizationStatus;
  String? createBy;
  String? updateBy;

  VisitPurpose(
      {this.visitPurposeID,
      this.visitPurpose,
      this.companyMasterID,
      this.status,
      this.authorizationStatus,
      this.createBy,
      this.updateBy});

  VisitPurpose.fromJson(Map<String, dynamic> json) {
    visitPurposeID = json['visitPurposeID'];
    visitPurpose = json['visitPurpose'];
    companyMasterID = json['companyMasterID'];
    status = json['status'];
    authorizationStatus = json['authorizationStatus'];
    createBy = json['createBy'];
    updateBy = json['updateBy'] == null ? "" : json['updateBy'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['visitPurposeID'] = this.visitPurposeID;
    data['visitPurpose'] = this.visitPurpose;
    data['companyMasterID'] = this.companyMasterID;
    data['status'] = this.status;
    data['authorizationStatus'] = this.authorizationStatus;
    data['createBy'] = this.createBy;
    data['updateBy'] = this.updateBy;

    return data;
  }
}
