class ExpenseListData {
  ExpenseListData({
    required this.status,
    required this.data,
    required this.totalcount,
  });
  late final int status;
  late final List<Data> data;
  late final int totalcount;

  ExpenseListData.fromJson(Map<String, dynamic> json) {
    status = json['status'];
    data = List.from(json['data']).map((e) => Data.fromJson(e)).toList();
    totalcount = json['totalcount'];
  }

  Map<String, dynamic> toJson() {
    final _data = <String, dynamic>{};
    _data['status'] = status;
    _data['data'] = data.map((e) => e.toJson()).toList();
    _data['totalcount'] = totalcount;
    return _data;
  }
}

class ToursMaster {
  ToursMaster({
    required this.ToursMasterID,
    required this.ToursName,
    required this.FromDate,
    required this.ToDate,
    required this.TotalDays,
    required this.CoPersonId,
    required this.Description,
    required this.UserMasterID,
    required this.authorizationStatus,
    required this.status,
    this.companyMasterID,
    required this.createdAt,
    required this.updatedAt,
  });
  late final String? ToursMasterID;
  late final String? ToursName;
  late final String? FromDate;
  late final String? ToDate;
  late final String? TotalDays;
  late final List<dynamic>? CoPersonId;
  late final String? Description;
  late final String? UserMasterID;
  late final dynamic authorizationStatus;
  late final int? status;
  late final Null companyMasterID;
  late final String? createdAt;
  late final String? updatedAt;

  ToursMaster.fromJson(Map<String, dynamic> json) {
    ToursMasterID = json['ToursMasterID'];
    ToursName = json['ToursName'];
    FromDate = json['FromDate'];
    ToDate = json['ToDate'];
    TotalDays = json['TotalDays'];
    CoPersonId = json['CoPersonId'] ?? [];
    Description = json['Description'];
    UserMasterID = json['UserMasterID'];
    authorizationStatus = json['authorizationStatus'];
    status = json['status'];
    companyMasterID = null;
    createdAt = json['createdAt'];
    updatedAt = json['updatedAt'];
  }

  Map<String, dynamic> toJson() {
    final _data = <String, dynamic>{};
    _data['ToursMasterID'] = ToursMasterID;
    _data['ToursName'] = ToursName;
    _data['FromDate'] = FromDate;
    _data['ToDate'] = ToDate;
    _data['TotalDays'] = TotalDays;
    _data['CoPersonId'] = CoPersonId;
    _data['Description'] = Description;
    _data['UserMasterID'] = UserMasterID;
    _data['authorizationStatus'] = authorizationStatus;
    _data['status'] = status;
    _data['companyMasterID'] = companyMasterID;
    _data['createdAt'] = createdAt;
    _data['updatedAt'] = updatedAt;
    return _data;
  }
}

class Data {
  Data({
    required this.userExpenseTransactionID,
    required this.userExpenseID,
    required this.expenseHeadId,
    required this.expensePriceRuleID,
    required this.expenseAmount,
    required this.attachFile,
    required this.description,
    this.version,
    required this.authorizationStatus,
    required this.status,
    this.createBy,
    this.updateBy,
    this.createByIp,
    this.updateByIp,
    required this.createdAt,
    required this.updatedAt,
    required this.userExpense,
    required this.expenseHead,
    required this.anydataaccepted,
    required this.erpJvid,
    required this.paymentId,
  });
  late final int? userExpenseTransactionID;
  late final int? userExpenseID;
  late final int? expenseHeadId;
  late final int? expensePriceRuleID;
  late final dynamic expenseAmount;
  late final String? attachFile;
  late final String? description;
  late final String? version;
  late final dynamic authorizationStatus;
  late final int? status;
  late final Null createBy;
  late final Null updateBy;
  late final Null createByIp;
  late final Null updateByIp;
  late final String? createdAt;
  late final String? updatedAt;
  late final UserExpense userExpense;
  late final ExpenseHead expenseHead;
  late final int? anydataaccepted;
  dynamic erpJvid;
  dynamic paymentId;

  Data.fromJson(Map<String, dynamic> json) {
    userExpenseTransactionID = json['userExpenseTransactionID'];
    userExpenseID = json['userExpenseID'];
    expenseHeadId = json['expenseHeadId'];
    expensePriceRuleID = json['expensePriceRuleID'] ?? 0;
    expenseAmount = json['expenseAmount'];
    attachFile = json['attachFile'] ?? "";
    description = json['description'] ?? "";
    version = json['version'] == null ? "" : json['version'].toString();
    authorizationStatus = json['authorizationStatus'];
    status = json['status'];
    createBy = null;
    updateBy = null;
    createByIp = null;
    updateByIp = null;
    createdAt = json['createdAt'] ?? "";
    updatedAt = json['updatedAt'] ?? "";
    userExpense = UserExpense.fromJson(json['userExpense']);
    expenseHead = ExpenseHead.fromJson(json['expenseHead']);
    anydataaccepted = json['anydataaccepted'];
    paymentId = json['paymentId'];
    erpJvid = json['erpJvid'];
  }

