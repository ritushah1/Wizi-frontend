class CompanyTypeModel {
  int? status;
  String? message;
  List<Data>? data;
  int? totalcount;

  CompanyTypeModel({this.status, this.message, this.data, this.totalcount});

  CompanyTypeModel.fromJson(Map<String, dynamic> json) {
    status = json['status'];
    message = json['message'];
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
    data['message'] = this.message;
    if (this.data != null) {
      data['data'] = this.data!.map((v) => v.toJson()).toList();
    }
    data['totalcount'] = this.totalcount;
    return data;
  }
}

class Data {
  int? companyTypeID;
  String? companyTypename;
  String? status;

  Data({
    this.companyTypeID,
    this.companyTypename,
    this.status,
  });

  Data.fromJson(Map<String, dynamic> json) {
    companyTypeID = json['companyTypeID'];
    companyTypename = json['companyTypename'];
    status = json['status'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['companyTypeID'] = this.companyTypeID;
    data['companyTypename'] = this.companyTypename;
    data['status'] = this.status;
    return data;
  }
}
