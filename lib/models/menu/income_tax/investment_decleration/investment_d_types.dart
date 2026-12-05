import 'package:hrms/models/menu/income_tax/investment_decleration/my_declaration_model.dart'
    as me;

class InvestmentDTypes {
  int? status;
  List<Data>? data;
  int? totalcount;

  InvestmentDTypes({this.status, this.data, this.totalcount});

  InvestmentDTypes.fromJson(Map<String, dynamic> json) {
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
  int? tdsSubSectionCategoryID;
  String? categoryName;
  String? description;
  int? status;
  me.Data? attachmentData;

  Data({
    this.tdsSubSectionCategoryID,
    this.categoryName,
    this.description,
    this.status,
  });

  Data.fromJson(Map<String, dynamic> json) {
    tdsSubSectionCategoryID = json['tdsSubSectionCategoryID'];
    categoryName = json['categoryName'];
    description = json['description'];
    status = json['status'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['tdsSubSectionCategoryID'] = this.tdsSubSectionCategoryID;
    data['categoryName'] = this.categoryName;
    data['description'] = this.description;
    data['status'] = this.status;
    return data;
  }
}
