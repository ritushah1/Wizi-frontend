import '../../company_master.dart';

class VisitCustomFieldModel {
  int? status;
  String? message;
  List<VisitCustomField>? data;
  int? totalcount;

  VisitCustomFieldModel({this.status, this.message, this.data, this.totalcount});

  VisitCustomFieldModel.fromJson(Map<String, dynamic> json) {
    status = json['status'];
    message = json['message'];
    if (json['data'] != null) {
      data = <VisitCustomField>[];
      json['data'].forEach((v) {
        data!.add(VisitCustomField.fromJson(v));
      });
    }
    totalcount = json['totalcount'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = Map<String, dynamic>();
    data['status'] = status;
    data['message'] = message;
    if (this.data != null) {
      data['data'] = this.data!.map((v) => v.toJson()).toList();
    }
    data['totalcount'] = totalcount;
    return data;
  }
}

class VisitCustomField {
  int? visitFormCustomizeID;
  String? fieldLabel;
  String? inputType;
  List<dynamic>? value;
  bool? isRequired;
  dynamic status;
  String? createBy;
  String? updateBy;
  String? createByIp;
  String? updateByIp;
  String? createdAt;
  String? updatedAt;
  int? companyMasterID;
  CompanyMaster? companyMaster;

  VisitCustomField(
      {this.visitFormCustomizeID,
      this.fieldLabel,
      this.inputType,
      this.value,
      this.isRequired,
      this.status,
      this.createBy,
      this.updateBy,
      this.createByIp,
      this.updateByIp,
      this.createdAt,
      this.updatedAt,
      this.companyMasterID,
      this.companyMaster});

  VisitCustomField.fromJson(Map<String, dynamic> json) {
    visitFormCustomizeID = json['visitFormCustomizeID'];
    fieldLabel = json['fieldLabel'];
    inputType = json['inputType'];
    value = json['value'];
    isRequired = json['isRequired'];
    status = json['status'];
    createBy = json['createBy'];
    updateBy = json['updateBy'];
    createByIp = json['createByIp'];
    updateByIp = json['updateByIp'];
    createdAt = json['createdAt'];
    updatedAt = json['updatedAt'];
    companyMasterID = json['companyMasterID'];
    companyMaster =
        json['companyMaster'] != null ? CompanyMaster.fromJson(json['companyMaster']) : null;
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = Map<String, dynamic>();
    data['visitFormCustomizeID'] = visitFormCustomizeID;
    data['fieldLabel'] = fieldLabel;
    data['inputType'] = inputType;
    data['value'] = value;
    data['isRequired'] = isRequired;
    data['status'] = status;
    data['createBy'] = createBy;
    data['updateBy'] = updateBy;
    data['createByIp'] = createByIp;
    data['updateByIp'] = updateByIp;
    data['createdAt'] = createdAt;
    data['updatedAt'] = updatedAt;
    data['companyMasterID'] = companyMasterID;
    if (companyMaster != null) {
      data['companyMaster'] = companyMaster!.toJson();
    }
    return data;
  }
}
