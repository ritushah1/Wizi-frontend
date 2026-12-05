class ExpensePolicyMasterEditModel {
  int? status;
  Data? data;

  ExpensePolicyMasterEditModel({this.status, this.data});

  ExpensePolicyMasterEditModel.fromJson(Map<String, dynamic> json) {
    status = json['status'];
    data = json['data'] != null ? Data.fromJson(json['data']) : null;
  }
}

class Data {
  String? expensePolicyID;
  String? headID;
  String? effectiveDate;
  String? expenseType;
  String? policyName;
  int? status;
  String? createBy;
  String? createdAt;
  String? updatedAt;
  ExpenseHead? expenseHead;
  List<ExpenseDesignations>? expenseDesignations;
  List<AccomodationExpenseRules>? accomodationExpenseRules;
  List<FoodExpenseRules>? foodExpenseRules;
  List<OwnVehicleExpenseRules>? ownVehicleExpenseRules;
  List<ExpenseTransportRules>? expenseTransportRules;

  Data({
    this.expensePolicyID,
    this.headID,
    this.effectiveDate,
    this.expenseType,
    this.policyName,
    this.status,
    this.createBy,
    this.createdAt,
    this.updatedAt,
    this.expenseHead,
    this.expenseDesignations,
    this.accomodationExpenseRules,
    this.foodExpenseRules,
    this.ownVehicleExpenseRules,
    this.expenseTransportRules,
  });

  Data.fromJson(Map<String, dynamic> json) {
    expensePolicyID = json['expensePolicyID']?.toString();
    headID = json['headID']?.toString();
    effectiveDate = json['effectiveDate']?.toString();
    expenseType = json['expenseType']?.toString();
    policyName = json['policyName']?.toString();
    status = json['status'] is int ? json['status'] : (json['status'] != null ? int.tryParse(json['status'].toString()) : null);
    createBy = json['createBy']?.toString();
    createdAt = json['createdAt']?.toString();
    updatedAt = json['updatedAt']?.toString();
    expenseHead = json['ExpenseHead'] != null
        ? ExpenseHead.fromJson(json['ExpenseHead'])
        : (json['expenseHead'] != null ? ExpenseHead.fromJson(json['expenseHead']) : null);
    if (json['expenseDesignations'] != null) {
      expenseDesignations = <ExpenseDesignations>[];
      json['expenseDesignations'].forEach((v) {
        expenseDesignations!.add(ExpenseDesignations.fromJson(v));
      });
    }
    if (json['accomodationExpenseRules'] != null) {
      accomodationExpenseRules = <AccomodationExpenseRules>[];
      json['accomodationExpenseRules'].forEach((v) {
        accomodationExpenseRules!.add(AccomodationExpenseRules.fromJson(v));
      });
    }
    if (json['foodExpenseRules'] != null) {
      foodExpenseRules = <FoodExpenseRules>[];
      json['foodExpenseRules'].forEach((v) {
        foodExpenseRules!.add(FoodExpenseRules.fromJson(v));
      });
    }
    if (json['ownVehicleExpenseRules'] != null) {
      ownVehicleExpenseRules = <OwnVehicleExpenseRules>[];
      json['ownVehicleExpenseRules'].forEach((v) {
        ownVehicleExpenseRules!.add(OwnVehicleExpenseRules.fromJson(v));
      });
    }
    if (json['expenseTransportRules'] != null) {
      expenseTransportRules = <ExpenseTransportRules>[];
      json['expenseTransportRules'].forEach((v) {
        expenseTransportRules!.add(ExpenseTransportRules.fromJson(v));
      });
    }
  }
}

class ExpenseHead {
  int? expenseHeadId;
  String? expenseHead;
  int? companyMasterID;
  CompanyMaster? companyMaster;

  ExpenseHead({this.expenseHeadId, this.expenseHead, this.companyMasterID, this.companyMaster});

  ExpenseHead.fromJson(Map<String, dynamic> json) {
    expenseHeadId = json['expenseHeadId'] is int ? json['expenseHeadId'] : (json['expenseHeadId'] != null ? int.tryParse(json['expenseHeadId'].toString()) : null);
    expenseHead = json['expenseHead']?.toString();
    companyMasterID = json['companyMasterID'] is int ? json['companyMasterID'] : (json['companyMasterID'] != null ? int.tryParse(json['companyMasterID'].toString()) : null);
    companyMaster = json['companyMaster'] != null
        ? CompanyMaster.fromJson(json['companyMaster'])
        : null;
  }
}

class CompanyMaster {
  int? companyMasterID;
  String? companyName;

  CompanyMaster({this.companyMasterID, this.companyName});

  CompanyMaster.fromJson(Map<String, dynamic> json) {
    companyMasterID = json['companyMasterID'] is int ? json['companyMasterID'] : (json['companyMasterID'] != null ? int.tryParse(json['companyMasterID'].toString()) : null);
    companyName = json['companyName']?.toString();
  }
}

class ExpenseDesignations {
  String? expenseDesignationID;
  String? expensePolicyID;
  String? designationID;
  int? status;
  String? createBy;
  String? createdAt;
  String? updatedAt;
  Designation? designation;

  ExpenseDesignations({
    this.expenseDesignationID,
    this.expensePolicyID,
    this.designationID,
    this.status,
    this.createBy,
    this.createdAt,
    this.updatedAt,
    this.designation,
  });

