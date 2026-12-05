class OverTImeEmp_Model {
  int? status;
  String? message;
  List<OverTimeEmpName>? data;

  OverTImeEmp_Model({this.status, this.message, this.data});

  OverTImeEmp_Model.fromJson(Map<String, dynamic> json) {
    status = json['status'];
    message = json['message'];
    if (json['data'] != null) {
      data = <OverTimeEmpName>[];
      json['data'].forEach((v) {
        data!.add(new OverTimeEmpName.fromJson(v));
      });
    }
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['status'] = this.status;
    data['message'] = this.message;
    if (this.data != null) {
      data['data'] = this.data!.map((v) => v.toJson()).toList();
    }
    return data;
  }
}

class OverTimeEmpName {
  bool? isSelected;
  int? userMasterID;
  String? userName;
  String? number;

  OverTimeEmpName({
    this.userMasterID,
    this.userName,
    this.number,
    this.isSelected,
  });

  OverTimeEmpName.fromJson(Map<String, dynamic> json) {
    userMasterID = json['userMasterID'];
    userName = json['userName'];
    number = json['Number'];
    isSelected = false;
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['userMasterID'] = this.userMasterID;
    data['userName'] = this.userName;
    data['Number'] = this.number;
    return data;
  }
}
