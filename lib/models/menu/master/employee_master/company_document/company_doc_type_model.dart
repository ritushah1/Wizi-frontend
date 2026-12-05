class CompanyDocumentTypeModel {
  int? status;
  List<Data>? data;
  int? totalcount;

  CompanyDocumentTypeModel({this.status, this.data, this.totalcount});

  CompanyDocumentTypeModel.fromJson(Map<String, dynamic> json) {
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
  int? companyDocumentTypeID;
  String? documentName;

  Data({
    this.companyDocumentTypeID,
    this.documentName,
  });

  Data.fromJson(Map<String, dynamic> json) {
    companyDocumentTypeID = json['companyDocumentTypeID'];
    documentName = json['documentName'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['companyDocumentTypeID'] = this.companyDocumentTypeID;
    data['documentName'] = this.documentName;

    return data;
  }
}
