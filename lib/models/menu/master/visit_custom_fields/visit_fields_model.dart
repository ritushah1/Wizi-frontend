class VisitFieldsModel {
  int? status;
  List<Data>? data;
  int? totalcount;

  VisitFieldsModel({this.status, this.data, this.totalcount});

  VisitFieldsModel.fromJson(Map<String, dynamic> json) {
    status = json['status'];
    if (json['data'] != null) {
      data = <Data>[];
      json['data'].forEach((v) {
        data!.add(new Data.fromJson(v));
      });
    }
    totalcount = json['totalcount'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['status'] = this.status;
    if (this.data != null) {
      data['data'] = this.data!.map((v) => v.toJson()).toList();
    }
    data['totalcount'] = this.totalcount;
    return data;
  }
}

class Data {
  int? visitFormCustomizeID;
  String? fieldLabel;
  String? inputType;
  List<String>? value;
  bool? isRequired;
  int? status;

  Data({
    this.visitFormCustomizeID,
    this.fieldLabel,
    this.inputType,
    this.value,
    this.isRequired,
    this.status,
  });

  Data.fromJson(Map<String, dynamic> json) {
    visitFormCustomizeID = json['visitFormCustomizeID'];
    fieldLabel = json['fieldLabel'];
    inputType = json['inputType'];
    value = json['value']?.cast<String>();
    isRequired = json['isRequired'];
    status = json['status'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['visitFormCustomizeID'] = this.visitFormCustomizeID;
    data['fieldLabel'] = this.fieldLabel;
    data['inputType'] = this.inputType;
    data['value'] = this.value;
    data['isRequired'] = this.isRequired;
    data['status'] = this.status;

    return data;
  }
}
