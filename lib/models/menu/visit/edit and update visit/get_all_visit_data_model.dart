class GetAllVisitDataModel {
  int? status;
  Data? data;

  GetAllVisitDataModel({this.status, this.data});

  GetAllVisitDataModel.fromJson(Map<String, dynamic> json) {
    status = json['status'];
    data = json['data'] != null ? new Data.fromJson(json['data']) : null;
  }
}

class Data {
  int? visitID;
  int? customerID;
  int? assignID;
  List<CoPersonID>? coPersonID;
  List<int>? visitPurposeID;
  List<int>? productID;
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

  int? companyMasterID;
  Customer? customer;
  Assign? assign;
  List<Vp>? vp;
  List<Pov>? pov;

  Data(
      {this.visitID,
      this.customerID,
      this.assignID,
      this.coPersonID,
      this.visitPurposeID,
      this.productID,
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
      this.companyMasterID,
      this.customer,
      this.assign,
      this.vp,
      this.pov});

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
    if (json['visitPurposeID'] != null) {
      if (json['visitPurposeID'] is List) {
        visitPurposeID = List<int>.from(
            json['visitPurposeID'].map((x) => int.tryParse(x.toString())).where((x) => x != null));
      } else {
        int? parsed = int.tryParse(json['visitPurposeID'].toString());
        if (parsed != null) visitPurposeID = [parsed];
      }
    }
    if (json['productID'] != null) {
      if (json['productID'] is List) {
        productID = List<int>.from(
            json['productID'].map((x) => int.tryParse(x.toString())).where((x) => x != null));
      } else {
        int? parsed = int.tryParse(json['productID'].toString());
        if (parsed != null) productID = [parsed];
      }
    }
    visitDate = json['visitDate'];
    visitTime = json['visitTime'];
    checkInDateTime = json['checkInDateTime'];
    checkInLatitude = json['checkInLatitude'];
    checkInLongitude = json['checkInLongitude'];
    checkInLocation = json['checkInLocation'];
    checkOutDateTime = json['checkOutDateTime'];
    checkOutLatitude = json['checkOutLatitude'];
    checkOutLongitude = json['checkOutLongitude'];
    checkOutLocation = json['checkOutLocation'];
    visitStatus = json['visitStatus'];
    companyMasterID = json['companyMasterID'];
    customer = json['customer'] != null ? new Customer.fromJson(json['customer']) : null;
    assign = json['assign'] != null ? new Assign.fromJson(json['assign']) : null;
    if (json['vp'] != null) {
      vp = <Vp>[];
      json['vp'].forEach((v) {
        vp!.add(Vp.fromJson(v));
      });
    }
    if (json['pov'] != null) {
      pov = <Pov>[];
      json['pov'].forEach((v) {
        pov!.add(Pov.fromJson(v));
      });
    }
   }
}

class Vp {
  int? visitProductID;
  int? productID;
  int? visitID;
  String? createBy;
  String? createdAt;
  String? updatedAt;
  Product? product;

  Vp(
      {this.visitProductID,
      this.productID,
      this.visitID,
      this.createBy,
      this.createdAt,
      this.updatedAt,
      this.product});

  Vp.fromJson(Map<String, dynamic> json) {
    visitProductID = json['visitProductID'];
    productID = json['productID'];
    visitID = json['visitID'];
    createBy = json['createBy'];
    createdAt = json['createdAt'];
    updatedAt = json['updatedAt'];
    product =
        json['product'] != null ? Product.fromJson(json['product']) : null;
  }
}

class Product {
  String? productName;

  Product({this.productName});

  Product.fromJson(Map<String, dynamic> json) {
    productName = json['productName'];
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
    visitPurpose = json['visitPurpose'] != null
        ? VisitPurpose.fromJson(json['visitPurpose'])
        : null;
  }
}

class VisitPurpose {
  String? visitPurpose;

  VisitPurpose({this.visitPurpose});

  VisitPurpose.fromJson(Map<String, dynamic> json) {
    visitPurpose = json['visitPurpose'];
  }
}

class CoPersonID {
  int? userMasterID;
  String? displayName;
  String? userNumber;

  CoPersonID({
    this.userMasterID,
    this.displayName,
    this.userNumber,
  });

  CoPersonID.fromJson(Map<String, dynamic> json) {
    userMasterID = json['userMasterID'];
    displayName = json['displayName'];
    userNumber = json['userNumber'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['userMasterID'] = this.userMasterID;
    data['displayName'] = this.displayName;
    data['userNumber'] = this.userNumber;
    return data;
  }
}

class Customer {
  int? customerID;
  String? companyName;
  String? customerName;
  String? address;
  int? zipcode;
  int? cityMasterID;
  int? companyMasterID;
  String? status;
  String? createBy;

  Customer(
      {this.customerID,
      this.companyName,
      this.customerName,
      this.address,
      this.zipcode,
      this.cityMasterID,
      this.companyMasterID,
      this.status,
      this.createBy});

  Customer.fromJson(Map<String, dynamic> json) {
    customerID = json['customerID'];
    companyName = json['companyName'];
    customerName = json['customerName'];
    address = json['address'];
    zipcode = json['zipcode'];
    cityMasterID = json['cityMasterID'];
    companyMasterID = json['companyMasterID'];
    status = json['status'];
    createBy = json['createBy'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['customerID'] = this.customerID;
    data['companyName'] = this.companyName;
    data['customerName'] = this.customerName;
    data['address'] = this.address;
    data['zipcode'] = this.zipcode;
    data['cityMasterID'] = this.cityMasterID;
    data['companyMasterID'] = this.companyMasterID;
    data['status'] = this.status;
    data['createBy'] = this.createBy;

    return data;
  }
}

class Assign {
  int? userMasterID;
  String? displayName;
  String? userNumber;
  Assign({this.userMasterID, this.displayName, this.userNumber});

  Assign.fromJson(Map<String, dynamic> json) {
    userMasterID = json['userMasterID'];
    displayName = json['displayName'];
    userNumber = json['userNumber'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['userMasterID'] = this.userMasterID;
    data['displayName'] = this.displayName;
    data['userNumber'] = this.userNumber;
    return data;
  }
}
