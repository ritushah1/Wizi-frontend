class FaceVerificationModel {
  int? status;
  Data? data;

  FaceVerificationModel({this.status, this.data});

  FaceVerificationModel.fromJson(Map<String, dynamic> json) {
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
  int? userMasterID;
  String? displayName;
  String? photo;
  List? userFaces;

  Data({
    this.userMasterID,
    this.displayName,
    this.photo,
    this.userFaces,
  });

  Data.fromJson(Map<String, dynamic> json) {
    userMasterID = json['userMasterID'];
    displayName = json['displayName'];
    photo = json['photo'];
    userFaces = json['userFaces'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['userMasterID'] = this.userMasterID;
    data['displayName'] = this.displayName;
    data['photo'] = this.photo;
    return data;
  }
}
