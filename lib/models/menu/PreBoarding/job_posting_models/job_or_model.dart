class JobQrDataModel {
  int? status;
  Data? data;

  JobQrDataModel({this.status, this.data});

  JobQrDataModel.fromJson(Map<String, dynamic> json) {
    status = json['status'];
    data = json['data'] != null ? new Data.fromJson(json['data']) : null;
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['status'] = this.status;
    if (this.data != null) {
      data['data'] = this.data!.toJson();
    }
    return data;
  }
}

class Data {
  String? jobPostingID;
  String? jobTitle;
  String? jobType;
  String? jobDescription;
  String? jobLocation;
  String? requirements;
  String? lastApplicableDate;
  String? minSalary;
  String? maxSalary;
  String? noOfPosition;
  String? secretKey;


  Data(
      {this.jobPostingID,
        this.jobTitle,
        this.jobType,
        this.jobDescription,
        this.jobLocation,
        this.requirements,
        this.lastApplicableDate,
        this.minSalary,
        this.maxSalary,
        this.noOfPosition,
        this.secretKey,
});

  Data.fromJson(Map<String, dynamic> json) {
    jobPostingID = json['jobPostingID'];
    jobTitle = json['jobTitle'];
    jobType = json['jobType'];
    jobDescription = json['jobDescription'];
    jobLocation = json['jobLocation'];
    requirements = json['requirements'];
    lastApplicableDate = json['lastApplicableDate'];
    minSalary = json['minSalary'];
    maxSalary = json['maxSalary'];
    noOfPosition = json['noOfPosition'];
    secretKey = json['secretKey'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['jobPostingID'] = this.jobPostingID;
    data['jobTitle'] = this.jobTitle;
    data['jobType'] = this.jobType;
    data['jobDescription'] = this.jobDescription;
    data['jobLocation'] = this.jobLocation;
    data['requirements'] = this.requirements;
    data['lastApplicableDate'] = this.lastApplicableDate;
    data['minSalary'] = this.minSalary;
    data['maxSalary'] = this.maxSalary;
    data['noOfPosition'] = this.noOfPosition;
    data['secretKey'] = this.secretKey;
    return data;
  }
}
