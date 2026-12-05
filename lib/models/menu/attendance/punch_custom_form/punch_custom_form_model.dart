class PunchCustomFormModel {
  int? status;
  PunchCustomFormData? data;
  String? message;

  PunchCustomFormModel({this.status, this.data, this.message});

  PunchCustomFormModel.fromJson(Map<String, dynamic> json) {
    status = json['status'];
    data = json['data'] != null ? PunchCustomFormData.fromJson(json['data']) : null;
    message = json['message'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> result = <String, dynamic>{};
    result['status'] = status;
    if (data != null) {
      result['data'] = data!.toJson();
    }
    result['message'] = message;
    return result;
  }
}

class PunchCustomFormData {
  String? punchInOutCustomizeFormID;
  String? name;
  String? type;
  String? companyMasterID;
  String? createBy;
  String? updateBy;
  String? createdAt;
  String? updatedAt;
  CompanyMaster? companyMaster;
  CreatedByUserDetails? createdByUserDetails;
  CreatedByUserDetails? updatedByUserDetails;
  List<PunchCustomFormField>? fields;

  PunchCustomFormData({
    this.punchInOutCustomizeFormID,
    this.name,
    this.type,
    this.companyMasterID,
    this.createBy,
    this.updateBy,
    this.createdAt,
    this.updatedAt,
    this.companyMaster,
    this.createdByUserDetails,
    this.updatedByUserDetails,
    this.fields,
  });

  PunchCustomFormData.fromJson(Map<String, dynamic> json) {
    punchInOutCustomizeFormID = json['punchInOutCustomizeFormID']?.toString();
    name = json['name'];
    type = json['type'];
    companyMasterID = json['companyMasterID']?.toString();
    createBy = json['createBy']?.toString();
    updateBy = json['updateBy']?.toString();
    createdAt = json['createdAt'];
    updatedAt = json['updatedAt'];
    companyMaster = json['companyMaster'] != null
        ? CompanyMaster.fromJson(json['companyMaster'])
        : null;
    createdByUserDetails = json['createdByUserDetails'] != null
        ? CreatedByUserDetails.fromJson(json['createdByUserDetails'])
        : null;
    updatedByUserDetails = json['updatedByUserDetails'] != null
        ? CreatedByUserDetails.fromJson(json['updatedByUserDetails'])
        : null;
    if (json['fields'] != null) {
      fields = <PunchCustomFormField>[];
      json['fields'].forEach((v) {
        fields!.add(PunchCustomFormField.fromJson(v));
      });
    }
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> result = <String, dynamic>{};
    result['punchInOutCustomizeFormID'] = punchInOutCustomizeFormID;
    result['name'] = name;
    result['type'] = type;
    result['companyMasterID'] = companyMasterID;
    result['createBy'] = createBy;
    result['updateBy'] = updateBy;
    result['createdAt'] = createdAt;
    result['updatedAt'] = updatedAt;
    if (companyMaster != null) {
      result['companyMaster'] = companyMaster!.toJson();
    }
    if (createdByUserDetails != null) {
      result['createdByUserDetails'] = createdByUserDetails!.toJson();
    }
    if (updatedByUserDetails != null) {
      result['updatedByUserDetails'] = updatedByUserDetails!.toJson();
    }
    if (fields != null) {
      result['fields'] = fields!.map((v) => v.toJson()).toList();
    }
    return result;
  }
}

class CompanyMaster {
  int? companyMasterID;
  String? companyName;

  CompanyMaster({this.companyMasterID, this.companyName});

  CompanyMaster.fromJson(Map<String, dynamic> json) {
    companyMasterID = json['companyMasterID'] != null ? int.tryParse(json['companyMasterID'].toString()) : null;
    companyName = json['companyName'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> result = <String, dynamic>{};
    result['companyMasterID'] = companyMasterID;
    result['companyName'] = companyName;
    return result;
  }
}

class CreatedByUserDetails {
  String? displayName;

  CreatedByUserDetails({this.displayName});

  CreatedByUserDetails.fromJson(Map<String, dynamic> json) {
    displayName = json['displayName'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> result = <String, dynamic>{};
    result['displayName'] = displayName;
    return result;
  }
}

class PunchCustomFormField {
  String? punchInOutCustomizeFieldsID;
  String? index;
  String? inputType;
  String? fieldLabel;
  bool? isRequired;
  List<String>? values;

  PunchCustomFormField({
    this.punchInOutCustomizeFieldsID,
    this.index,
    this.inputType,
    this.fieldLabel,
    this.isRequired,
    this.values,
  });

  PunchCustomFormField.fromJson(Map<String, dynamic> json) {
    punchInOutCustomizeFieldsID = json['punchInOutCustomizeFieldsID']?.toString();
    index = json['index']?.toString();
    inputType = json['inputType'];
    fieldLabel = json['fieldLabel'];
    isRequired = json['isRequired'] == true;
    if (json['values'] != null) {
      values = List<String>.from(json['values'].map((x) => x.toString()));
    }
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> result = <String, dynamic>{};
    result['punchInOutCustomizeFieldsID'] = punchInOutCustomizeFieldsID;
    result['index'] = index;
    result['inputType'] = inputType;
    result['fieldLabel'] = fieldLabel;
    result['isRequired'] = isRequired;
    result['values'] = values;
    return result;
  }
}
