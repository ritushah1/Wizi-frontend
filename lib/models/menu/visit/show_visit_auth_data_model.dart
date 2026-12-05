class ShowVisitDataModel {
  int? status;
  ShowVisitData? data;

  ShowVisitDataModel({this.status, this.data});

  ShowVisitDataModel.fromJson(Map<String, dynamic> json) {
    status = json['status'];
    data = json['data'] != null ? ShowVisitData.fromJson(json['data']) : null;
  }
}

class ShowVisitData {
  dynamic visitID;
  dynamic customerID;
  dynamic assignID;
  List<dynamic>? coPersonID;
  dynamic visitPurposeID;
  dynamic productID;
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
  String? createByIp;
  String? updateByIp;
  dynamic visitMinutes;
  String? checkInAttachment;
  String? checkOutAttachment;
  bool? isAutoCheckIn;
  bool? isAutoCheckOut;
  String? authorizationStatus;
  String? authorizedBy;
  String? authorizedAt;
  bool? isAuthorizedBy;
  String? authorizerRemark;
  String? rejectionremarks;
  String? authorizationCriteriaID;
  String? createdAt;
  String? updatedAt;
  dynamic companyMasterID;
  AuthorizationCriteriaMaster? authorizationCriteriaMaster;
  Assign? assign;
  Customer? customer;
  List<Vp>? vp;
  List<Pov>? pov;
  CompanyMaster? companyMaster;
  List<VisitAuthDetail>? visitAuth;

  ShowVisitData({
    this.visitID,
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
    this.status,
    this.createBy,
    this.updateBy,
    this.createByIp,
    this.updateByIp,
    this.visitMinutes,
    this.checkInAttachment,
    this.checkOutAttachment,
    this.isAutoCheckIn,
    this.isAutoCheckOut,
    this.authorizationStatus,
    this.authorizedBy,
    this.authorizedAt,
    this.isAuthorizedBy,
    this.authorizerRemark,
    this.rejectionremarks,
    this.authorizationCriteriaID,
    this.createdAt,
    this.updatedAt,
    this.companyMasterID,
    this.vp,
    this.pov,
    this.authorizationCriteriaMaster,
    this.assign,
    this.customer,
    this.companyMaster,
    this.visitAuth,
  });

