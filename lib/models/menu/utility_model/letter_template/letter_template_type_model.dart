class LetterTemplateTypeModel {
  int? status;
  List<LetterTypeData>? data;
  int? totalcount;

  LetterTemplateTypeModel({this.status, this.data, this.totalcount});

  LetterTemplateTypeModel.fromJson(Map<String, dynamic> json) {
    status = json['status'];
    if (json['data'] != null) {
      data = <LetterTypeData>[];
      json['data'].forEach((v) {
        data!.add(new LetterTypeData.fromJson(v));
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

class LetterTypeData {
  int? letterTypeID;
  String? letterTypename;
  String? status;

  LetterTypeData({this.letterTypeID, this.letterTypename, this.status});

  LetterTypeData.fromJson(Map<String, dynamic> json) {
    letterTypeID = json['letterTypeID'];
    letterTypename = json['letterTypename'];
    status = json['status'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['letterTypeID'] = this.letterTypeID;
    data['letterTypename'] = this.letterTypename;
    data['status'] = this.status;
    return data;
  }
}
