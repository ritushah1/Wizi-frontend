class ExpensePolicyMasterListModel {
  int? status;
  List<Data>? data;
  int? totalcount;

  ExpensePolicyMasterListModel({this.status, this.data, this.totalcount});

  ExpensePolicyMasterListModel.fromJson(Map<String, dynamic> json) {
    status = json['status'];
    if (json['data'] != null) {
      data = <Data>[];
      json['data'].forEach((v) {
        data!.add(Data.fromJson(v));
      });
    }
    totalcount = json['totalcount'];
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
  String? createdByName;
  String? designations;
  num? maxAmountMetro;
  num? maxAmountNonMetro;
  List<OwnVehicleRate>? ownVehicleRates;
  List<String>? transportOptions;
  num? accommodationMetroRate;
  num? accommodationNonMetroRate;
  num? foodMetroRate;
  num? foodNonMetroRate;
  List<OwnVehicleRate>? vehicleRates;
  List<TransportOption>? outstationTransports;
  List<TransportOption>? localTransports;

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
    this.createdByName,
    this.designations,
    this.maxAmountMetro,
    this.maxAmountNonMetro,
    this.ownVehicleRates,
    this.transportOptions,
    this.accommodationMetroRate,
    this.accommodationNonMetroRate,
    this.foodMetroRate,
    this.foodNonMetroRate,
    this.vehicleRates,
    this.outstationTransports,
    this.localTransports,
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
    maxAmountMetro = json['maxAmountMetro'] is num ? json['maxAmountMetro'] : (json['maxAmountMetro'] != null ? num.tryParse(json['maxAmountMetro'].toString()) : null);
    maxAmountNonMetro = json['maxAmountNonMetro'] is num ? json['maxAmountNonMetro'] : (json['maxAmountNonMetro'] != null ? num.tryParse(json['maxAmountNonMetro'].toString()) : null);
    
    accommodationMetroRate = json['accommodationMetroRate'] is num ? json['accommodationMetroRate'] : (json['accommodationMetroRate'] != null ? num.tryParse(json['accommodationMetroRate'].toString()) : null);
    accommodationNonMetroRate = json['accommodationNonMetroRate'] is num ? json['accommodationNonMetroRate'] : (json['accommodationNonMetroRate'] != null ? num.tryParse(json['accommodationNonMetroRate'].toString()) : null);
    foodMetroRate = json['foodMetroRate'] is num ? json['foodMetroRate'] : (json['foodMetroRate'] != null ? num.tryParse(json['foodMetroRate'].toString()) : null);
    foodNonMetroRate = json['foodNonMetroRate'] is num ? json['foodNonMetroRate'] : (json['foodNonMetroRate'] != null ? num.tryParse(json['foodNonMetroRate'].toString()) : null);
    
    if (json['ownVehicleRates'] != null) {
      ownVehicleRates = <OwnVehicleRate>[];
      json['ownVehicleRates'].forEach((v) {
        ownVehicleRates!.add(OwnVehicleRate.fromJson(v));
      });
    }

    if (json['vehicleRates'] != null) {
      vehicleRates = <OwnVehicleRate>[];
      json['vehicleRates'].forEach((v) {
        vehicleRates!.add(OwnVehicleRate.fromJson(v));
      });
    }
    
    if (json['transportOptions'] != null) {
      transportOptions = List<String>.from(json['transportOptions']);
    }

    if (json['outstationTransports'] != null) {
      outstationTransports = <TransportOption>[];
      json['outstationTransports'].forEach((v) {
        outstationTransports!.add(TransportOption.fromJson(v));
      });
    }

    if (json['localTransports'] != null) {
      localTransports = <TransportOption>[];
      json['localTransports'].forEach((v) {
        localTransports!.add(TransportOption.fromJson(v));
      });
    }
    
    // Check both field names (ExpenseHead and expenseHead)
    if (json['ExpenseHead'] != null) {
      expenseHead = ExpenseHead.fromJson(json['ExpenseHead']);
    } else if (json['expenseHead'] != null) {
      expenseHead = ExpenseHead.fromJson(json['expenseHead']);
    } else {
      expenseHead = null;
    }
    
    if (json['expenseDesignations'] != null) {
      expenseDesignations = <ExpenseDesignations>[];
      json['expenseDesignations'].forEach((v) {
        expenseDesignations!.add(ExpenseDesignations.fromJson(v));
      });
    }
    createdByName = json['createdByName']?.toString();
    designations = json['designations']?.toString();
    if ((designations == null || designations == "-") && expenseDesignations != null && expenseDesignations!.isNotEmpty) {
      designations = expenseDesignations!
          .map((ed) => ed.designation?.designationName)
          .whereType<String>()
          .join(", ");
    }
  }

  String get displayExpenseType {
    if (expenseType == "accommodation") return "Accommodation";
    if (expenseType == "food") return "Food";
    if (expenseType == "ownVehicle") return "Own Vehicle";
    if (expenseType == "outstationTravel") return "Outstation Transport";
    if (expenseType == "localTransport") return "Local Transport";
    return expenseType ?? "-";
  }
}

class ExpenseHead {
  int? expenseHeadId;
  String? expenseHead;
  int? companyMasterID;
  CompanyMaster? companyMaster;

  ExpenseHead({
    this.expenseHeadId,
    this.expenseHead,
    this.companyMasterID,
    this.companyMaster,
  });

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

class OwnVehicleRate {
  int? stateID;
  String? stateName;
  num? twoWheelerRate;
  num? fourWheelerRate;

  OwnVehicleRate({this.stateID, this.stateName, this.twoWheelerRate, this.fourWheelerRate});

  OwnVehicleRate.fromJson(Map<String, dynamic> json) {
    stateID = json['stateMasterID'] is int
        ? json['stateMasterID']
        : (json['stateMasterID'] != null
            ? int.tryParse(json['stateMasterID'].toString())
            : (json['stateID'] is int
                ? json['stateID']
                : (json['stateID'] != null ? int.tryParse(json['stateID'].toString()) : null)));
    stateName = json['stateName']?.toString();
    twoWheelerRate = json['twoWheelerRate'] is num ? json['twoWheelerRate'] : (json['twoWheelerRate'] != null ? num.tryParse(json['twoWheelerRate'].toString()) : null);
    fourWheelerRate = json['fourWheelerRate'] is num ? json['fourWheelerRate'] : (json['fourWheelerRate'] != null ? num.tryParse(json['fourWheelerRate'].toString()) : null);
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['stateMasterID'] = this.stateID;
    data['stateName'] = this.stateName ?? "";
    data['twoWheelerRate'] = this.twoWheelerRate;
    data['fourWheelerRate'] = this.fourWheelerRate;
    return data;
  }
}

class TransportOption {
  String? name;
  TransportOption({this.name});
  TransportOption.fromJson(Map<String, dynamic> json) {
    name = json['name']?.toString();
  }
  Map<String, dynamic> toJson() {
    return {'name': name};
  }
}
