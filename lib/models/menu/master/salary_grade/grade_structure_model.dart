import 'package:hrms/models/menu/master/salary_grade/salary_fields_model.dart' as sf;

class GradeStructureModel {
  int? sNo;
  String? payHeadName;
  int? payHeadId;
  String? group;
  String? defaultAmt;
  String? formula;
  String? calculation;
  String? payHeadMax;
  sf.Data? salaryFieldData;
  List<String>? calculationList;
  List<String>? tags;
  List<String>? numberTags;
  int? gradeSalaryStructureID;
  dynamic fieldDefaultPer;
  String? formulaID;
  dynamic toamount;
  int? salaryfieldindex;
  int? remainingAmtSalaryFieldID;
  String? remainingAmtPayheadName;
  String? fieldFixAmount1;
  String? formula1;
  String? formulaPreference;

  GradeStructureModel({
    this.sNo,
    this.payHeadName,
    this.payHeadId,
    this.group,
    this.defaultAmt,
    this.formula,
    this.calculation,
    this.payHeadMax,
    this.salaryFieldData,
    this.calculationList,
    this.tags,
    this.numberTags,
    this.gradeSalaryStructureID,
    this.fieldDefaultPer,
    this.formulaID,
    this.toamount,
    this.salaryfieldindex,
    this.remainingAmtSalaryFieldID,
    this.remainingAmtPayheadName,
    this.fieldFixAmount1,
    this.formula1,
    this.formulaPreference,
  });
}
