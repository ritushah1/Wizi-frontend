class MyWorkAgreementModel {
  int? status;
  List<Data>? data;
  int? totalcount;

  MyWorkAgreementModel({this.status, this.data, this.totalcount});

  MyWorkAgreementModel.fromJson(Map<String, dynamic> json) {
    status = json['status'];
    if (json['data'] != null) {
      data = <Data>[];
      json['data'].forEach((v) {
        data!.add(Data.fromJson(v));
      });
    }
    totalcount = json['totalcount'];
  }
}

class Data {
  String? id;
  String? userMasterID;
  int? designationId;
  String? agreementName;
  String? salary;
  String? startDate;
  String? endDate;
  int? authStatus;
  int? agreementID;
  String? agreementHTML;
  String? agreementPath;
  String? acceptedAt;
  Designation? designation;
  List<ER>? eR;

  Data({
    this.id,
    this.userMasterID,
    this.designationId,
    this.agreementName,
    this.salary,
    this.startDate,
    this.endDate,
    this.authStatus,
    this.agreementID,
    this.agreementHTML,
    this.agreementPath,
    this.acceptedAt,
    this.designation,
    this.eR,
  });

  Data.fromJson(Map<String, dynamic> json) {
    id = json['id']?.toString();
    userMasterID = json['userMasterID']?.toString();
    designationId = json['designationId'];
    agreementName = json['agreementName'];
    salary = json['salary']?.toString();
    startDate = json['startDate'];
    endDate = json['endDate'];
    authStatus = json['authStatus'];
    agreementID = json['agreementID'];
    agreementHTML = json['agreementHTML'];
    agreementPath = json['agreementPath'];
    acceptedAt = json['acceptedAt']?.toString();
    designation = json['designation'] != null
        ? Designation.fromJson(json['designation'])
        : null;
    if (json['ER'] != null) {
      eR = <ER>[];
      json['ER'].forEach((v) {
        eR!.add(ER.fromJson(v));
      });
    }
  }
}

class Designation {
  int? designationId;
  String? designationName;
  int? companyMasterID;
  int? parentDesignation;
  String? jobdescription;
  String? status;
  String? createBy;
  String? updateBy;
  String? deleteBy;
  String? createByIp;
  String? updateByIp;
  String? localDesignName;
  List<String>? skillCategory;
  String? createdAt;
  String? updatedAt;
  String? deletedAt;

  Designation({
    this.designationId,
    this.designationName,
    this.companyMasterID,
    this.parentDesignation,
    this.jobdescription,
    this.status,
    this.createBy,
    this.updateBy,
    this.deleteBy,
    this.createByIp,
    this.updateByIp,
    this.localDesignName,
    this.skillCategory,
    this.createdAt,
    this.updatedAt,
    this.deletedAt,
  });

  Designation.fromJson(Map<String, dynamic> json) {
    designationId = json['designationId'];
    designationName = json['designationName'];
    companyMasterID = json['companyMasterID'];
    parentDesignation = json['parentDesignation'];
    jobdescription = json['jobdescription'];
    status = json['status']?.toString();
    createBy = json['createBy']?.toString();
    updateBy = json['updateBy']?.toString();
    deleteBy = json['deleteBy']?.toString();
    createByIp = json['createByIp']?.toString();
    updateByIp = json['updateByIp']?.toString();
    localDesignName = json['localDesignName'];
    if (json['skillCategory'] != null) {
      skillCategory = List<String>.from(json['skillCategory']);
    }
    createdAt = json['createdAt'];
    updatedAt = json['updatedAt'];
    deletedAt = json['deletedAt'];
  }
}

class ER {
  int? empResID;
  String? responsibilityName;
  List<ERD>? eRD;

  ER({this.empResID, this.responsibilityName, this.eRD});

  ER.fromJson(Map<String, dynamic> json) {
    empResID = json['empResID'];
    responsibilityName = json['responsibilityName'];
    if (json['ERD'] != null) {
      eRD = <ERD>[];
      json['ERD'].forEach((v) {
        eRD!.add(ERD.fromJson(v));
      });
    }
  }
}

class ERD {
  int? empResDetailID;
  String? responsibilityDescription;

  ERD({this.empResDetailID, this.responsibilityDescription});

  ERD.fromJson(Map<String, dynamic> json) {
    empResDetailID = json['empResDetailID'];
    responsibilityDescription = json['responsibilityDescription'];
  }
}
