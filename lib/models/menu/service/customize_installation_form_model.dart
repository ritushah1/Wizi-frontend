class CustomizeInstallationForm {
  int? status;
  List<Data>? data;
  int? totalcount;

  CustomizeInstallationForm({this.status, this.data, this.totalcount});

  CustomizeInstallationForm.fromJson(Map<String, dynamic> json) {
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
  int? customizeInstallationId;
  String? categoryId;
  String? fieldLabel;
  String? inputType;
  List<String>? value;
  bool? isRequired;
  int? status;
  String? createBy;
  String? createByIp;
  String? createdAt;
  String? updatedAt;
  Category? category;

  Data(
      {this.customizeInstallationId,
        this.categoryId,
        this.fieldLabel,
        this.inputType,
        this.value,
        this.isRequired,
        this.status,
        this.createBy,
        this.createByIp,
        this.createdAt,
        this.updatedAt,
        this.category});

  Data.fromJson(Map<String, dynamic> json) {
    customizeInstallationId = json['customizeInstallationId'];
    categoryId = json['categoryId'];
    fieldLabel = json['fieldLabel'];
    inputType = json['inputType'];
    value = json['value']?.cast<String>();
    isRequired = json['isRequired'];
    status = json['status'];
    createBy = json['createBy'];
    createByIp = json['createByIp'];
    createdAt = json['createdAt'];
    updatedAt = json['updatedAt'];
    category = json['category'] != null
        ? new Category.fromJson(json['category'])
        : null;
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['customizeInstallationId'] = this.customizeInstallationId;
    data['categoryId'] = this.categoryId;
    data['fieldLabel'] = this.fieldLabel;
    data['inputType'] = this.inputType;
    data['value'] = this.value;
    data['isRequired'] = this.isRequired;
    data['status'] = this.status;
    data['createBy'] = this.createBy;
    data['createByIp'] = this.createByIp;
    data['createdAt'] = this.createdAt;
    data['updatedAt'] = this.updatedAt;
    if (this.category != null) {
      data['category'] = this.category!.toJson();
    }
    return data;
  }
}

class Category {
  String? categoryId;
  String? name;
  int? companyMasterId;
  int? status;
  int? createdBy;
  int? updatedBy;
  String? createdAt;
  String? updatedAt;

  Category(
      {this.categoryId,
        this.name,
        this.companyMasterId,
        this.status,
        this.createdBy,
        this.updatedBy,
        this.createdAt,
        this.updatedAt,
 });

  Category.fromJson(Map<String, dynamic> json) {
    categoryId = json['categoryId'];
    name = json['name'];
    companyMasterId = json['companyMasterId'];
    status = json['status'];
    createdBy = json['createdBy'];
    updatedBy = json['updatedBy'];
    createdAt = json['createdAt'];
    updatedAt = json['updatedAt'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['categoryId'] = this.categoryId;
    data['name'] = this.name;
    data['companyMasterId'] = this.companyMasterId;
    data['status'] = this.status;
    data['createdBy'] = this.createdBy;
    data['updatedBy'] = this.updatedBy;
    data['createdAt'] = this.createdAt;
    data['updatedAt'] = this.updatedAt;
    return data;
  }
}