  ShowVisitData.fromJson(Map<String, dynamic> json) {
    visitID = json['visitID'];
    customerID = json['customerID'];
    assignID = json['assignID'];
    if (json['coPersonID'] != null) {
      coPersonID = [];
      json['coPersonID'].forEach((v) {
        coPersonID!.add(v);
      });
    }
    visitPurposeID = json['visitPurposeID'];
    productID = json['productID'];
    visitDate = json['visitDate']?.toString();
    visitTime = json['visitTime']?.toString();
    checkInDateTime = json['checkInDateTime']?.toString();
    checkInLatitude = json['checkInLatitude']?.toString();
    checkInLongitude = json['checkInLongitude']?.toString();
    checkInLocation = json['checkInLocation']?.toString();
    checkOutDateTime = json['checkOutDateTime']?.toString();
    checkOutLatitude = json['checkOutLatitude']?.toString();
    checkOutLongitude = json['checkOutLongitude']?.toString();
    checkOutLocation = json['checkOutLocation']?.toString();
    visitStatus = json['visitStatus']?.toString();
    status = json['status']?.toString();
    createBy = json['createBy']?.toString();
    updateBy = json['updateBy']?.toString();
    createByIp = json['createByIp']?.toString();
    updateByIp = json['updateByIp']?.toString();
    visitMinutes = json['visitMinutes'];
    checkInAttachment = json['checkInAttachment']?.toString();
    checkOutAttachment = json['checkOutAttachment']?.toString();
    isAutoCheckIn = json['isAutoCheckIn'];
    isAutoCheckOut = json['isAutoCheckOut'];
    authorizationStatus = json['authorizationStatus']?.toString();
    authorizedBy = json['authorizedBy']?.toString();
    authorizedAt = json['authorizedAt']?.toString();
    isAuthorizedBy = json['isAuthorizedBy'];
    authorizerRemark = json['authorizerRemark']?.toString();
    rejectionremarks = json['rejectionremarks']?.toString();
    authorizationCriteriaID = json['AuthorizationCriteriaID']?.toString();
    createdAt = json['createdAt']?.toString();
    updatedAt = json['updatedAt']?.toString();
    companyMasterID = json['companyMasterID'];
    authorizationCriteriaMaster = json['AuthorizationCriteriaMaster'] != null
        ? AuthorizationCriteriaMaster.fromJson(json['AuthorizationCriteriaMaster'])
        : null;
    assign = json['assign'] != null ? Assign.fromJson(json['assign']) : null;
    customer = json['customer'] != null ? Customer.fromJson(json['customer']) : null;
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
    companyMaster = json['companyMaster'] != null ? CompanyMaster.fromJson(json['companyMaster']) : null;
    if (json['visitAuth'] != null) {
      visitAuth = <VisitAuthDetail>[];
      json['visitAuth'].forEach((v) {
        visitAuth!.add(VisitAuthDetail.fromJson(v));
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
    product = json['product'] != null ? Product.fromJson(json['product']) : null;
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

class AuthorizationCriteriaMaster {
  String? authorizationCriteria;

  AuthorizationCriteriaMaster({this.authorizationCriteria});

  AuthorizationCriteriaMaster.fromJson(Map<String, dynamic> json) {
    authorizationCriteria = json['AuthorizationCriteria']?.toString();
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['AuthorizationCriteria'] = authorizationCriteria;
    return data;
  }
}

class Assign {
  dynamic userMasterID;
  String? firstName;
  String? middleName;
  String? lastName;
  String? displayName;
  String? companyMasterId;
  String? email;
  String? userNumber;
  String? photo;
  String? firebaseToken;
  String? deviceType;
  List<EmpDesig>? empDesig;
  List<EmpDept>? empDept;
  List<EmpBranch>? empBranch;
  List<EmpJoin>? empJoin;
  List<EmpDiv>? empDiv;
  List<EmpArea>? empArea;

  Assign({
    this.userMasterID,
    this.firstName,
    this.middleName,
    this.lastName,
    this.displayName,
    this.companyMasterId,
    this.email,
    this.userNumber,
    this.photo,
    this.firebaseToken,
    this.deviceType,
    this.empDesig,
    this.empDept,
    this.empBranch,
    this.empJoin,
    this.empDiv,
    this.empArea,
  });

  Assign.fromJson(Map<String, dynamic> json) {
    userMasterID = json['userMasterID'];
    firstName = json['firstName']?.toString();
    middleName = json['middleName']?.toString();
    lastName = json['lastName']?.toString();
    displayName = json['displayName']?.toString();
    companyMasterId = json['companyMasterId']?.toString();
    email = json['email']?.toString();
    userNumber = json['userNumber']?.toString();
    photo = json['photo']?.toString();
    firebaseToken = json['firebaseToken']?.toString();
    deviceType = json['deviceType']?.toString();
    if (json['emp_desig'] != null) {
      empDesig = <EmpDesig>[];
      json['emp_desig'].forEach((v) {
        empDesig!.add(EmpDesig.fromJson(v));
      });
    }
    if (json['emp_dept'] != null) {
      empDept = <EmpDept>[];
      json['emp_dept'].forEach((v) {
        empDept!.add(EmpDept.fromJson(v));
      });
    }
    if (json['emp_branch'] != null) {
      empBranch = <EmpBranch>[];
      json['emp_branch'].forEach((v) {
        empBranch!.add(EmpBranch.fromJson(v));
      });
    }
    if (json['emp_join'] != null) {
      empJoin = <EmpJoin>[];
      json['emp_join'].forEach((v) {
        empJoin!.add(EmpJoin.fromJson(v));
      });
    }
    if (json['emp_div'] != null) {
      empDiv = <EmpDiv>[];
      json['emp_div'].forEach((v) {
        empDiv!.add(EmpDiv.fromJson(v));
      });
    }
    if (json['emp_area'] != null) {
      empArea = <EmpArea>[];
      json['emp_area'].forEach((v) {
        empArea!.add(EmpArea.fromJson(v));
      });
    }
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['userMasterID'] = userMasterID;
    data['firstName'] = firstName;
    data['middleName'] = middleName;
    data['lastName'] = lastName;
    data['displayName'] = displayName;
    data['companyMasterId'] = companyMasterId;
    data['email'] = email;
    data['userNumber'] = userNumber;
    data['photo'] = photo;
    data['firebaseToken'] = firebaseToken;
    data['deviceType'] = deviceType;
    if (empDesig != null) {
      data['emp_desig'] = empDesig!.map((v) => v.toJson()).toList();
    }
    if (empDept != null) {
      data['emp_dept'] = empDept!.map((v) => v.toJson()).toList();
    }
    if (empBranch != null) {
      data['emp_branch'] = empBranch!.map((v) => v.toJson()).toList();
    }
    if (empJoin != null) {
      data['emp_join'] = empJoin!.map((v) => v.toJson()).toList();
    }
    if (empDiv != null) {
      data['emp_div'] = empDiv!.map((v) => v.toJson()).toList();
    }
    if (empArea != null) {
      data['emp_area'] = empArea!.map((v) => v.toJson()).toList();
    }
    return data;
  }
}

class EmpDesig {
  dynamic designationID;
  Designation? designation;

  EmpDesig({this.designationID, this.designation});

  EmpDesig.fromJson(Map<String, dynamic> json) {
    designationID = json['designationID'];
    designation = json['designation'] != null ? Designation.fromJson(json['designation']) : null;
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['designationID'] = designationID;
    if (designation != null) {
      data['designation'] = designation!.toJson();
    }
    return data;
  }
}

class Designation {
  String? designationName;

  Designation({this.designationName});

  Designation.fromJson(Map<String, dynamic> json) {
    designationName = json['designationName']?.toString();
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['designationName'] = designationName;
    return data;
  }
}

class EmpDept {
  dynamic departmentID;
  Department? department;

  EmpDept({this.departmentID, this.department});

  EmpDept.fromJson(Map<String, dynamic> json) {
    departmentID = json['departmentID'];
    department = json['department'] != null ? Department.fromJson(json['department']) : null;
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['departmentID'] = departmentID;
    if (department != null) {
      data['department'] = department!.toJson();
    }
    return data;
  }
}

class Department {
  String? departmentName;

  Department({this.departmentName});

  Department.fromJson(Map<String, dynamic> json) {
    departmentName = json['departmentName']?.toString();
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['departmentName'] = departmentName;
    return data;
  }
}

class EmpBranch {
  dynamic branchID;
  BranchMaster? branchMaster;

  EmpBranch({this.branchID, this.branchMaster});

  EmpBranch.fromJson(Map<String, dynamic> json) {
    branchID = json['branchID'];
    branchMaster = json['branchMaster'] != null ? BranchMaster.fromJson(json['branchMaster']) : null;
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['branchID'] = branchID;
    if (branchMaster != null) {
      data['branchMaster'] = branchMaster!.toJson();
    }
    return data;
  }
}

class BranchMaster {
  String? branchName;

  BranchMaster({this.branchName});

  BranchMaster.fromJson(Map<String, dynamic> json) {
    branchName = json['branchName']?.toString();
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['branchName'] = branchName;
    return data;
  }
}

class EmpJoin {
  String? employeeCode;

  EmpJoin({this.employeeCode});

  EmpJoin.fromJson(Map<String, dynamic> json) {
    employeeCode = json['employeeCode']?.toString();
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['employeeCode'] = employeeCode;
    return data;
  }
}

class EmpDiv {
  dynamic divisionId;
  String? startDate;
  Division? division;

  EmpDiv({this.divisionId, this.startDate, this.division});

  EmpDiv.fromJson(Map<String, dynamic> json) {
    divisionId = json['divisionId'];
    startDate = json['startDate']?.toString();
    division = json['division'] != null ? Division.fromJson(json['division']) : null;
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['divisionId'] = divisionId;
    data['startDate'] = startDate;
    if (division != null) {
      data['division'] = division!.toJson();
    }
    return data;
  }
}

class Division {
  String? divisionName;

  Division({this.divisionName});

  Division.fromJson(Map<String, dynamic> json) {
    divisionName = json['divisionName']?.toString();
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['divisionName'] = divisionName;
    return data;
  }
}

class EmpArea {
  dynamic workingAreaId;
  String? startDate;
  WorkingArea? workingArea;

  EmpArea({this.workingAreaId, this.startDate, this.workingArea});

  EmpArea.fromJson(Map<String, dynamic> json) {
    workingAreaId = json['workingAreaId'];
    startDate = json['startDate']?.toString();
    workingArea = json['workingArea'] != null ? WorkingArea.fromJson(json['workingArea']) : null;
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['workingAreaId'] = workingAreaId;
    data['startDate'] = startDate;
    if (workingArea != null) {
      data['workingArea'] = workingArea!.toJson();
    }
    return data;
  }
}

class WorkingArea {
  String? workingAreaName;

  WorkingArea({this.workingAreaName});

  WorkingArea.fromJson(Map<String, dynamic> json) {
    workingAreaName = json['workingAreaName']?.toString();
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['workingAreaName'] = workingAreaName;
    return data;
  }
}

class Customer {
  dynamic customerID;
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
  dynamic zipcode;
  dynamic cityMasterID;
  dynamic companyMasterID;
  String? status;
  String? createBy;
  String? updateBy;
  String? deleteBy;
  String? createByIp;
  String? updateByIp;
  dynamic customerIndustryID;
  dynamic radius;
  String? createdAt;
  String? updatedAt;
  String? deletedAt;
  CityMaster? cityMaster;

  Customer({
    this.customerID,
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
    this.deleteBy,
    this.createByIp,
    this.updateByIp,
    this.customerIndustryID,
    this.radius,
    this.createdAt,
    this.updatedAt,
    this.deletedAt,
    this.cityMaster,
  });

  Customer.fromJson(Map<String, dynamic> json) {
    customerID = json['customerID'];
    companyName = json['companyName']?.toString();
    customerName = json['customerName']?.toString();
    currentLocation = json['currentLocation']?.toString();
    mobileNumber1 = json['mobileNumber1']?.toString();
    mobileNumber2 = json['mobileNumber2']?.toString();
    email = json['email']?.toString();
    website = json['website']?.toString();
    latitude = json['latitude']?.toString();
    longitude = json['longitude']?.toString();
    address = json['address']?.toString();
    zipcode = json['zipcode'];
    cityMasterID = json['cityMasterID'];
    companyMasterID = json['companyMasterID'];
    status = json['status']?.toString();
    createBy = json['createBy']?.toString();
    updateBy = json['updateBy']?.toString();
    deleteBy = json['deleteBy']?.toString();
    createByIp = json['createByIp']?.toString();
    updateByIp = json['updateByIp']?.toString();
    customerIndustryID = json['customerIndustryID'];
    radius = json['radius'];
    createdAt = json['createdAt']?.toString();
    updatedAt = json['updatedAt']?.toString();
    deletedAt = json['deletedAt']?.toString();
    cityMaster = json['cityMaster'] != null ? CityMaster.fromJson(json['cityMaster']) : null;
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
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
    data['deleteBy'] = deleteBy;
    data['createByIp'] = createByIp;
    data['updateByIp'] = updateByIp;
    data['customerIndustryID'] = customerIndustryID;
    data['radius'] = radius;
    data['createdAt'] = createdAt;
    data['updatedAt'] = updatedAt;
    data['deletedAt'] = deletedAt;
    if (cityMaster != null) {
      data['cityMaster'] = cityMaster!.toJson();
    }
    return data;
  }
}

class CityMaster {
  dynamic cityMasterID;
  String? cityName;
  dynamic status;
  String? createBy;
  String? updateBy;
  String? createByIp;
  String? updateByIp;
  bool? isMetro;
  String? createdAt;
  String? updatedAt;
  dynamic stateMasterID;
  StateMaster? stateMaster;

  CityMaster({
    this.cityMasterID,
    this.cityName,
    this.status,
    this.createBy,
    this.updateBy,
    this.createByIp,
    this.updateByIp,
    this.isMetro,
    this.createdAt,
    this.updatedAt,
    this.stateMasterID,
    this.stateMaster,
  });

  CityMaster.fromJson(Map<String, dynamic> json) {
    cityMasterID = json['cityMasterID'];
    cityName = json['cityName']?.toString();
    status = json['status'];
    createBy = json['createBy']?.toString();
    updateBy = json['updateBy']?.toString();
    createByIp = json['createByIp']?.toString();
    updateByIp = json['updateByIp']?.toString();
    isMetro = json['isMetro'];
    createdAt = json['createdAt']?.toString();
    updatedAt = json['updatedAt']?.toString();
    stateMasterID = json['stateMasterID'];
    stateMaster = json['stateMaster'] != null ? StateMaster.fromJson(json['stateMaster']) : null;
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['cityMasterID'] = cityMasterID;
    data['cityName'] = cityName;
    data['status'] = status;
    data['createBy'] = createBy;
    data['updateBy'] = updateBy;
    data['createByIp'] = createByIp;
    data['updateByIp'] = updateByIp;
    data['isMetro'] = isMetro;
    data['createdAt'] = createdAt;
    data['updatedAt'] = updatedAt;
    data['stateMasterID'] = stateMasterID;
    if (stateMaster != null) {
      data['stateMaster'] = stateMaster!.toJson();
    }
    return data;
  }
}

class StateMaster {
  dynamic stateMasterID;
  String? stateName;
  String? stateCode;
  dynamic status;
  String? createBy;
  String? updateBy;
  String? createByIp;
  String? updateByIp;
  String? createdAt;
  String? updatedAt;
  dynamic countryMasterID;
  CountryMaster? countryMaster;

  StateMaster({
    this.stateMasterID,
    this.stateName,
    this.stateCode,
    this.status,
    this.createBy,
    this.updateBy,
    this.createByIp,
    this.updateByIp,
    this.createdAt,
    this.updatedAt,
    this.countryMasterID,
    this.countryMaster,
  });

  StateMaster.fromJson(Map<String, dynamic> json) {
    stateMasterID = json['stateMasterID'];
    stateName = json['stateName']?.toString();
    stateCode = json['stateCode']?.toString();
    status = json['status'];
    createBy = json['createBy']?.toString();
    updateBy = json['updateBy']?.toString();
    createByIp = json['createByIp']?.toString();
    updateByIp = json['updateByIp']?.toString();
    createdAt = json['createdAt']?.toString();
    updatedAt = json['updatedAt']?.toString();
    countryMasterID = json['countryMasterID'];
    countryMaster = json['countryMaster'] != null ? CountryMaster.fromJson(json['countryMaster']) : null;
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['stateMasterID'] = stateMasterID;
    data['stateName'] = stateName;
    data['stateCode'] = stateCode;
    data['status'] = status;
    data['createBy'] = createBy;
    data['updateBy'] = updateBy;
    data['createByIp'] = createByIp;
    data['updateByIp'] = updateByIp;
    data['createdAt'] = createdAt;
    data['updatedAt'] = updatedAt;
    data['countryMasterID'] = countryMasterID;
    if (countryMaster != null) {
      data['countryMaster'] = countryMaster!.toJson();
    }
    return data;
  }
}

class CountryMaster {
  dynamic countryMasterID;
  String? countryName;
  String? countryCode;
  dynamic status;
  String? createBy;
  String? updateBy;
  String? createByIp;
  String? updateByIp;
  String? createdAt;
  String? updatedAt;

  CountryMaster({
    this.countryMasterID,
    this.countryName,
    this.countryCode,
    this.status,
    this.createBy,
    this.updateBy,
    this.createByIp,
    this.updateByIp,
    this.createdAt,
    this.updatedAt,
  });

  CountryMaster.fromJson(Map<String, dynamic> json) {
    countryMasterID = json['countryMasterID'];
    countryName = json['countryName']?.toString();
    countryCode = json['countryCode']?.toString();
    status = json['status'];
    createBy = json['createBy']?.toString();
    updateBy = json['updateBy']?.toString();
    createByIp = json['createByIp']?.toString();
    updateByIp = json['updateByIp']?.toString();
    createdAt = json['createdAt']?.toString();
    updatedAt = json['updatedAt']?.toString();
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['countryMasterID'] = countryMasterID;
    data['countryName'] = countryName;
    data['countryCode'] = countryCode;
    data['status'] = status;
    data['createBy'] = createBy;
    data['updateBy'] = updateBy;
    data['createByIp'] = createByIp;
    data['updateByIp'] = updateByIp;
    data['createdAt'] = createdAt;
    data['updatedAt'] = updatedAt;
    return data;
  }
}

class CompanyMaster {
  dynamic companyMasterID;
  String? companyName;
  String? companyAddress;
  String? companyWebsite;
  String? companyEmail;
  String? companyLogo;
  String? cpName;
  String? cpMobileNo;
  String? cpEmail;
  String? parentCompanyMasterID;
  String? subCompanyRequired;
  String? status;
  String? employeeCodePattern;
  String? expenseDatePicker;
  bool? otp;
  String? createBy;
  String? updateBy;
  String? createByIp;
  String? updateByIp;
  String? panNumber;
  String? tanNumber;
  String? companyDescription;
  String? employeeCodeType;
  String? authorizedSignature;
  String? customerListPreference;
  String? ownerName;
  String? ownerFatherName;
  bool? tdsdeduction;
  bool? uniqueEmpCode;
  String? cinNumber;
  String? setUpTime;
  String? fileUploadType;
  String? letterHead;
  String? weekOffSalaryType;
  dynamic payheadMasterId;
  String? ptDeduction;
  bool? addUserStepper;
  bool? visitGeoCheck;
  dynamic visitGeoRadius;
  bool? showVisitCheckInAttachment;
  bool? requiredVisitCheckInAttachment;
  bool? showVisitCheckOutAttachment;
  bool? requiredVisitCheckOutAttachment;
  String? uniqueCompanyCode;
  dynamic timezoneID;
  bool? otpForLogin;
  String? loginOtpMethod;
  dynamic inquiryID;
  String? distanceMethod;
  bool? visitAutoCheck;
  String? otBasedOn;
  bool? isAttnStatusChangeable;
  dynamic empCodeSeqLen;
  String? deleteBy;
  String? empCodeAutoStartsFrom;
  String? createdAt;
  String? updatedAt;
  String? deletedAt;
  dynamic cityMasterID;
  dynamic companyTypeid;

  CompanyMaster({
    this.companyMasterID,
    this.companyName,
    this.companyAddress,
    this.companyWebsite,
    this.companyEmail,
    this.companyLogo,
    this.cpName,
    this.cpMobileNo,
    this.cpEmail,
    this.parentCompanyMasterID,
    this.subCompanyRequired,
    this.status,
    this.employeeCodePattern,
    this.expenseDatePicker,
    this.otp,
    this.createBy,
    this.updateBy,
    this.createByIp,
    this.updateByIp,
    this.panNumber,
    this.tanNumber,
    this.companyDescription,
    this.employeeCodeType,
    this.authorizedSignature,
    this.customerListPreference,
    this.ownerName,
    this.ownerFatherName,
    this.tdsdeduction,
    this.uniqueEmpCode,
    this.cinNumber,
    this.setUpTime,
    this.fileUploadType,
    this.letterHead,
    this.weekOffSalaryType,
    this.payheadMasterId,
    this.ptDeduction,
    this.addUserStepper,
    this.visitGeoCheck,
    this.visitGeoRadius,
    this.showVisitCheckInAttachment,
    this.requiredVisitCheckInAttachment,
    this.showVisitCheckOutAttachment,
    this.requiredVisitCheckOutAttachment,
    this.uniqueCompanyCode,
    this.timezoneID,
    this.otpForLogin,
    this.loginOtpMethod,
    this.inquiryID,
    this.distanceMethod,
    this.visitAutoCheck,
    this.otBasedOn,
    this.isAttnStatusChangeable,
    this.empCodeSeqLen,
    this.deleteBy,
    this.empCodeAutoStartsFrom,
    this.createdAt,
    this.updatedAt,
    this.deletedAt,
    this.cityMasterID,
    this.companyTypeid,
  });

  CompanyMaster.fromJson(Map<String, dynamic> json) {
    companyMasterID = json['companyMasterID'];
    companyName = json['companyName']?.toString();
    companyAddress = json['companyAddress']?.toString();
    companyWebsite = json['companyWebsite']?.toString();
    companyEmail = json['companyEmail']?.toString();
    companyLogo = json['companyLogo']?.toString();
    cpName = json['cpName']?.toString();
    cpMobileNo = json['cpMobileNo']?.toString();
    cpEmail = json['cpEmail']?.toString();
    parentCompanyMasterID = json['parentCompanyMasterID']?.toString();
    subCompanyRequired = json['subCompanyRequired']?.toString();
    status = json['status']?.toString();
    employeeCodePattern = json['employeeCodePattern']?.toString();
    expenseDatePicker = json['expenseDatePicker']?.toString();
    otp = json['otp'];
    createBy = json['createBy']?.toString();
    updateBy = json['updateBy']?.toString();
    createByIp = json['createByIp']?.toString();
    updateByIp = json['updateByIp']?.toString();
    panNumber = json['panNumber']?.toString();
    tanNumber = json['tanNumber']?.toString();
    companyDescription = json['companyDescription']?.toString();
    employeeCodeType = json['employeeCodeType']?.toString();
    authorizedSignature = json['authorizedSignature']?.toString();
    customerListPreference = json['customerListPreference']?.toString();
    ownerName = json['ownerName']?.toString();
    ownerFatherName = json['ownerFatherName']?.toString();
    tdsdeduction = json['tdsdeduction'];
    uniqueEmpCode = json['uniqueEmpCode'];
    cinNumber = json['cinNumber']?.toString();
    setUpTime = json['setUpTime']?.toString();
    fileUploadType = json['fileUploadType']?.toString();
    letterHead = json['letterHead']?.toString();
    weekOffSalaryType = json['weekOffSalaryType']?.toString();
    payheadMasterId = json['payheadMasterId'];
    ptDeduction = json['ptDeduction']?.toString();
    addUserStepper = json['addUserStepper'];
    visitGeoCheck = json['visit_geo_check'];
    visitGeoRadius = json['visit_geo_radius'];
    showVisitCheckInAttachment = json['showVisitCheckInAttachment'];
    requiredVisitCheckInAttachment = json['requiredVisitCheckInAttachment'];
    showVisitCheckOutAttachment = json['showVisitCheckOutAttachment'];
    requiredVisitCheckOutAttachment = json['requiredVisitCheckOutAttachment'];
    uniqueCompanyCode = json['uniqueCompanyCode']?.toString();
    timezoneID = json['timezoneID'];
    otpForLogin = json['otpForLogin'];
    loginOtpMethod = json['loginOtpMethod']?.toString();
    inquiryID = json['inquiryID'];
    distanceMethod = json['distanceMethod']?.toString();
    visitAutoCheck = json['visit_Auto_Check'];
    otBasedOn = json['otBasedOn']?.toString();
    isAttnStatusChangeable = json['isAttnStatusChangeable'];
    empCodeSeqLen = json['empCodeSeqLen'];
    deleteBy = json['deleteBy']?.toString();
    empCodeAutoStartsFrom = json['empCodeAutoStartsFrom']?.toString();
    createdAt = json['createdAt']?.toString();
    updatedAt = json['updatedAt']?.toString();
    deletedAt = json['deletedAt']?.toString();
    cityMasterID = json['cityMasterID'];
    companyTypeid = json['companyTypeid'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['companyMasterID'] = companyMasterID;
    data['companyName'] = companyName;
    data['companyAddress'] = companyAddress;
    data['companyWebsite'] = companyWebsite;
    data['companyEmail'] = companyEmail;
    data['companyLogo'] = companyLogo;
    data['cpName'] = cpName;
    data['cpMobileNo'] = cpMobileNo;
    data['cpEmail'] = cpEmail;
    data['parentCompanyMasterID'] = parentCompanyMasterID;
    data['subCompanyRequired'] = subCompanyRequired;
    data['status'] = status;
    data['employeeCodePattern'] = employeeCodePattern;
    data['expenseDatePicker'] = expenseDatePicker;
    data['otp'] = otp;
    data['createBy'] = createBy;
    data['updateBy'] = updateBy;
    data['createByIp'] = createByIp;
    data['updateByIp'] = updateByIp;
    data['panNumber'] = panNumber;
    data['tanNumber'] = tanNumber;
    data['companyDescription'] = companyDescription;
    data['employeeCodeType'] = employeeCodeType;
    data['authorizedSignature'] = authorizedSignature;
    data['customerListPreference'] = customerListPreference;
    data['ownerName'] = ownerName;
    data['ownerFatherName'] = ownerFatherName;
    data['tdsdeduction'] = tdsdeduction;
    data['uniqueEmpCode'] = uniqueEmpCode;
    data['cinNumber'] = cinNumber;
    data['setUpTime'] = setUpTime;
    data['fileUploadType'] = fileUploadType;
    data['letterHead'] = letterHead;
    data['weekOffSalaryType'] = weekOffSalaryType;
    data['payheadMasterId'] = payheadMasterId;
    data['ptDeduction'] = ptDeduction;
    data['addUserStepper'] = addUserStepper;
    data['visit_geo_check'] = visitGeoCheck;
    data['visit_geo_radius'] = visitGeoRadius;
    data['showVisitCheckInAttachment'] = showVisitCheckInAttachment;
    data['requiredVisitCheckInAttachment'] = requiredVisitCheckInAttachment;
    data['showVisitCheckOutAttachment'] = showVisitCheckOutAttachment;
    data['requiredVisitCheckOutAttachment'] = requiredVisitCheckOutAttachment;
    data['uniqueCompanyCode'] = uniqueCompanyCode;
    data['timezoneID'] = timezoneID;
    data['otpForLogin'] = otpForLogin;
    data['loginOtpMethod'] = loginOtpMethod;
    data['inquiryID'] = inquiryID;
    data['distanceMethod'] = distanceMethod;
    data['visit_Auto_Check'] = visitAutoCheck;
    data['otBasedOn'] = otBasedOn;
    data['isAttnStatusChangeable'] = isAttnStatusChangeable;
    data['empCodeSeqLen'] = empCodeSeqLen;
    data['deleteBy'] = deleteBy;
    data['empCodeAutoStartsFrom'] = empCodeAutoStartsFrom;
    data['createdAt'] = createdAt;
    data['updatedAt'] = updatedAt;
    data['deletedAt'] = deletedAt;
    data['cityMasterID'] = cityMasterID;
    data['companyTypeid'] = companyTypeid;
    return data;
  }
}

class VisitAuthDetail {
  String? visitAuthorizationID;
  String? visitID;
  String? userMasterID;
  int? authStatus;
  String? remarks;
  String? createBy;
  String? updateBy;
  String? deleteBy;
  String? createByIp;
  String? updateByIp;
  String? deleteByIp;
  String? createdAt;
  String? updatedAt;
  String? deletedAt;
  AuthPerson? authPerson;

  VisitAuthDetail({
    this.visitAuthorizationID,
    this.visitID,
    this.userMasterID,
    this.authStatus,
    this.remarks,
    this.createBy,
    this.updateBy,
    this.deleteBy,
    this.createByIp,
    this.updateByIp,
    this.deleteByIp,
    this.createdAt,
    this.updatedAt,
    this.deletedAt,
    this.authPerson,
  });

  VisitAuthDetail.fromJson(Map<String, dynamic> json) {
    visitAuthorizationID = json['visitAuthorizationID']?.toString();
    visitID = json['visitID']?.toString();
    userMasterID = json['userMasterID']?.toString();
    authStatus = json['authStatus'];
    remarks = json['remarks']?.toString();
    createBy = json['createBy']?.toString();
    updateBy = json['updateBy']?.toString();
    deleteBy = json['deleteBy']?.toString();
    createByIp = json['createByIp']?.toString();
    updateByIp = json['updateByIp']?.toString();
    deleteByIp = json['deleteByIp']?.toString();
    createdAt = json['createdAt']?.toString();
    updatedAt = json['updatedAt']?.toString();
    deletedAt = json['deletedAt']?.toString();
    authPerson = json['authPerson'] != null ? AuthPerson.fromJson(json['authPerson']) : null;
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['visitAuthorizationID'] = visitAuthorizationID;
    data['visitID'] = visitID;
    data['userMasterID'] = userMasterID;
    data['authStatus'] = authStatus;
    data['remarks'] = remarks;
    data['createBy'] = createBy;
    data['updateBy'] = updateBy;
    data['deleteBy'] = deleteBy;
    data['createByIp'] = createByIp;
    data['updateByIp'] = updateByIp;
    data['deleteByIp'] = deleteByIp;
    data['createdAt'] = createdAt;
    data['updatedAt'] = updatedAt;
    data['deletedAt'] = deletedAt;
    if (authPerson != null) {
      data['authPerson'] = authPerson!.toJson();
    }
    return data;
  }
}

class AuthPerson {
  String? displayName;

  AuthPerson({this.displayName});

  AuthPerson.fromJson(Map<String, dynamic> json) {
    displayName = json['displayName']?.toString();
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['displayName'] = displayName;
    return data;
  }
}
