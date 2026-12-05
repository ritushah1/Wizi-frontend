class MyPayModel {
  int? status;
  String? message;
  List<List<Data>>? data;

  MyPayModel({this.status, this.message, this.data});

  MyPayModel.fromJson(Map<String, dynamic> json) {
    status = json['status'];
    message = json['message'];
    if (json['data'] != null) {
      data = <List<Data>>[];
      json['data'].forEach((list) {
        List<Data> dataList = [];
        list.forEach((v) {
          dataList.add(Data.fromJson(v));
        });
        data!.add(dataList);
      });
    }
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['status'] = this.status;
    data['message'] = this.message;
    if (this.data != null) {
      data['data'] = this.data!.map((list) => list.map((data) => data.toJson()).toList()).toList();
    }
    return data;
  }
}

class Data {
  dynamic payheadMasterId;
  String? payheadName;
  dynamic employeeSalaryAmount;
  dynamic salaryFromYYYYMM;
  String? baseOnCalculation;
  String? formula;
  String? salaryFieldSrNo;
  String? yearmonth;
  String? considerIn;
  bool? current;
  dynamic yearlyAmount;

  Data(
      {this.payheadName,
      this.payheadMasterId,
      this.employeeSalaryAmount,
      this.salaryFromYYYYMM,
      this.baseOnCalculation,
      this.formula,
      this.salaryFieldSrNo,
      this.current,
      this.yearlyAmount,
      this.considerIn,
      this.yearmonth});

  Data.fromJson(Map<String, dynamic> json) {
    payheadName = json['payheadName'];
    payheadMasterId = json['payheadMasterId'].toString();
    employeeSalaryAmount = json['EmployeeSalaryAmount'];
    salaryFromYYYYMM = json['salaryFromYYYYMM'];
    baseOnCalculation = json['baseOnCalculation'];
    considerIn = json['considerIn'];
    formula = json['formula'];
    salaryFieldSrNo = json['salaryFieldSrNo'];
    yearmonth = json['yearmonth'];
    current = json['current'] ?? false;
    yearlyAmount = json['yearlyAmount'] ?? '';
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['payheadName'] = this.payheadName;
    data['payheadMasterId'] = this.payheadMasterId;
    data['EmployeeSalaryAmount'] = this.employeeSalaryAmount;
    data['salaryFromYYYYMM'] = this.salaryFromYYYYMM;
    data['baseOnCalculation'] = this.baseOnCalculation;
    data['formula'] = this.formula;
    data['considerIn'] = this.considerIn;
    data['salaryFieldSrNo'] = this.salaryFieldSrNo;
    data['yearmonth'] = this.yearmonth;
    data['current'] = this.current;
    data['yearlyAmount'] = this.yearlyAmount;
    return data;
  }
}
