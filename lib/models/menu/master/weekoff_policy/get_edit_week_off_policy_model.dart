class GetEditWeekOffPolicyModel {
  int? status;
  Data? data;

  GetEditWeekOffPolicyModel({this.status, this.data});

  GetEditWeekOffPolicyModel.fromJson(Map<String, dynamic> json) {
    status = json['status'];
    data = json['data'] != null ? Data.fromJson(json['data']) : null;
  }
}

class Data {
  int? weekOffPolicyID;
  String? weekOffPolicyName;
  String? description;
  int? companyMasterID;
  String? status;
  String? weekoffType;
  int? monthlyFix;
  int? presentDays;
  bool? isNoWeekoffPolicy;
  int? physicalPresent;
  int? paidDays;
  String? branchScope;
  String? departmentScope;
  String? designationScope;
  bool? isDefault;
  String? pHweekOffType;
  bool? isMinDaysForFixWf;
  dynamic minPresentDaysForFixWF;
  List<ApBranch>? apBranch;
  List<ApDept>? apDept;
  List<ApDesign>? apDesign;
  List<WeekOffOptions>? weekOffOptions;
  List<PhWeekOffPolicySlabs>? phWeekOffPolicySlabs;

  Data(
      {this.weekOffPolicyID,
      this.weekOffPolicyName,
      this.description,
      this.companyMasterID,
      this.status,
      this.weekoffType,
      this.monthlyFix,
      this.presentDays,
      this.isNoWeekoffPolicy,
      this.physicalPresent,
      this.paidDays,
      this.branchScope,
      this.departmentScope,
      this.designationScope,
      this.isDefault,
      this.pHweekOffType,
      this.isMinDaysForFixWf,
      this.minPresentDaysForFixWF,
      this.apBranch,
      this.apDept,
      this.apDesign,
      this.weekOffOptions,
      this.phWeekOffPolicySlabs});

  Data.fromJson(Map<String, dynamic> json) {
    weekOffPolicyID = json['weekOffPolicyID'];
    weekOffPolicyName = json['weekOffPolicyName'];
    description = json['description'];
    companyMasterID = json['companyMasterID'];
    status = json['status'];
    weekoffType = json['weekoffType'];
    monthlyFix = json['monthlyFix'];
    presentDays = json['presentDays'];
    isNoWeekoffPolicy = json['isNoWeekoffPolicy'];
    physicalPresent = json['physicalPresent'];
    paidDays = json['paidDays'];
    branchScope = json['branch_scope'];
    departmentScope = json['department_scope'];
    designationScope = json['designation_scope'];
    isDefault = json['isDefault'];
    pHweekOffType = json['PHweekOffType'];
    isMinDaysForFixWf = json['isMinDaysForFixWf'];
    minPresentDaysForFixWF = json['minPresentDaysForFixWF'];
    if (json['ap_branch'] != null) {
      apBranch = <ApBranch>[];
      json['ap_branch'].forEach((v) {
        apBranch!.add(new ApBranch.fromJson(v));
      });
    }
    if (json['ap_dept'] != null) {
      apDept = <ApDept>[];
      json['ap_dept'].forEach((v) {
        apDept!.add(new ApDept.fromJson(v));
      });
    }
    if (json['ap_design'] != null) {
      apDesign = <ApDesign>[];
      json['ap_design'].forEach((v) {
        apDesign!.add(new ApDesign.fromJson(v));
      });
    }
    if (json['weekOffOptions'] != null) {
      weekOffOptions = <WeekOffOptions>[];
      json['weekOffOptions'].forEach((v) {
        weekOffOptions!.add(new WeekOffOptions.fromJson(v));
      });
    }
    if (json['phWeekOffPolicySlabs'] != null) {
      phWeekOffPolicySlabs = <PhWeekOffPolicySlabs>[];
      json['phWeekOffPolicySlabs'].forEach((v) {
        phWeekOffPolicySlabs!.add(PhWeekOffPolicySlabs.fromJson(v));
      });
    }
  }
}

class PhWeekOffPolicySlabs {
  dynamic weekOffCount;
  dynamic minPresentDays;

  PhWeekOffPolicySlabs({this.weekOffCount, this.minPresentDays});

  PhWeekOffPolicySlabs.fromJson(Map<String, dynamic> json) {
    weekOffCount = json['weekOffCount'];
    minPresentDays = json['minPresentDays'];
  }
}

class WeekOffOptions {
  int? weekOffOptionsID;
  int? weekOffPolicyID;
  String? day;
  List<Options>? options;

  WeekOffOptions({
    this.weekOffOptionsID,
    this.weekOffPolicyID,
    this.day,
    this.options,
  });

  WeekOffOptions.fromJson(Map<String, dynamic> json) {
    weekOffOptionsID = json['weekOffOptionsID'];
    weekOffPolicyID = json['weekOffPolicyID'];
    day = json['day'];
    if (json['options'] != null) {
      options = <Options>[];
      json['options'].forEach((v) {
        options!.add(new Options.fromJson(v));
      });
    }
  }
}

class Options {
  String? name;
  String? option;

  Options({this.name, this.option});

  Options.fromJson(Map<String, dynamic> json) {
    name = json['name'];
    option = json['option'];
  }
}

class ApBranch {
  String? id;
  String? branchMasterID;
  ApBranch({this.id, this.branchMasterID});

  ApBranch.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    branchMasterID = json['branchMasterID'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['id'] = this.id;
    data['branchMasterID'] = this.branchMasterID;
    return data;
  }
}

class ApDept {
  String? id;
  String? departmentId;
  ApDept({this.id, this.departmentId});

  ApDept.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    departmentId = json['departmentId'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['id'] = this.id;
    data['departmentId'] = this.departmentId;
    return data;
  }
}

class ApDesign {
  String? id;
  String? designationId;
  ApDesign({this.id, this.designationId});

  ApDesign.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    designationId = json['designationId'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['id'] = this.id;
    data['designationId'] = this.designationId;
    return data;
  }
}
