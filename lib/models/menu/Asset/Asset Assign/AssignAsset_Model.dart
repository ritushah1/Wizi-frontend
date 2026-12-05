class AssignAssetModel {
  int? status;
  List<Data>? data;
  int? totalcount;

  AssignAssetModel({this.status, this.data, this.totalcount});

  AssignAssetModel.fromJson(Map<String, dynamic> json) {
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
  int? assignAssetToEmployeeID;
  int? assetCategoryID;
  int? assetMasterID;
  String? description;
  List<String>? assetImages;
  String? assignDate;
  String? returnDate;
  dynamic quantity;
  Employee? employee;
  AssetCategory? assetCategory;
  AssetMaster? assetMaster;

  Data(
      {this.assignAssetToEmployeeID,
      this.assetCategoryID,
      this.assetMasterID,
      this.description,
      this.assetImages,
      this.assignDate,
      this.returnDate,
      this.quantity,
      this.employee,
      this.assetCategory,
      this.assetMaster});

  Data.fromJson(Map<String, dynamic> json) {
    assignAssetToEmployeeID = json['assignAssetToEmployeeID'];
    assetCategoryID = json['assetCategoryID'];
    assetMasterID = json['assetMasterID'];
    description = json['description'];
    assetImages = json['assetImages'] == null ? [] : json['assetImages']?.cast<String>();
    assignDate = json['assignDate'];
    returnDate = json['returnDate'];
    quantity = json['quantity'];
    employee = json['employee'] != null ? new Employee.fromJson(json['employee']) : null;
    assetCategory = json['assetCategory'] != null ? new AssetCategory.fromJson(json['assetCategory']) : null;
    assetMaster = json['assetMaster'] != null ? new AssetMaster.fromJson(json['assetMaster']) : null;
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['assignAssetToEmployeeID'] = this.assignAssetToEmployeeID;
    data['assetCategoryID'] = this.assetCategoryID;
    data['assetMasterID'] = this.assetMasterID;
    data['description'] = this.description;
    data['assetImages'] = this.assetImages;
    data['assignDate'] = this.assignDate;
    data['returnDate'] = this.returnDate;
    data['quantity'] = this.quantity;
    if (this.employee != null) {
      data['employee'] = this.employee!.toJson();
    }
    if (this.assetCategory != null) {
      data['assetCategory'] = this.assetCategory!.toJson();
    }
    if (this.assetMaster != null) {
      data['assetMaster'] = this.assetMaster!.toJson();
    }
    return data;
  }
}

class Employee {
  int? userMasterID;
  String? displayName;
  String? userNumber;
  String? companyMasterId;
  CompanyMaster? companyMaster;
  List<EmployeeBranches>? employeeBranches;
  List<EmployeeDesignations>? employeeDesignations;
  List<EmployeeDepartments>? employeeDepartments;

  Employee(
      {this.userMasterID,
      this.displayName,
      this.userNumber,
      this.companyMasterId,
      this.companyMaster,
      this.employeeBranches,
      this.employeeDesignations,
      this.employeeDepartments});

  Employee.fromJson(Map<String, dynamic> json) {
    userMasterID = json['userMasterID'];
    displayName = json['displayName'];
    userNumber = json['userNumber'];
    companyMasterId = json['companyMasterId'];
    companyMaster = json['companyMaster'] != null ? new CompanyMaster.fromJson(json['companyMaster']) : null;
    if (json['employeeBranches'] != null) {
      employeeBranches = <EmployeeBranches>[];
      json['employeeBranches'].forEach((v) {
        employeeBranches!.add(new EmployeeBranches.fromJson(v));
      });
    }
    if (json['employeeDesignations'] != null) {
      employeeDesignations = <EmployeeDesignations>[];
      json['employeeDesignations'].forEach((v) {
        employeeDesignations!.add(new EmployeeDesignations.fromJson(v));
      });
    }
    if (json['employeeDepartments'] != null) {
      employeeDepartments = <EmployeeDepartments>[];
      json['employeeDepartments'].forEach((v) {
        employeeDepartments!.add(new EmployeeDepartments.fromJson(v));
      });
    }
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['userMasterID'] = this.userMasterID;
    data['displayName'] = this.displayName;
    data['userNumber'] = this.userNumber;
    data['companyMasterId'] = this.companyMasterId;
    if (this.companyMaster != null) {
      data['companyMaster'] = this.companyMaster!.toJson();
    }
    if (this.employeeBranches != null) {
      data['employeeBranches'] = this.employeeBranches!.map((v) => v.toJson()).toList();
    }
    if (this.employeeDesignations != null) {
      data['employeeDesignations'] = this.employeeDesignations!.map((v) => v.toJson()).toList();
    }
    if (this.employeeDepartments != null) {
      data['employeeDepartments'] = this.employeeDepartments!.map((v) => v.toJson()).toList();
    }
    return data;
  }
}

class CompanyMaster {
  int? companyMasterID;
  String? companyName;

  CompanyMaster({this.companyMasterID, this.companyName});

  CompanyMaster.fromJson(Map<String, dynamic> json) {
    companyMasterID = json['companyMasterID'];
    companyName = json['companyName'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['companyMasterID'] = this.companyMasterID;
    data['companyName'] = this.companyName;
    return data;
  }
}

class EmployeeBranches {
  int? branchID;
  BranchMaster? branchMaster;

  EmployeeBranches({this.branchID, this.branchMaster});

  EmployeeBranches.fromJson(Map<String, dynamic> json) {
    branchID = json['branchID'];
    branchMaster = json['branchMaster'] != null ? new BranchMaster.fromJson(json['branchMaster']) : null;
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['branchID'] = this.branchID;
    if (this.branchMaster != null) {
      data['branchMaster'] = this.branchMaster!.toJson();
    }
    return data;
  }
}

class BranchMaster {
  String? branchName;

  BranchMaster({this.branchName});

  BranchMaster.fromJson(Map<String, dynamic> json) {
    branchName = json['branchName'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['branchName'] = this.branchName;
    return data;
  }
}

class EmployeeDesignations {
  int? designationID;
  Designation? designation;

  EmployeeDesignations({this.designationID, this.designation});

  EmployeeDesignations.fromJson(Map<String, dynamic> json) {
    designationID = json['designationID'];
    designation = json['designation'] != null ? new Designation.fromJson(json['designation']) : null;
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['designationID'] = this.designationID;
    if (this.designation != null) {
      data['designation'] = this.designation!.toJson();
    }
    return data;
  }
}

class Designation {
  String? designationName;

  Designation({this.designationName});

  Designation.fromJson(Map<String, dynamic> json) {
    designationName = json['designationName'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['designationName'] = this.designationName;
    return data;
  }
}

class EmployeeDepartments {
  int? departmentID;
  Department? department;

  EmployeeDepartments({this.departmentID, this.department});

  EmployeeDepartments.fromJson(Map<String, dynamic> json) {
    departmentID = json['departmentID'];
    department = json['department'] != null ? new Department.fromJson(json['department']) : null;
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['departmentID'] = this.departmentID;
    if (this.department != null) {
      data['department'] = this.department!.toJson();
    }
    return data;
  }
}

class Department {
  String? departmentName;

  Department({this.departmentName});

  Department.fromJson(Map<String, dynamic> json) {
    departmentName = json['departmentName'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['departmentName'] = this.departmentName;
    return data;
  }
}

class AssetCategory {
  int? assetCategoryID;
  String? assetCategory;
  int? status;
  String? createBy;
  int? companyMasterID;

  AssetCategory(
      {this.assetCategoryID,
      this.assetCategory,
      this.status,
      this.createBy,
      this.companyMasterID});

  AssetCategory.fromJson(Map<String, dynamic> json) {
    assetCategoryID = json['assetCategoryID'];
    assetCategory = json['assetCategory'];
    status = json['status'];
    createBy = json['createBy'];
    companyMasterID = json['companyMasterID'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['assetCategoryID'] = this.assetCategoryID;
    data['assetCategory'] = this.assetCategory;
    data['status'] = this.status;
    data['createBy'] = this.createBy;
    data['companyMasterID'] = this.companyMasterID;
    return data;
  }
}

class AssetMaster {
  int? assetMasterID;
  String? assetSerialNo;
  String? assetName;
  int? assetCategoryID;
  String? purchaseDate;
  int? quantity;
  String? description;
  String? assetDocument;
  int? companyMasterID;
  int? status;
  String? createBy;
  String? updateBy;
  String? createByIp;
  String? updateByIp;
  String? createdAt;
  String? updatedAt;

  AssetMaster(
      {this.assetMasterID,
      this.assetSerialNo,
      this.assetName,
      this.assetCategoryID,
      this.purchaseDate,
      this.quantity,
      this.description,
      this.assetDocument,
      this.companyMasterID,
      this.status,
      this.createBy,
      this.updateBy,
      this.createByIp,
      this.updateByIp,
      this.createdAt,
      this.updatedAt});

  AssetMaster.fromJson(Map<String, dynamic> json) {
    assetMasterID = json['assetMasterID'];
    assetSerialNo = json['assetSerialNo'];
    assetName = json['assetName'];
    assetCategoryID = json['assetCategoryID'];
    purchaseDate = json['purchaseDate'];
    quantity = json['quantity'];
    description = json['description'];
    assetDocument = json['assetDocument'];
    companyMasterID = json['companyMasterID'];
    status = json['status'];
    createBy = json['createBy'];
    updateBy = json['updateBy'];
    createByIp = json['createByIp'];
    updateByIp = json['updateByIp'];
    createdAt = json['createdAt'];
    updatedAt = json['updatedAt'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['assetMasterID'] = this.assetMasterID;
    data['assetSerialNo'] = this.assetSerialNo;
    data['assetName'] = this.assetName;
    data['assetCategoryID'] = this.assetCategoryID;
    data['purchaseDate'] = this.purchaseDate;
    data['quantity'] = this.quantity;
    data['description'] = this.description;
    data['assetDocument'] = this.assetDocument;
    data['companyMasterID'] = this.companyMasterID;
    data['status'] = this.status;
    data['createBy'] = this.createBy;
    data['updateBy'] = this.updateBy;
    data['createByIp'] = this.createByIp;
    data['updateByIp'] = this.updateByIp;
    data['createdAt'] = this.createdAt;
    data['updatedAt'] = this.updatedAt;
    return data;
  }
}
