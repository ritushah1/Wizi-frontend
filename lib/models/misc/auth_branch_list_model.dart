class AuthBranchListModel {
  int? status;
  List<Data>? data;

  AuthBranchListModel({this.status, this.data});

  AuthBranchListModel.fromJson(Map<String, dynamic> json) {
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
  bool isSelected = false;
  int? branchMasterID;
  String? branchName;
  String? branchCode;
  String? branchAddress;

  Data({this.branchMasterID, this.branchName, this.branchCode, this.branchAddress});

  Data.fromJson(Map<String, dynamic> json) {
    branchMasterID = json['branchMasterID'];
    branchName = json['branchName'];
    branchCode = json['branchCode'];
    branchAddress = json['branchAddress'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['branchMasterID'] = this.branchMasterID;
    data['branchName'] = this.branchName;
    data['branchCode'] = this.branchCode;
    data['branchAddress'] = this.branchAddress;
    return data;
  }
}
