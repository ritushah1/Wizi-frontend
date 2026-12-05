class CountryMaster {
  int? countryMasterId;
  String? countryName;
  String? countryCode;
  int? status;

  CountryMaster({
    this.countryMasterId,
    this.countryName,
    this.countryCode,
    this.status,
  });

  CountryMaster.fromJson(Map<String, dynamic> json) {
    countryMasterId = json['countryMaste'] ?? json['countryMasterID'];
    countryName = json['countryName'];
    countryCode = json['countryCode'];
    status = json['status'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['countryMaste'] = countryMasterId;
    data['countryName'] = countryName;
    data['countryCode'] = countryCode;
    data['status'] = status;
    return data;
  }
}
