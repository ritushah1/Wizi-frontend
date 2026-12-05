class SolutionGivenByModel {
  int? status;
  List<Data>? data;

  SolutionGivenByModel({this.status, this.data});

  SolutionGivenByModel.fromJson(Map<String, dynamic> json) {
    status = json['status'];
    if (json['data'] != null) {
      data = <Data>[];
      json['data'].forEach((v) {
        data!.add(new Data.fromJson(v));
      });
    }
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['status'] = this.status;
    if (this.data != null) {
      data['data'] = this.data!.map((v) => v.toJson()).toList();
    }
    return data;
  }
}

class Data {
  String? selectionValue;
  int? uDFOnTheFlyMasterId;

  Data({this.selectionValue, this.uDFOnTheFlyMasterId});

  Data.fromJson(Map<String, dynamic> json) {
    selectionValue = json['SelectionValue'];
    uDFOnTheFlyMasterId = json['UDFOnTheFlyMasterId'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['SelectionValue'] = this.selectionValue;
    data['UDFOnTheFlyMasterId'] = this.uDFOnTheFlyMasterId;
    return data;
  }
}
