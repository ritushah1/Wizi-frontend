class AddCustomFieldModel {
  int? status;
  String? message;
  Data? data;

  AddCustomFieldModel({this.status, this.message, this.data});

  AddCustomFieldModel.fromJson(Map<String, dynamic> json) {
    status = json['status'];
    message = json['message'];
    data = json['data'] != null ? new Data.fromJson(json['data']) : null;
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['status'] = this.status;
    data['message'] = this.message;
    if (this.data != null) {
      data['data'] = this.data!.toJson();
    }
    return data;
  }
}

class Data {
  int? status;
  int? visitFormCustomizeID;
  String? fieldLabel;
  String? inputType;
  List<String>? value;
  bool? isRequired;
  int? companyMasterID;
  String? createBy;
  String? createByIp;
  String? updatedAt;
  String? createdAt;

  Data({
    this.status,
    this.visitFormCustomizeID,
    this.fieldLabel,
    this.inputType,
    this.value,
    this.isRequired,
    this.companyMasterID,
    this.createBy,
    this.createByIp,
    this.updatedAt,
    this.createdAt,
  });

  Data.fromJson(Map<String, dynamic> json) {
    status = json['status'];
    visitFormCustomizeID = json['visitFormCustomizeID'];
    fieldLabel = json['fieldLabel'];
    inputType = json['inputType'];
    value = json['value']?.cast<String>();
    isRequired = json['isRequired'];
    companyMasterID = json['companyMasterID'];
    createBy = json['createBy'];
    createByIp = json['createByIp'];
    updatedAt = json['updatedAt'];
    createdAt = json['createdAt'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['status'] = this.status;
    data['visitFormCustomizeID'] = this.visitFormCustomizeID;
    data['fieldLabel'] = this.fieldLabel;
    data['inputType'] = this.inputType;
    data['value'] = this.value;
    data['isRequired'] = this.isRequired;
    data['companyMasterID'] = this.companyMasterID;
    data['createBy'] = this.createBy;
    data['createByIp'] = this.createByIp;
    data['updatedAt'] = this.updatedAt;
    data['createdAt'] = this.createdAt;
    return data;
  }
}
