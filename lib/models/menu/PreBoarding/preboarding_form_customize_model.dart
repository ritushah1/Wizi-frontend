class PreBoardingFormCustomizeModel {
  int? status;
  List<Data>? data;
  int? totalcount;
  List<Designation>? designation;
  CompanyData? companyData;
  List<Branch>? branch;

  PreBoardingFormCustomizeModel(
      {this.status, this.data, this.totalcount, this.designation, this.companyData, this.branch});

  PreBoardingFormCustomizeModel.fromJson(Map<String, dynamic> json) {
    status = json['status'];
    if (json['data'] != null) {
      data = <Data>[];
      json['data'].forEach((v) {
        data!.add(new Data.fromJson(v));
      });
    }
    totalcount = json['totalcount'];
    if (json['designation'] != null) {
      designation = <Designation>[];
      json['designation'].forEach((v) {
        designation!.add(new Designation.fromJson(v));
      });
    }
    companyData =
        json['companyData'] != null ? new CompanyData.fromJson(json['companyData']) : null;
    if (json['branch'] != null) {
      branch = <Branch>[];
      json['branch'].forEach((v) {
        branch!.add(new Branch.fromJson(v));
      });
    }
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['status'] = this.status;
    if (this.data != null) {
      data['data'] = this.data!.map((v) => v.toJson()).toList();
    }
    data['totalcount'] = this.totalcount;
    if (this.designation != null) {
      data['designation'] = this.designation!.map((v) => v.toJson()).toList();
    }
    if (this.companyData != null) {
      data['companyData'] = this.companyData!.toJson();
    }
    if (this.branch != null) {
      data['branch'] = this.branch!.map((v) => v.toJson()).toList();
    }
    return data;
  }
}

class Data {
  int? preboardingFormCustomizeID;
  String? fieldLabel;
  String? inputType;
  List<String>? value;
  String? mousehovermessage;
  bool? isRequired;
  int? status;
  int? sortingindex;
  int? companyMasterID;
  int? preboardingMasterID;

  Data(
      {this.preboardingFormCustomizeID,
      this.fieldLabel,
      this.inputType,
      this.value,
      this.mousehovermessage,
      this.isRequired,
      this.status,
      this.sortingindex,
      this.companyMasterID,
      this.preboardingMasterID});

  Data.fromJson(Map<String, dynamic> json) {
    preboardingFormCustomizeID = json['preboardingFormCustomizeID'];
    fieldLabel = json['fieldLabel'];
    inputType = json['inputType'];
    value = json['value']?.cast<String>();
    mousehovermessage = json['mousehovermessage'];
    isRequired = json['isRequired'];
    status = json['status'];
    sortingindex = json['sortingindex'];
    companyMasterID = json['companyMasterID'];
    preboardingMasterID = json['preboardingMasterID'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['preboardingFormCustomizeID'] = this.preboardingFormCustomizeID;
    data['fieldLabel'] = this.fieldLabel;
    data['inputType'] = this.inputType;
    data['value'] = this.value;
    data['mousehovermessage'] = this.mousehovermessage;
    data['isRequired'] = this.isRequired;
    data['status'] = this.status;
    data['sortingindex'] = this.sortingindex;
    data['companyMasterID'] = this.companyMasterID;
    data['preboardingMasterID'] = this.preboardingMasterID;
    return data;
  }
}

class Designation {
  int? designationId;
  String? designationName;
  int? companyMasterID;
  String? jobdescription;

  Designation({
    this.designationId,
    this.designationName,
    this.companyMasterID,
    this.jobdescription,
  });

  Designation.fromJson(Map<String, dynamic> json) {
    designationId = json['designationId'];
    designationName = json['designationName'];
    companyMasterID = json['companyMasterID'];
    jobdescription = json['jobdescription'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['designationId'] = this.designationId;
    data['designationName'] = this.designationName;
    data['companyMasterID'] = this.companyMasterID;
    data['jobdescription'] = this.jobdescription;
    return data;
  }
}

class CompanyData {
  String? companyLogo;
  String? companyName;
  int? companyMasterID;

  CompanyData({this.companyLogo, this.companyName, this.companyMasterID});

  CompanyData.fromJson(Map<String, dynamic> json) {
    companyLogo = json['companyLogo'];
    companyName = json['companyName'];
    companyMasterID = json['companyMasterID'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['companyLogo'] = this.companyLogo;
    data['companyName'] = this.companyName;
    data['companyMasterID'] = this.companyMasterID;
    return data;
  }
}

class Branch {
  int? branchMasterID;
  String? branchName;

  Branch({this.branchMasterID, this.branchName});

  Branch.fromJson(Map<String, dynamic> json) {
    branchMasterID = json['branchMasterID'];
    branchName = json['branchName'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['branchMasterID'] = this.branchMasterID;
    data['branchName'] = this.branchName;
    return data;
  }
}
