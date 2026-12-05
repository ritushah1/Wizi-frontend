class EmpWorkAgreementDetailModel {
  int? status;
  DetailData? data;

  EmpWorkAgreementDetailModel({this.status, this.data});

  EmpWorkAgreementDetailModel.fromJson(Map<String, dynamic> json) {
    status = json['status'];
    data = json['data'] != null ? DetailData.fromJson(json['data']) : null;
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> map = <String, dynamic>{};
    map['status'] = status;
    if (data != null) {
      map['data'] = data!.toJson();
    }
    return map;
  }
}

class DetailData {
  String? id;
  String? userMasterID;
  int? designationId;
  String? agreementName;
  String? salary;
  String? startDate;
  String? endDate;
  int? authStatus;
  List<DetailER>? eR;

  DetailData({
    this.id,
    this.userMasterID,
    this.designationId,
    this.agreementName,
    this.salary,
    this.startDate,
    this.endDate,
    this.authStatus,
    this.eR,
  });

  DetailData.fromJson(Map<String, dynamic> json) {
    id = json['id']?.toString();
    userMasterID = json['userMasterID']?.toString();
    designationId = json['designationId'];
    agreementName = json['agreementName'];
    salary = json['salary']?.toString();
    startDate = json['startDate'];
    endDate = json['endDate'];
    authStatus = json['authStatus'];
    if (json['ER'] != null) {
      eR = <DetailER>[];
      json['ER'].forEach((v) {
        eR!.add(DetailER.fromJson(v));
      });
    }
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> map = <String, dynamic>{};
    map['id'] = id;
    map['userMasterID'] = userMasterID;
    map['designationId'] = designationId;
    map['agreementName'] = agreementName;
    map['salary'] = salary;
    map['startDate'] = startDate;
    map['endDate'] = endDate;
    map['authStatus'] = authStatus;
    if (eR != null) {
      map['ER'] = eR!.map((v) => v.toJson()).toList();
    }
    return map;
  }
}

class DetailER {
  int? empResID;
  String? responsibilityName;
  List<DetailERD>? eRD;

  DetailER({this.empResID, this.responsibilityName, this.eRD});

  DetailER.fromJson(Map<String, dynamic> json) {
    empResID = json['empResID'];
    responsibilityName = json['responsibilityName'];
    if (json['ERD'] != null) {
      eRD = <DetailERD>[];
      json['ERD'].forEach((v) {
        eRD!.add(DetailERD.fromJson(v));
      });
    }
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> map = <String, dynamic>{};
    map['empResID'] = empResID;
    map['responsibilityName'] = responsibilityName;
    if (eRD != null) {
      map['ERD'] = eRD!.map((v) => v.toJson()).toList();
    }
    return map;
  }
}

class DetailERD {
  int? empResDetailID;
  String? responsibilityDescription;

  DetailERD({this.empResDetailID, this.responsibilityDescription});

  DetailERD.fromJson(Map<String, dynamic> json) {
    empResDetailID = json['empResDetailID'];
    responsibilityDescription = json['responsibilityDescription'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> map = <String, dynamic>{};
    map['empResDetailID'] = empResDetailID;
    map['responsibilityDescription'] = responsibilityDescription;
    return map;
  }
}
