class MyInsentiveModel {
  int? status;
  List<Data>? data;
  int? totalcount;

  MyInsentiveModel({this.status, this.data, this.totalcount});

  MyInsentiveModel.fromJson(Map<String, dynamic> json) {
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
  String? yearmonth;
  dynamic amount;
  String? incentivetypename;
  String? incTypeDisplayName;
  String? incentiveDate;
  String? description;


  Data({this.yearmonth,  this.incTypeDisplayName, this.amount, this.incentivetypename, this.incentiveDate,  this.description,});

  Data.fromJson(Map<String, dynamic> json) {
    yearmonth = json['yearmonth'];
    amount = json['amount'];
    incentivetypename = json['incentivetypename'];
    incTypeDisplayName = json['inc_type_displayName'];
    incentiveDate = json['incentiveDate'];
        description = json['description'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['yearmonth'] = this.yearmonth;
    data['amount'] = this.amount;
    data['incentivetypename'] = this.incentivetypename;
    data['inc_type_displayName'] = this.incTypeDisplayName;
    data['incentiveDate'] = this.incentiveDate;

    data['description'] = this.description;
    return data;
  }
}
