import 'package:hrms/models/menu/income_tax/investment_decleration/investment_d_type_data.dart'
    as ad;

class InvestmentData {
  int? status;
  List<Data>? data;
  int? totalcount;

  InvestmentData({this.status, this.data, this.totalcount});

  InvestmentData.fromJson(Map<String, dynamic> json) {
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
  String? tdsSubSectionID;
  String? tdsSubSectionName;
  String? tdsSubSectionDescription;
  String? tdsSectionID;
  int? status;
  String? tdsSubSectionCategoryID;
  String? tdsSectionTdsSectionName;
  String? tdsSectionTdsSectionDescription;
  String? tdsSubSectionCategoryCategoryName;
  ad.Data? attachmentDecData;

  Data(
      {this.tdsSubSectionID,
      this.tdsSubSectionName,
      this.tdsSubSectionDescription,
      this.tdsSectionID,
      this.status,
      this.tdsSubSectionCategoryID,
      this.tdsSectionTdsSectionName,
      this.tdsSectionTdsSectionDescription,
      this.tdsSubSectionCategoryCategoryName});

  Data.fromJson(Map<String, dynamic> json) {
    tdsSubSectionID = json['tdsSubSectionID'];
    tdsSubSectionName = json['tdsSubSectionName'];
    tdsSubSectionDescription = json['tdsSubSectionDescription'];
    tdsSectionID = json['tdsSectionID'];
    status = json['status'];
    tdsSubSectionCategoryID = json['tdsSubSectionCategoryID'];
    tdsSectionTdsSectionName = json['tdsSection.tdsSectionName'];
    tdsSectionTdsSectionDescription = json['tdsSection.tdsSectionDescription'];
    tdsSubSectionCategoryCategoryName = json['tdsSubSectionCategory.categoryName'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['tdsSubSectionID'] = this.tdsSubSectionID;
    data['tdsSubSectionName'] = this.tdsSubSectionName;
    data['tdsSubSectionDescription'] = this.tdsSubSectionDescription;
    data['tdsSectionID'] = this.tdsSectionID;
    data['status'] = this.status;

    data['tdsSubSectionCategoryID'] = this.tdsSubSectionCategoryID;
    data['tdsSection.tdsSectionName'] = this.tdsSectionTdsSectionName;
    data['tdsSection.tdsSectionDescription'] = this.tdsSectionTdsSectionDescription;
    data['tdsSubSectionCategory.categoryName'] = this.tdsSubSectionCategoryCategoryName;
    return data;
  }
}
