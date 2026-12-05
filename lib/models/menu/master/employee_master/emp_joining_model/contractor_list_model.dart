class ContractorListModel {
  int? status;
  List<Data>? data;
  int? totalcount;

  ContractorListModel({this.status, this.data, this.totalcount});

  ContractorListModel.fromJson(Map<String, dynamic> json) {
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
  int? contractorId;
  String? contractorName;
  String? shortName;
  String? contractorCode;
  String? website;
  String? contactPersonName;
  String? contactNo;
  String? dateofIncorporation;
  String? email;
  int? cityMasterID;

  Data({
    this.contractorId,
    this.contractorName,
    this.shortName,
    this.contractorCode,
    this.website,
    this.contactPersonName,
    this.contactNo,
    this.dateofIncorporation,
    this.email,
    this.cityMasterID,
  });

  Data.fromJson(Map<String, dynamic> json) {
    contractorId = json['contractorId'];
    contractorName = json['contractorName'];
    shortName = json['shortName'];
    contractorCode = json['contractorCode'];
    website = json['website'];
    contactPersonName = json['contactPersonName'];
    contactNo = json['contactNo'];
    dateofIncorporation = json['dateofIncorporation'];
    email = json['email'];
    cityMasterID = json['cityMasterID'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['contractorId'] = this.contractorId;
    data['contractorName'] = this.contractorName;
    data['shortName'] = this.shortName;
    data['contractorCode'] = this.contractorCode;
    data['website'] = this.website;
    data['contactPersonName'] = this.contactPersonName;
    data['contactNo'] = this.contactNo;
    data['dateofIncorporation'] = this.dateofIncorporation;
    data['email'] = this.email;
    data['cityMasterID'] = this.cityMasterID;

    return data;
  }
}
