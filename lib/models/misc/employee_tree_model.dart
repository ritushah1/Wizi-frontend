class EmployeeTreeModel {
  int? status;
  List<Data>? data;
  int? totalcount;

  EmployeeTreeModel({this.status, this.data, this.totalcount});

  EmployeeTreeModel.fromJson(Map<String, dynamic> json) {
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
    data['status'] = status;
    if (this.data != null) {
      data['data'] = this.data!.map((v) => v.toJson()).toList();
    }
    data['totalcount'] = totalcount;
    return data;
  }
}

class Data {
  bool isSelected = false;
  int? userMasterID;
  String? displayName;
  String? userNumber;
  String? photo;
  List<EmployeeJoiningDetails>? employeeJoiningDetails;
  List<EmployeeDesignations>? employeeDesignations;

  Data(
      {this.userMasterID,
      this.displayName,
      this.userNumber,
      this.photo,
      this.employeeJoiningDetails,
      this.employeeDesignations});

  Data.fromJson(Map<String, dynamic> json) {
    userMasterID = json['userMasterID'];
    displayName = json['displayName'];
    userNumber = json['userNumber'];
    photo = json['photo'];
    if (json['employeeJoiningDetails'] != null) {
      employeeJoiningDetails = <EmployeeJoiningDetails>[];
      json['employeeJoiningDetails'].forEach((v) {
        employeeJoiningDetails!.add(EmployeeJoiningDetails.fromJson(v));
      });
    }
    if (json['employeeDesignations'] != null) {
      employeeDesignations = <EmployeeDesignations>[];
      json['employeeDesignations'].forEach((v) {
        employeeDesignations!.add(EmployeeDesignations.fromJson(v));
      });
    }
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['userMasterID'] = userMasterID;
    data['displayName'] = displayName;
    data['userNumber'] = userNumber;
    data['photo'] = photo;
    if (employeeJoiningDetails != null) {
      data['employeeJoiningDetails'] = employeeJoiningDetails!.map((v) => v.toJson()).toList();
    }
    if (employeeDesignations != null) {
      data['employeeDesignations'] = employeeDesignations!.map((v) => v.toJson()).toList();
    }
    return data;
  }
}

class EmployeeJoiningDetails {
  String? employeeCode;

  EmployeeJoiningDetails({this.employeeCode});

  EmployeeJoiningDetails.fromJson(Map<String, dynamic> json) {
    employeeCode = json['employeeCode'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['employeeCode'] = employeeCode;
    return data;
  }
}

class EmployeeDesignations {
  int? designationID;
  Designation? designation;

  EmployeeDesignations({this.designationID, this.designation});

  EmployeeDesignations.fromJson(Map<String, dynamic> json) {
    designationID = json['designationID'];
    designation = json['designation'] != null ? Designation.fromJson(json['designation']) : null;
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['designationID'] = designationID;
    if (designation != null) {
      data['designation'] = designation!.toJson();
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
    final Map<String, dynamic> data = <String, dynamic>{};
    data['designationName'] = designationName;
    return data;
  }
}
