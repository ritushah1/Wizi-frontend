class MyDeclarationModel {
  int? status;
  List<Data>? data;

  MyDeclarationModel({this.status, this.data});

  MyDeclarationModel.fromJson(Map<String, dynamic> json) {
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
  String? categoryName;
  dynamic noOfDeclaration;
  dynamic amountDeclared;
  int? proof;
  dynamic amountRejected;
  dynamic amountAccepted;

  Data(
      {this.categoryName,
      this.noOfDeclaration,
      this.amountDeclared,
      this.proof,
      this.amountRejected,
      this.amountAccepted});

  Data.fromJson(Map<String, dynamic> json) {
    categoryName = json['categoryName'];
    noOfDeclaration = json['noOfDeclaration'];
    amountDeclared = json['amountDeclared'];
    proof = json['proof'];
    amountRejected = json['amountRejected'];
    amountAccepted = json['amountAccepted'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['categoryName'] = this.categoryName;
    data['noOfDeclaration'] = this.noOfDeclaration;
    data['amountDeclared'] = this.amountDeclared;
    data['proof'] = this.proof;
    data['amountRejected'] = this.amountRejected;
    data['amountAccepted'] = this.amountAccepted;
    return data;
  }
}
