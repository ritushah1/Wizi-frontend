class DataBaseFieldLetterTempModel {
  int? status;
  List<LetterDatabaseFieldData>? data;
  int? totalcount;

  DataBaseFieldLetterTempModel({this.status, this.data, this.totalcount});

  DataBaseFieldLetterTempModel.fromJson(Map<String, dynamic> json) {
    status = json['status'];
    if (json['data'] != null) {
      data = <LetterDatabaseFieldData>[];
      json['data'].forEach((v) {
        data!.add(new LetterDatabaseFieldData.fromJson(v));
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

class LetterDatabaseFieldData {
  int? letterFieldsID;
  String? letterFieldsname;
  int? letterTypeID;
  LetterTemplateType? letterTemplateType;

  LetterDatabaseFieldData(
      {this.letterFieldsID, this.letterFieldsname, this.letterTypeID, this.letterTemplateType});

  LetterDatabaseFieldData.fromJson(Map<String, dynamic> json) {
    letterFieldsID = json['letterFieldsID'];
    letterFieldsname = json['letterFieldsname'];
    letterTypeID = json['letterTypeID'];
    letterTemplateType = json['letterTemplateType'] != null
        ? new LetterTemplateType.fromJson(json['letterTemplateType'])
        : null;
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['letterFieldsID'] = this.letterFieldsID;
    data['letterFieldsname'] = this.letterFieldsname;
    data['letterTypeID'] = this.letterTypeID;
    if (this.letterTemplateType != null) {
      data['letterTemplateType'] = this.letterTemplateType!.toJson();
    }
    return data;
  }
}

class LetterTemplateType {
  int? letterTypeID;
  String? letterTypename;

  LetterTemplateType({
    this.letterTypeID,
    this.letterTypename,
  });

  LetterTemplateType.fromJson(Map<String, dynamic> json) {
    letterTypeID = json['letterTypeID'];
    letterTypename = json['letterTypename'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['letterTypeID'] = this.letterTypeID;
    data['letterTypename'] = this.letterTypename;
    return data;
  }
}
