import 'dart:convert';

ExpenseCustomiseFieldModel expenseCustomiseFieldModelFromJson(String str) =>
    ExpenseCustomiseFieldModel.fromJson(json.decode(str));

String expenseCustomiseFieldModelToJson(ExpenseCustomiseFieldModel data) =>
    json.encode(data.toJson());

class ExpenseCustomiseFieldModel {
  ExpenseCustomiseFieldModel({
    this.status,
    this.data,
  });

  int? status;
  List<Datum>? data;

  factory ExpenseCustomiseFieldModel.fromJson(Map<String, dynamic> json) =>
      ExpenseCustomiseFieldModel(
        status: json["status"],
        data: List<Datum>.from(json["data"].map((x) => Datum.fromJson(x))),
      );

  Map<String, dynamic> toJson() => {
        "status": status,
        "data": List<dynamic>.from(data!.map((x) => x.toJson())),
      };
}

class Datum {
  Datum({
    this.visitReportCustomizeValueId,
    this.visitReportCustomizeId,
    this.visitId,
    this.value,
    this.createBy,
    this.updateBy,
    this.visitReportCustomize,
  });

  int? visitReportCustomizeValueId;
  int? visitReportCustomizeId;
  int? visitId;
  String? value;
  String? createBy;
  dynamic updateBy;

  VisitReportCustomize? visitReportCustomize;

  factory Datum.fromJson(Map<String, dynamic> json) => Datum(
        visitReportCustomizeValueId: json["visitReportCustomizeValueID"],
        visitReportCustomizeId: json["visitReportCustomizeID"],
        visitId: json["visitID"],
        value: json["value"],
        createBy: json["createBy"],
        updateBy: json["updateBy"],
        visitReportCustomize: VisitReportCustomize.fromJson(json["visitReportCustomize"]),
      );

  Map<String, dynamic> toJson() => {
        "visitReportCustomizeValueID": visitReportCustomizeValueId,
        "visitReportCustomizeID": visitReportCustomizeId,
        "visitID": visitId,
        "value": value,
        "createBy": createBy,
        "updateBy": updateBy,
        "visitReportCustomize": visitReportCustomize!.toJson(),
      };
}

class VisitReportCustomize {
  VisitReportCustomize({
    this.visitReportCustomizeId,
    this.fieldLabel,
    this.inputType,
    this.value,
    this.isRequired,
    this.status,
    this.createBy,
    this.updateBy,
    this.companyMasterId,
    this.visitReportMasterId,
  });

  int? visitReportCustomizeId;
  String? fieldLabel;
  String? inputType;
  List<String>? value;
  bool? isRequired;
  int? status;
  String? createBy;
  dynamic updateBy;
  int? companyMasterId;
  int? visitReportMasterId;

  factory VisitReportCustomize.fromJson(Map<String, dynamic> json) => VisitReportCustomize(
        visitReportCustomizeId: json["visitReportCustomizeID"],
        fieldLabel: json["fieldLabel"],
        inputType: json["inputType"],
        value: List<String>.from(json["value"].map((x) => x)),
        isRequired: json["isRequired"],
        status: json["status"],
        createBy: json["createBy"],
        updateBy: json["updateBy"],
        companyMasterId: json["companyMasterID"],
        visitReportMasterId: json["visitReportMasterID"],
      );

  Map<String, dynamic> toJson() => {
        "visitReportCustomizeID": visitReportCustomizeId,
        "fieldLabel": fieldLabel,
        "inputType": inputType,
        "value": List<dynamic>.from(value!.map((x) => x)),
        "isRequired": isRequired,
        "status": status,
        "createBy": createBy,
        "updateBy": updateBy,
        "companyMasterID": companyMasterId,
        "visitReportMasterID": visitReportMasterId,
      };
}
