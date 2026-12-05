class ViewCheckListQuestionModel {
  int? status;
  List<Data>? data;
  int? totalcount;

  ViewCheckListQuestionModel({this.status, this.data, this.totalcount});

  ViewCheckListQuestionModel.fromJson(Map<String, dynamic> json) {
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
  int? checkListQuestionID;
  String? checkListQuestion;
  int? checkListID;
  String? checklistCheckListName;
  int? checklistDesignationId;
  int? checklistDesignationDesignationId;
  String? checklistDesignationDesignationName;
  int? checklistDesignationCompanyMasterCompanyMasterID;
  String? checklistDesignationCompanyMasterCompanyName;

  Data(
      {this.checkListQuestionID,
      this.checkListQuestion,
      this.checkListID,
      this.checklistCheckListName,
      this.checklistDesignationId,
      this.checklistDesignationDesignationId,
      this.checklistDesignationDesignationName,
      this.checklistDesignationCompanyMasterCompanyMasterID,
      this.checklistDesignationCompanyMasterCompanyName});

  Data.fromJson(Map<String, dynamic> json) {
    checkListQuestionID = json['checkListQuestionID'];
    checkListQuestion = json['checkListQuestion'];
    checkListID = json['checkListID'];

    checklistCheckListName = json['checklist.checkListName'];
    checklistDesignationId = json['checklist.designationId'];
    checklistDesignationDesignationId = json['checklist.designation.designationId'];
    checklistDesignationDesignationName = json['checklist.designation.designationName'];
    checklistDesignationCompanyMasterCompanyMasterID =
        json['checklist.designation.companyMaster.companyMasterID'];
    checklistDesignationCompanyMasterCompanyName =
        json['checklist.designation.companyMaster.companyName'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['checkListQuestionID'] = this.checkListQuestionID;
    data['checkListQuestion'] = this.checkListQuestion;
    data['checkListID'] = this.checkListID;

    data['checklist.checkListName'] = this.checklistCheckListName;
    data['checklist.designationId'] = this.checklistDesignationId;
    data['checklist.designation.designationId'] = this.checklistDesignationDesignationId;
    data['checklist.designation.designationName'] = this.checklistDesignationDesignationName;
    data['checklist.designation.companyMaster.companyMasterID'] =
        this.checklistDesignationCompanyMasterCompanyMasterID;
    data['checklist.designation.companyMaster.companyName'] =
        this.checklistDesignationCompanyMasterCompanyName;
    return data;
  }
}
