class PreBoardingMasterFormModel {
  int? status;
  String? filename;

  String? message;

  PreBoardingMasterFormModel({this.status, this.filename, this.message});

  PreBoardingMasterFormModel.fromJson(Map<String, dynamic> json) {
    status = json['status'];
    filename = json['filename'];
    message = json['message'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['status'] = this.status;
    data['filename'] = this.filename;
    data['message'] = this.message;
    return data;
  }
}
