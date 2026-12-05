// JWT inner payload model (decoded from the temp token on multi-company login)
class MultiCompanyTokenData {
  bool? multiCompanyUser;
  List<int>? companyIDs;
  String? phone;
  String? password;
  List<MultiCompanyItem>? companies;

  MultiCompanyTokenData({
    this.multiCompanyUser,
    this.companyIDs,
    this.phone,
    this.password,
    this.companies,
  });

  MultiCompanyTokenData.fromJson(Map<String, dynamic> json) {
    multiCompanyUser = json['multiCompanyUser'];
    companyIDs = json['companyIDs'] != null ? List<int>.from(json['companyIDs']) : null;
    phone = json['phone'];
    password = json['password'];
    if (json['companies'] != null) {
      companies = <MultiCompanyItem>[];
      json['companies'].forEach((v) {
        companies!.add(MultiCompanyItem.fromJson(v));
      });
    }
  }
}

class MultiCompanyItem {
  int? companyMasterID;
  String? companyName;
  String? uniqueCompanyCode;
  String? companyLogo;

  MultiCompanyItem({
    this.companyMasterID,
    this.companyName,
    this.uniqueCompanyCode,
    this.companyLogo,
  });

  MultiCompanyItem.fromJson(Map<String, dynamic> json) {
    companyMasterID = json['companyMasterID'];
    companyName = json['companyName'];
    uniqueCompanyCode = json['uniqueCompanyCode'];
    companyLogo = json['companyLogo'];
  }
}

