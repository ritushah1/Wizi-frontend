class UserActiveBranchModel {
  int? status;
  UserActiveBranchData? data;

  UserActiveBranchModel({this.status, this.data});

  UserActiveBranchModel.fromJson(Map<String, dynamic> json) {
    status = json['status'];
    data = json['data'] != null ? UserActiveBranchData.fromJson(json['data']) : null;
  }
}

class UserActiveBranchData {
  int? branchMasterID;
  String? branchName;
  int? cityMasterID;
  String? cityName;
  bool? isMetro;
  int? stateMasterID;
  String? stateName;

  UserActiveBranchData(
      {this.branchMasterID,
      this.branchName,
      this.cityMasterID,
      this.cityName,
      this.isMetro,
      this.stateMasterID,
      this.stateName});

  UserActiveBranchData.fromJson(Map<String, dynamic> json) {
    branchMasterID = json['branchMasterID'];
    branchName = json['branchName'];
    cityMasterID = json['cityMasterID'];
    cityName = json['cityName'];
    isMetro = json['isMetro'];
    stateMasterID = json['stateMasterID'];
    stateName = json['stateName'];
  }
}