  Map<String, dynamic> toJson() {
    final _data = <String, dynamic>{};
    _data['userExpenseTransactionID'] = userExpenseTransactionID;
    _data['userExpenseID'] = userExpenseID;
    _data['expenseHeadId'] = expenseHeadId;
    _data['expensePriceRuleID'] = expensePriceRuleID;
    _data['expenseAmount'] = expenseAmount;
    _data['attachFile'] = attachFile;
    _data['description'] = description;
    _data['version'] = version;
    _data['authorizationStatus'] = authorizationStatus;
    _data['status'] = status;
    _data['createBy'] = createBy;
    _data['updateBy'] = updateBy;
    _data['createByIp'] = createByIp;
    _data['updateByIp'] = updateByIp;
    _data['createdAt'] = createdAt;
    _data['updatedAt'] = updatedAt;
    _data['erpJvid'] = erpJvid;
    _data['paymentId'] = paymentId;
    _data['userExpense'] = userExpense.toJson();
    _data['expenseHead'] = expenseHead.toJson();
    _data['anydataaccepted'] = anydataaccepted;
    return _data;
  }
}

class UserExpense {
  UserExpense({
    required this.userExpenseID,
    this.visitID,
    required this.userMasterID,
    this.ToursMasterID,
    required this.expenseDate,
    required this.expenseCategoryId,
    required this.status,
    required this.createBy,
    this.updateBy,
    required this.createByIp,
    this.updateByIp,
    required this.createdAt,
    required this.updatedAt,
    this.visit,
    this.toursMaster,
    required this.expenseCategory,
  });
  late final int? userExpenseID;
  late final int? visitID;
  late final int? userMasterID;
  late final int? ToursMasterID;
  late final String? expenseDate;
  late final int? expenseCategoryId;
  late final int? status;
  late final String? createBy;
  late final Null updateBy;
  late final String? createByIp;
  late final Null updateByIp;
  late final String? createdAt;
  late final String? updatedAt;
  late final Visit? visit;
  late final ToursMaster? toursMaster;
  late final ExpenseCategory expenseCategory;

  UserExpense.fromJson(Map<String, dynamic> json) {
    userExpenseID = json['userExpenseID'];
    visitID = json['visitID'];
    userMasterID = json['userMasterID'];
    ToursMasterID = json["ToursMasterID"];
    expenseDate = json['expense_date'];
    expenseCategoryId = json['expenseCategoryId'];
    status = json['status'];
    createBy = json['createBy'] ?? "";
    updateBy = null;
    createByIp = json['createByIp'] ?? "";
    updateByIp = null;
    createdAt = json['createdAt'] ?? "";
    updatedAt = json['updatedAt'] == null ? "" : json['updateAt'];
    visit = json['visit'] == null ? null : Visit.fromJson(json['visit']);
    toursMaster = json['ToursMaster'] == null ? null : ToursMaster.fromJson(json['ToursMaster']);
    expenseCategory = ExpenseCategory.fromJson(json['expenseCategory']);
  }

  Map<String, dynamic> toJson() {
    final _data = <String, dynamic>{};
    _data['userExpenseID'] = userExpenseID;
    _data['visitID'] = visitID;
    _data['userMasterID'] = userMasterID;
    _data['ToursMasterID'] = ToursMasterID;
    _data['expense_date'] = expenseDate;
    _data['expenseCategoryId'] = expenseCategoryId;
    _data['status'] = status;
    _data['createBy'] = createBy;
    _data['updateBy'] = updateBy;
    _data['createByIp'] = createByIp;
    _data['updateByIp'] = updateByIp;
    _data['createdAt'] = createdAt;
    _data['updatedAt'] = updatedAt;
    _data['visit'] = visit;
    _data['ToursMaster'] = toursMaster;
    _data['expenseCategory'] = expenseCategory.toJson();
    return _data;
  }
}

class Visit {
  Visit({
    required this.visitID,
    required this.customerID,
    required this.assignID,
    required this.coPersonID,
    required this.visitDate,
    required this.visitTime,
    required this.checkInDateTime,
    required this.checkInLatitude,
    required this.checkInLongitude,
    required this.checkInLocation,
    required this.checkOutDateTime,
    required this.checkOutLatitude,
    required this.checkOutLongitude,
    required this.checkOutLocation,
    this.visitStatus,
    required this.status,
    required this.companyMasterID,
    required this.visitpurpose,
    required this.customer,
    required this.customercompany,
  });
  late final int? visitID;
  late final int? customerID;
  late final int? assignID;
  late final List<dynamic> coPersonID;
  late final String? visitDate;
  late final String? visitTime;
  late final String? checkInDateTime;
  late final String? checkInLatitude;
  late final String? checkInLongitude;
  late final String? checkInLocation;
  late final String? checkOutDateTime;
  late final String? checkOutLatitude;
  late final String? checkOutLongitude;
  late final String? checkOutLocation;
  late final String? visitStatus;
  late final String? status;
  late final int? companyMasterID;
  late final String? visitpurpose;
  late final String? customer;
  late final String? customercompany;

