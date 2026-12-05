class SalaryStructureModel {
  int? status;
  List<Data>? data;

  SalaryStructureModel({this.status, this.data});

  SalaryStructureModel.fromJson(Map<String, dynamic> json) {
    status = json['status'];
    if (json['data'] != null) {
      data = <Data>[];
      json['data'].forEach((v) {
        data!.add(new Data.fromJson(v));
      });
    }
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['status'] = this.status;
    if (this.data != null) {
      data['data'] = this.data!.map((v) => v.toJson()).toList();
    }
    return data;
  }
}

class Data {
  String? salaryfieldname;
  String? payheadname;
  String? gradename;
  String? baseoncalculation;
  int? salaryfieldattanchk;
  String? salaryfieldside;
  String? salaryfieldshow;
  String? salaryfieldsrno;
  String? salarymasterid;
  String? usermasterid;
  String? gradesalarystructureid;
  dynamic employeesalaryamount;
  int? employeesalaryper;
  int? salaryfromyyyymm;
  int? payheadmasterid;
  String? salaryfieldround;
  int? salaryfieldroundno;
  int? salaryfieldid;
  String? formula;
  int? gradeStructureID;
  String? stateid;
  int? amountIn;
  List<String>? salaryFieldWhenMonth;
  double? yearlyFinalvalue;
  double? finalvalue;

  Data(
      {this.salaryfieldname,
      this.payheadname,
      this.gradename,
      this.baseoncalculation,
      this.salaryfieldattanchk,
      this.salaryfieldside,
      this.salaryfieldshow,
      this.salaryfieldsrno,
      this.salarymasterid,
      this.usermasterid,
      this.gradesalarystructureid,
      this.employeesalaryamount,
      this.employeesalaryper,
      this.salaryfromyyyymm,
      this.payheadmasterid,
      this.salaryfieldround,
      this.salaryfieldroundno,
      this.salaryfieldid,
      this.formula,
      this.gradeStructureID,
      this.stateid,
      this.amountIn,
      this.salaryFieldWhenMonth,
      this.yearlyFinalvalue,
      this.finalvalue});

  Data.fromJson(Map<String, dynamic> json) {
    salaryfieldname = json['salaryfieldname'];
    payheadname = json['payheadname'];
    gradename = json['gradename'];
    baseoncalculation = json['baseoncalculation'];
    salaryfieldattanchk = json['salaryfieldattanchk'];
    salaryfieldside = json['salaryfieldside'];
    salaryfieldshow = json['salaryfieldshow'];
    salaryfieldsrno = json['salaryfieldsrno'];
    salarymasterid = json['salarymasterid'];
    usermasterid = json['usermasterid'];
    gradesalarystructureid = json['gradesalarystructureid'];
    employeesalaryamount = json['employeesalaryamount'];
    employeesalaryper = json['employeesalaryper'];
    salaryfromyyyymm = json['salaryfromyyyymm'];
    payheadmasterid = json['payheadmasterid'];
    salaryfieldround = json['salaryfieldround'];
    salaryfieldroundno = json['salaryfieldroundno'];
    salaryfieldid = json['salaryfieldid'];
    formula = json['formula'];
    gradeStructureID = json['gradeStructureID'];
    stateid = json['stateid'];
    amountIn = json['AmountIn'];
    salaryFieldWhenMonth = json['salaryFieldWhenMonth']?.cast<String>();
    yearlyFinalvalue = json['yearly_finalvalue'];
    finalvalue = json['finalvalue'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['salaryfieldname'] = this.salaryfieldname;
    data['payheadname'] = this.payheadname;
    data['gradename'] = this.gradename;
    data['baseoncalculation'] = this.baseoncalculation;
    data['salaryfieldattanchk'] = this.salaryfieldattanchk;
    data['salaryfieldside'] = this.salaryfieldside;
    data['salaryfieldshow'] = this.salaryfieldshow;
    data['salaryfieldsrno'] = this.salaryfieldsrno;
    data['salarymasterid'] = this.salarymasterid;
    data['usermasterid'] = this.usermasterid;
    data['gradesalarystructureid'] = this.gradesalarystructureid;
    data['employeesalaryamount'] = this.employeesalaryamount;
    data['employeesalaryper'] = this.employeesalaryper;
    data['salaryfromyyyymm'] = this.salaryfromyyyymm;
    data['payheadmasterid'] = this.payheadmasterid;
    data['salaryfieldround'] = this.salaryfieldround;
    data['salaryfieldroundno'] = this.salaryfieldroundno;
    data['salaryfieldid'] = this.salaryfieldid;
    data['formula'] = this.formula;
    data['gradeStructureID'] = this.gradeStructureID;
    data['stateid'] = this.stateid;
    data['AmountIn'] = this.amountIn;
    data['salaryFieldWhenMonth'] = this.salaryFieldWhenMonth;
    data['yearly_finalvalue'] = this.yearlyFinalvalue;
    data['finalvalue'] = this.finalvalue;
    return data;
  }
}
