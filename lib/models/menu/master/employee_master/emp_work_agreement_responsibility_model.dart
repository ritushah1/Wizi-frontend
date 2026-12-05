class EmpWorkAgreementResponsibilityModel {
  int? status;
  List<ResponsibilityData>? data;

  EmpWorkAgreementResponsibilityModel({this.status, this.data});

  EmpWorkAgreementResponsibilityModel.fromJson(Map<String, dynamic> json) {
    status = json['status'];
    if (json['data'] != null) {
      if (json['data'] is List) {
        data = <ResponsibilityData>[];
        json['data'].forEach((v) {
          data!.add(ResponsibilityData.fromJson(v));
        });
      } else if (json['data'] is Map && json['data']['ER'] != null) {
        data = <ResponsibilityData>[];
        json['data']['ER'].forEach((v) {
          data!.add(ResponsibilityData.fromJson(v));
        });
      }
    }
  }
}

class ResponsibilityData {
  int? empResID;
  String? responsibilityName;
  List<ResponsibilityDetailData>? eRD;

  ResponsibilityData({this.empResID, this.responsibilityName, this.eRD});

  ResponsibilityData.fromJson(Map<String, dynamic> json) {
    empResID = json['empResID'] ?? json['id'];
    responsibilityName = json['responsibilityName'] ?? json['name'];
    if (json['ERD'] != null) {
      eRD = <ResponsibilityDetailData>[];
      json['ERD'].forEach((v) {
        eRD!.add(ResponsibilityDetailData.fromJson(v));
      });
    } else if (json['drd'] != null) {
      eRD = <ResponsibilityDetailData>[];
      json['drd'].forEach((v) {
        eRD!.add(ResponsibilityDetailData.fromJson(v));
      });
    } else if (json['descriptions'] != null && json['descriptions'] is List) {
      eRD = <ResponsibilityDetailData>[];
      json['descriptions'].forEach((v) {
        if (v is String) {
          eRD!.add(ResponsibilityDetailData(responsibilityDescription: v));
        } else if (v is Map<String, dynamic>) {
          eRD!.add(ResponsibilityDetailData.fromJson(v));
        }
      });
    }
  }
}

class ResponsibilityDetailData {
  int? empResDetailID;
  String? responsibilityDescription;

  ResponsibilityDetailData({this.empResDetailID, this.responsibilityDescription});

  ResponsibilityDetailData.fromJson(Map<String, dynamic> json) {
    empResDetailID = json['empResDetailID'] ?? json['id'];
    responsibilityDescription = json['responsibilityDescription'] ?? json['description'];
  }
}
