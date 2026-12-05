class JobPostingModel {
  int? status;
  List<Data>? data;
  int? totalcount;

  JobPostingModel({this.status, this.data, this.totalcount});

  JobPostingModel.fromJson(Map<String, dynamic> json) {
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
  bool isSelected = false;
  String? jobPostingID;
  String? company;
  String? branch;
  String? department;
  String? designation;
  String? jobTitle;
  String? employmentType;
  String? jobRoleClassificationName;
  String? jobLocation;
  String? requirements;
  String? lastApplicableDate;
  String? minSalary;
  String? maxSalary;
  String? noOfPosition;
  String? postingDate;

  Data(
      {this.jobPostingID,
        this.company,
        this.branch,
        this.department,
        this.designation,
        this.jobTitle,
      this.employmentType,
      this.jobRoleClassificationName,
        this.jobLocation,
        this.requirements,
        this.lastApplicableDate,
        this.minSalary,
        this.maxSalary,
        this.noOfPosition,
        this.postingDate});

  Data.fromJson(Map<String, dynamic> json) {
    jobPostingID = json['jobPostingID'];
    company = json['Company'];
    branch = json['Branch'];
    department = json['Department'];
    designation = json['Designation'];
    jobTitle = json['jobTitle'];
    employmentType = json['employmentType'];
    jobRoleClassificationName = json['jobRoleClassificationName'];
    jobLocation = json['jobLocation'];
    requirements = json['requirements'];
    lastApplicableDate = json['lastApplicableDate'];
    minSalary = json['minSalary'];
    maxSalary = json['maxSalary'];
    noOfPosition = json['noOfPosition'];
    postingDate = json['postingDate'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['jobPostingID'] = this.jobPostingID;
    data['Company'] = this.company;
    data['Branch'] = this.branch;
    data['Department'] = this.department;
    data['Designation'] = this.designation;
    data['jobTitle'] = this.jobTitle;
    data['employmentType'] = this.employmentType;
    data['jobRoleClassificationName'] = this.jobRoleClassificationName;
    data['jobLocation'] = this.jobLocation;
    data['requirements'] = this.requirements;
    data['lastApplicableDate'] = this.lastApplicableDate;
    data['minSalary'] = this.minSalary;
    data['maxSalary'] = this.maxSalary;
    data['noOfPosition'] = this.noOfPosition;
    data['postingDate'] = this.postingDate;
    return data;
  }
}