  Visit.fromJson(Map<String, dynamic> json) {
    visitID = json['visitID'];
    customerID = json['customerID'];
    assignID = json['assignID'];
    coPersonID = json['coPersonID'];
    visitDate = json['visitDate'];
    visitTime = json['visitTime'];
    checkInDateTime = json['checkInDateTime'] ?? "";
    checkInLatitude = json['checkInLatitude'] ?? "";
    checkInLongitude = json['checkInLongitude'] ?? "";
    checkInLocation = json['checkInLocation'] ?? "";
    checkOutDateTime = json['checkOutDateTime'] ?? "";
    checkOutLatitude = json['checkOutLatitude'] ?? "";
    checkOutLongitude = json['checkOutLongitude'] ?? "";
    checkOutLocation = json['checkOutLocation'] == null ? "" : json['checkOutLongitude'];
    visitStatus = null;
    status = json['status'];
    companyMasterID = json['companyMasterID'];
    visitpurpose = json['visitpurpose'] ?? "";
    customer = json['customer'] ?? "";
    customercompany = json['customercompany'] ?? "";
  }

  Map<String, dynamic> toJson() {
    final _data = <String, dynamic>{};
    _data['visitID'] = visitID;
    _data['customerID'] = customerID;
    _data['assignID'] = assignID;
    _data['coPersonID'] = coPersonID;
    _data['visitDate'] = visitDate;
    _data['visitTime'] = visitTime;
    _data['checkInDateTime'] = checkInDateTime;
    _data['checkInLatitude'] = checkInLatitude;
    _data['checkInLongitude'] = checkInLongitude;
    _data['checkInLocation'] = checkInLocation;
    _data['checkOutDateTime'] = checkOutDateTime;
    _data['checkOutLatitude'] = checkOutLatitude;
    _data['checkOutLongitude'] = checkOutLongitude;
    _data['checkOutLocation'] = checkOutLocation;
    _data['visitStatus'] = visitStatus;
    _data['status'] = status;
    _data['companyMasterID'] = companyMasterID;
    _data['visitpurpose'] = visitpurpose;
    _data['customer'] = customer;
    _data['customercompany'] = customercompany;

    return _data;
  }
}

class ExpenseCategory {
  ExpenseCategory({
    required this.expenseCategoryId,
    required this.expenseCategory,
    required this.companyMasterID,
    required this.status,
  });
  late final int? expenseCategoryId;
  late final String? expenseCategory;
  late final int? companyMasterID;
  late final String? status;

  ExpenseCategory.fromJson(Map<String, dynamic> json) {
    expenseCategoryId = json['expenseCategoryId'];
    expenseCategory = json['expenseCategory'];
    companyMasterID = json['companyMasterID'];
    status = json['status'];
  }

  Map<String, dynamic> toJson() {
    final _data = <String, dynamic>{};
    _data['expenseCategoryId'] = expenseCategoryId;
    _data['expenseCategory'] = expenseCategory;
    _data['companyMasterID'] = companyMasterID;
    _data['status'] = status;
    return _data;
  }
}

class ExpenseHead {
  ExpenseHead({
    required this.expenseHeadId,
    required this.expenseHead,
    required this.expenseCategoryId,
    required this.companyMasterID,
    this.accountHeadID,
    required this.status,
    required this.expenseCategory,
  });
  late final int? expenseHeadId;
  late final String? expenseHead;
  late final int? expenseCategoryId;
  late final int? companyMasterID;
  late final dynamic accountHeadID;
  late final String? status;
  late final ExpenseCategory expenseCategory;

  ExpenseHead.fromJson(Map<String, dynamic> json) {
    expenseHeadId = json['expenseHeadId'];
    expenseHead = json['expenseHead'];
    expenseCategoryId = json['expenseCategoryId'];
    companyMasterID = json['companyMasterID'];
    accountHeadID = null;
    status = json['status'];
    expenseCategory = ExpenseCategory.fromJson(json['expenseCategory']);
  }

  Map<String, dynamic> toJson() {
    final _data = <String, dynamic>{};
    _data['expenseHeadId'] = expenseHeadId;
    _data['expenseHead'] = expenseHead;
    _data['expenseCategoryId'] = expenseCategoryId;
    _data['companyMasterID'] = companyMasterID;
    _data['accountHeadID'] = accountHeadID;
    _data['status'] = status;
    _data['expenseCategory'] = expenseCategory.toJson();
    return _data;
  }
}
