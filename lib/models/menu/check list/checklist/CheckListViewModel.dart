class CheckListViewModel {
  int? status;
  List<Data>? data;
  int? totalcount;

  CheckListViewModel({this.status, this.data, this.totalcount});

  CheckListViewModel.fromJson(Map<String, dynamic> json) {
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
  int? checkListID;
  String? checkListName;
  int? pastdays;
  int? designationId;
  int? status;
  String? designationDesignationName;
  int? designationCompanyMasterCompanyMasterID;
  String? designationCompanyMasterCompanyName;
  bool? isSelected;

  Data(
      {this.checkListID,
      this.checkListName,
      this.pastdays,
      this.designationId,
      this.status,
      this.designationDesignationName,
      this.designationCompanyMasterCompanyMasterID,
      this.designationCompanyMasterCompanyName,
      this.isSelected});

  Data.fromJson(Map<String, dynamic> json) {
    checkListID = json['checkListID'];
    checkListName = json['checkListName'];
    pastdays = json['pastdays'];
    designationId = json['designationId'];
    status = json['status'];
    designationDesignationName = json['designation.designationName'];
    designationCompanyMasterCompanyMasterID = json['designation.companyMaster.companyMasterID'];
    designationCompanyMasterCompanyName = json['designation.companyMaster.companyName'];
    isSelected = false;
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['checkListID'] = this.checkListID;
    data['checkListName'] = this.checkListName;
    data['pastdays'] = this.pastdays;
    data['designationId'] = this.designationId;
    data['status'] = this.status;
    data['designation.designationName'] = this.designationDesignationName;
    data['designation.companyMaster.companyMasterID'] =
        this.designationCompanyMasterCompanyMasterID;
    data['designation.companyMaster.companyName'] = this.designationCompanyMasterCompanyName;
    return data;
  }
}
