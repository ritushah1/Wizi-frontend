class DesignationWiseDocListModel {
  int? status;
  List<Data>? data;
  int? totalcount;

  DesignationWiseDocListModel({this.status, this.data, this.totalcount});

  DesignationWiseDocListModel.fromJson(Map<String, dynamic> json) {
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
  int? designationId;
  String? designationName;
  String? jobdescription;
  String? documents;

  Data({this.designationId, this.designationName, this.jobdescription, this.documents});

  Data.fromJson(Map<String, dynamic> json) {
    designationId = json['designationId'];
    designationName = json['designationName'];
    jobdescription = json['jobdescription'];
    documents = json['documents'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['designationId'] = this.designationId;
    data['designationName'] = this.designationName;
    data['jobdescription'] = this.jobdescription;
    data['documents'] = this.documents;
    return data;
  }
}
