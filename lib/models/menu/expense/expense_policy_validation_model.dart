class ExpensePolicyValidationModel {
  int? status;
  ExpensePolicyValidationData? data;
  String? message;

  ExpensePolicyValidationModel({this.status, this.data, this.message});

  ExpensePolicyValidationModel.fromJson(Map<String, dynamic> json) {
    status = json['status'];
    message = json['message'];
    data = json['data'] != null ? ExpensePolicyValidationData.fromJson(json['data']) : null;
  }
}

class ExpensePolicyValidationData {
  String? expensePolicyID;
  String? policyName;
  String? expenseType;
  Rates? rates;
  List<TransportOption>? transportOptions;
  List<VehicleRates>? vehicleRates;

  ExpensePolicyValidationData(
      {this.expensePolicyID,
      this.policyName,
      this.expenseType,
      this.rates,
      this.transportOptions,
      this.vehicleRates});

  ExpensePolicyValidationData.fromJson(Map<String, dynamic> json) {
    expensePolicyID = json['expensePolicyID']?.toString();
    policyName = json['policyName'];
    expenseType = json['expenseType'];
    rates = json['rates'] != null ? Rates.fromJson(json['rates']) : null;
    if (json['transportOptions'] != null) {
      transportOptions = <TransportOption>[];
      json['transportOptions'].forEach((v) {
        transportOptions!.add(TransportOption.fromJson(v));
      });
    }
    if (json['vehicleRates'] != null) {
      vehicleRates = <VehicleRates>[];
      json['vehicleRates'].forEach((v) {
        vehicleRates!.add(VehicleRates.fromJson(v));
      });
    }
  }
}

class Rates {
  num? priceMetro;
  num? priceNonMetro;

  Rates({this.priceMetro, this.priceNonMetro});

  Rates.fromJson(Map<String, dynamic> json) {
    priceMetro = json['priceMetro'];
    priceNonMetro = json['priceNonMetro'];
  }
}

class VehicleRates {
  int? stateID;
  num? twoWheelerRate;
  num? fourWheelerRate;

  VehicleRates({this.stateID, this.twoWheelerRate, this.fourWheelerRate});

  VehicleRates.fromJson(Map<String, dynamic> json) {
    stateID = json['stateID'];
    twoWheelerRate = json['twoWheelerRate'];
    fourWheelerRate = json['fourWheelerRate'];
  }
}

class TransportOption {
  String? transportRuleID;
  String? transportName;

  TransportOption({this.transportRuleID, this.transportName});

  TransportOption.fromJson(Map<String, dynamic> json) {
    transportRuleID = json['transportRuleID']?.toString();
    transportName = json['transportName'];
  }
}