  ExpenseDesignations.fromJson(Map<String, dynamic> json) {
    expenseDesignationID = json['expenseDesignationID']?.toString();
    expensePolicyID = json['expensePolicyID']?.toString();
    designationID = json['designationID']?.toString();
    status = json['status'] is int ? json['status'] : (json['status'] != null ? int.tryParse(json['status'].toString()) : null);
    createBy = json['createBy']?.toString();
    createdAt = json['createdAt']?.toString();
    updatedAt = json['updatedAt']?.toString();
    designation = json['Designation'] != null
        ? Designation.fromJson(json['Designation'])
        : (json['designation'] != null ? Designation.fromJson(json['designation']) : null);
  }
}

class Designation {
  int? designationId;
  String? designationName;

  Designation({this.designationId, this.designationName});

  Designation.fromJson(Map<String, dynamic> json) {
    designationId = json['designationId'] is int ? json['designationId'] : (json['designationId'] != null ? int.tryParse(json['designationId'].toString()) : null);
    designationName = json['designationName']?.toString();
  }
}

class AccomodationExpenseRules {
  String? accomodationExpenseRuleID;
  String? expensePolicyID;
  dynamic priceMetro;
  dynamic priceNonMetro;
  int? status;
  String? createBy;
  String? createdAt;
  String? updatedAt;

  AccomodationExpenseRules({
    this.accomodationExpenseRuleID,
    this.expensePolicyID,
    this.priceMetro,
    this.priceNonMetro,
    this.status,
    this.createBy,
    this.createdAt,
    this.updatedAt,
  });

  AccomodationExpenseRules.fromJson(Map<String, dynamic> json) {
    accomodationExpenseRuleID = json['accomodationExpenseRuleID']?.toString();
    expensePolicyID = json['expensePolicyID']?.toString();
    priceMetro = json['priceMetro'];
    priceNonMetro = json['priceNonMetro'];
    status = json['status'] is int ? json['status'] : (json['status'] != null ? int.tryParse(json['status'].toString()) : null);
    createBy = json['createBy']?.toString();
    createdAt = json['createdAt']?.toString();
    updatedAt = json['updatedAt']?.toString();
  }
}

class FoodExpenseRules {
  String? foodExpenseRuleID;
  String? expensePolicyID;
  dynamic priceMetro;
  dynamic priceNonMetro;
  int? status;
  String? createBy;
  String? createdAt;
  String? updatedAt;

  FoodExpenseRules({
    this.foodExpenseRuleID,
    this.expensePolicyID,
    this.priceMetro,
    this.priceNonMetro,
    this.status,
    this.createBy,
    this.createdAt,
    this.updatedAt,
  });

  FoodExpenseRules.fromJson(Map<String, dynamic> json) {
    foodExpenseRuleID = json['foodExpenseRuleID']?.toString();
    expensePolicyID = json['expensePolicyID']?.toString();
    priceMetro = json['priceMetro'];
    priceNonMetro = json['priceNonMetro'];
    status = json['status'] is int ? json['status'] : (json['status'] != null ? int.tryParse(json['status'].toString()) : null);
    createBy = json['createBy']?.toString();
    createdAt = json['createdAt']?.toString();
    updatedAt = json['updatedAt']?.toString();
  }
}

class OwnVehicleExpenseRules {
  String? ownVehicleExpenseRuleID;
  String? expensePolicyID;
  int? stateID;
  String? stateName;
  dynamic twoWheelerRate;
  dynamic fourWheelerRate;
  int? status;
  String? createBy;
  String? createdAt;
  String? updatedAt;

  OwnVehicleExpenseRules({
    this.ownVehicleExpenseRuleID,
    this.expensePolicyID,
    this.stateID,
    this.stateName,
    this.twoWheelerRate,
    this.fourWheelerRate,
    this.status,
    this.createBy,
    this.createdAt,
    this.updatedAt,
  });

  OwnVehicleExpenseRules.fromJson(Map<String, dynamic> json) {
    ownVehicleExpenseRuleID = json['ownVehicleExpenseRuleID']?.toString();
    expensePolicyID = json['expensePolicyID']?.toString();
    stateID = json['stateMasterID'] is int
        ? json['stateMasterID']
        : (json['stateMasterID'] != null
            ? int.tryParse(json['stateMasterID'].toString())
            : (json['stateID'] is int
                ? json['stateID']
                : (json['stateID'] != null ? int.tryParse(json['stateID'].toString()) : null)));
    stateName = json['stateName']?.toString();
    twoWheelerRate = json['twoWheelerRate'] ?? json['priceMetro'];
    fourWheelerRate = json['fourWheelerRate'] ?? json['priceNonMetro'];
    status = json['status'] is int ? json['status'] : (json['status'] != null ? int.tryParse(json['status'].toString()) : null);
    createBy = json['createBy']?.toString();
    createdAt = json['createdAt']?.toString();
    updatedAt = json['updatedAt']?.toString();
  }
}

class ExpenseTransportRules {
  String? expenseTransportRuleID;
  String? expensePolicyID;
  String? name;
  int? status;
  String? createBy;
  String? createdAt;
  String? updatedAt;

  ExpenseTransportRules({
    this.expenseTransportRuleID,
    this.expensePolicyID,
    this.name,
    this.status,
    this.createBy,
    this.createdAt,
    this.updatedAt,
  });

  ExpenseTransportRules.fromJson(Map<String, dynamic> json) {
    expenseTransportRuleID = json['expenseTransportRuleID']?.toString();
    expensePolicyID = json['expensePolicyID']?.toString();
    name = json['name']?.toString() ?? json['transportName']?.toString();
    status = json['status'] is int ? json['status'] : (json['status'] != null ? int.tryParse(json['status'].toString()) : null);
    createBy = json['createBy']?.toString();
    createdAt = json['createdAt']?.toString();
    updatedAt = json['updatedAt']?.toString();
  }
}
