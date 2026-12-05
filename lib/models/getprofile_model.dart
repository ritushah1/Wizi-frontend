class GetProfileModel {
  int? status;
  String? message;
  Data? data;

  GetProfileModel({this.status, this.message, this.data});

  GetProfileModel.fromJson(Map<String, dynamic> json) {
    status = json['status'];
    message = json['message'];
    data = json['data'] != null ? Data.fromJson(json['data']) : null;
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = Map<String, dynamic>();
    data['status'] = this.status;
    data['message'] = this.message;
    if (this.data != null) {
      data['data'] = this.data!.toJson();
    }
    return data;
  }
}

class Data {
  String? name;
  String? userNumber;
  String? email;
  String? dob;
  String? profile;
  String? companyName;
  String? designation;
  String? department;
  String? branch;
  int? isPhotoLock;
  String? employeeCode;
  Address? address;
  bool? isPIP;

  Data(
      {this.name,
      this.userNumber,
      this.email,
      this.dob,
      this.profile,
      this.companyName,
      this.designation,
      this.department,
      this.branch,
      this.isPhotoLock,
      this.address,
      this.employeeCode,
      this.isPIP});

  Data.fromJson(Map<String, dynamic> json) {
    name = json['name'];
    userNumber = json['userNumber'];
    email = json['email'];
    dob = json['dob'];
    profile = json['profile'];
    companyName = json['companyName'];
    designation = json['designation'];
    department = json['department'];
    branch = json['branch'];
    isPhotoLock = json['isPhotoLock'];
    address = json['address'] != null
        ? json['address'] == "-"
            ? null
            : Address.fromJson(json['address'])
        : null;
    employeeCode = json['employeeCode'];
    isPIP = json['isPIP'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = Map<String, dynamic>();
    data['name'] = this.name;
    data['userNumber'] = this.userNumber;
    data['email'] = this.email;
    data['dob'] = this.dob;
    data['profile'] = this.profile;
    data['companyName'] = this.companyName;
    data['designation'] = this.designation;
    data['department'] = this.department;
    data['isPhotoLock'] = this.isPhotoLock;
    data['branch'] = this.branch;
    data['employeeCode'] = this.employeeCode;

    if (this.address != null) {
      data['address'] = this.address!.toJson();
    }
    data['isPIP'] = isPIP;
    return data;
  }
}

class Address {
  String? houseNumber;
  String? houseName;
  String? landmark;
  String? area;
  int? zipcode;
  String? city;

  Address({this.houseNumber, this.houseName, this.landmark, this.area, this.zipcode, this.city});

  Address.fromJson(Map<String, dynamic> json) {
    houseNumber = json['houseNumber'];
    houseName = json['houseName'];
    landmark = json['landmark'];
    area = json['area'];
    zipcode = json['zipcode'];
    city = json['city'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['houseNumber'] = this.houseNumber;
    data['houseName'] = this.houseName;
    data['landmark'] = this.landmark;
    data['area'] = this.area;
    data['zipcode'] = this.zipcode;
    data['city'] = this.city;
    return data;
  }
}
