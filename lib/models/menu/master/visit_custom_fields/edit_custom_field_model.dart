class EditCustomFieldModel {
  int? status;
  Data? data;

  EditCustomFieldModel({this.status, this.data});

  EditCustomFieldModel.fromJson(Map<String, dynamic> json) {
    status = json['status'];
    data = json['data'] != null ? new Data.fromJson(json['data']) : null;
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['status'] = this.status;
    if (this.data != null) {
      data['data'] = this.data!.toJson();
    }
    return data;
  }
}

class Data {
  int? visitFormCustomizeID;
  String? fieldLabel;
  String? index;
  String? inputType;
  List<String>? value;
  bool? isRequired;
  int? status;
  String? createBy;
  int? companyMasterID;

  Data({
    this.visitFormCustomizeID,
    this.fieldLabel,
    this.index,
    this.inputType,
    this.value,
    this.isRequired,
    this.status,
    this.createBy,
    this.companyMasterID,
  });

  Data.fromJson(Map<String, dynamic> json) {
    visitFormCustomizeID = json['visitFormCustomizeID'];
    fieldLabel = json['fieldLabel'];
    index = json['index']?.toString();
    inputType = json['inputType'];
    value = json['value']?.cast<String>();
    isRequired = json['isRequired'];
    status = json['status'];
    createBy = json['createBy'];
    companyMasterID = json['companyMasterID'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['visitFormCustomizeID'] = this.visitFormCustomizeID;
    data['fieldLabel'] = this.fieldLabel;
    data['index'] = this.index;
    data['inputType'] = this.inputType;
    data['value'] = this.value;
    data['isRequired'] = this.isRequired;
    data['status'] = this.status;
    data['createBy'] = this.createBy;
    data['companyMasterID'] = this.companyMasterID;

    return data;
  }
}
