class UserWorkAgreementModel {
  int? status;
  List<Data>? data;
  int? totalcount;

  UserWorkAgreementModel({this.status, this.data, this.totalcount});

  UserWorkAgreementModel.fromJson(Map<String, dynamic> json) {
    status = json['status'];
    if (json['data'] != null) {
      data = <Data>[];
      json['data'].forEach((v) {
        data!.add(Data.fromJson(v));
      });
    }
    totalcount = json['totalcount'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['status'] = this.status;
    if (this.data != null) {
      data['data'] = this.data!.map((v) => v.toJson()).toList();
    }
    data['totalcount'] = this.totalcount;
    return data;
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
  dynamic agreementID;
  dynamic agreementHTML;
  dynamic agreementPath;
  dynamic acceptedAt;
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
    acceptedAt = json['acceptedAt'];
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

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['id'] = this.id;
    data['userMasterID'] = this.userMasterID;
    data['designationId'] = this.designationId;
    data['agreementName'] = this.agreementName;
    data['salary'] = this.salary;
    data['startDate'] = this.startDate;
    data['endDate'] = this.endDate;
    data['authStatus'] = this.authStatus;
    data['agreementID'] = this.agreementID;
    data['agreementHTML'] = this.agreementHTML;
    data['agreementPath'] = this.agreementPath;
    data['acceptedAt'] = this.acceptedAt;
    if (this.designation != null) {
      data['designation'] = this.designation!.toJson();
    }
    if (this.eR != null) {
      data['ER'] = this.eR!.map((v) => v.toJson()).toList();
    }
    return data;
  }
}

class Designation {
  int? designationId;
  String? designationName;
  int? companyMasterID;
  dynamic parentDesignation;
  String? jobdescription;
  String? status;
  String? createBy;
  String? updateBy;
  dynamic deleteBy;
  String? createByIp;
  String? updateByIp;
  dynamic localDesignName;
  dynamic skillCategory;
  String? createdAt;
  String? updatedAt;
  dynamic deletedAt;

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
    deleteBy = json['deleteBy'];
    createByIp = json['createByIp'];
    updateByIp = json['updateByIp'];
    localDesignName = json['localDesignName'];
    skillCategory = json['skillCategory'];
    createdAt = json['createdAt'];
    updatedAt = json['updatedAt'];
    deletedAt = json['deletedAt'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['designationId'] = this.designationId;
    data['designationName'] = this.designationName;
    data['companyMasterID'] = this.companyMasterID;
    data['parentDesignation'] = this.parentDesignation;
    data['jobdescription'] = this.jobdescription;
    data['status'] = this.status;
    data['createBy'] = this.createBy;
    data['updateBy'] = this.updateBy;
    data['deleteBy'] = this.deleteBy;
    data['createByIp'] = this.createByIp;
    data['updateByIp'] = this.updateByIp;
    data['localDesignName'] = this.localDesignName;
    data['skillCategory'] = this.skillCategory;
    data['createdAt'] = this.createdAt;
    data['updatedAt'] = this.updatedAt;
    data['deletedAt'] = this.deletedAt;
    return data;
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

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['empResID'] = this.empResID;
    data['responsibilityName'] = this.responsibilityName;
    if (this.eRD != null) {
      data['ERD'] = this.eRD!.map((v) => v.toJson()).toList();
    }
    return data;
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

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['empResDetailID'] = this.empResDetailID;
    data['responsibilityDescription'] = this.responsibilityDescription;
    return data;
  }
}
