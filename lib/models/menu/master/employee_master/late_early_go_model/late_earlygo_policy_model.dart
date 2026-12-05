class LateEarlyGoPolicyListModel {
  String? message;
  int? status;
  List<Data>? data;
  int? totalcount;

  LateEarlyGoPolicyListModel({this.message, this.status, this.data, this.totalcount});

  LateEarlyGoPolicyListModel.fromJson(Map<String, dynamic> json) {
    message = json['message'];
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
    data['message'] = this.message;
    data['status'] = this.status;
    if (this.data != null) {
      data['data'] = this.data!.map((v) => v.toJson()).toList();
    }
    data['totalcount'] = this.totalcount;
    return data;
  }
}

class Data {
  int? lateEarlyPolicyMasterID;
  String? lateEarlyPolicyName;
  String? lateEarlyPolicyType;
  String? latedeductionfrom;
  String? latedeductioncycle;
  String? latedeductioncategory;
  String? latenoof;
  String? latemaxminute;
  String? latedeductiontype;
  String? latevalue;
  int? graceInTime;
  String? earlydeductionfrom;
  String? earlydeductioncycle;
  String? earlydeductioncategory;
  String? earlynoof;
  String? earlymaxminute;
  String? earlydeductiontype;
  String? earlyvalue;

  Data({
    this.lateEarlyPolicyMasterID,
    this.lateEarlyPolicyName,
    this.lateEarlyPolicyType,
    this.latedeductionfrom,
    this.latedeductioncycle,
    this.latedeductioncategory,
    this.latenoof,
    this.latemaxminute,
    this.latedeductiontype,
    this.latevalue,
    this.graceInTime,
    this.earlydeductionfrom,
    this.earlydeductioncycle,
    this.earlydeductioncategory,
    this.earlynoof,
    this.earlymaxminute,
    this.earlydeductiontype,
    this.earlyvalue,
  });

  Data.fromJson(Map<String, dynamic> json) {
    lateEarlyPolicyMasterID = json['lateEarlyPolicyMasterID'];
    lateEarlyPolicyName = json['lateEarlyPolicyName'];
    lateEarlyPolicyType = json['lateEarlyPolicyType'];
    latedeductionfrom = json['latedeductionfrom'];
    latedeductioncycle = json['latedeductioncycle'];
    latedeductioncategory = json['latedeductioncategory'];
    latenoof = json['latenoof'];
    latemaxminute = json['latemaxminute'];
    latedeductiontype = json['latedeductiontype'];
    latevalue = json['latevalue'];
    graceInTime = json['graceInTime'];
    earlydeductionfrom = json['earlydeductionfrom'];
    earlydeductioncycle = json['earlydeductioncycle'];
    earlydeductioncategory = json['earlydeductioncategory'];
    earlynoof = json['earlynoof'];
    earlymaxminute = json['earlymaxminute'];
    earlydeductiontype = json['earlydeductiontype'];
    earlyvalue = json['earlyvalue'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['lateEarlyPolicyMasterID'] = this.lateEarlyPolicyMasterID;
    data['lateEarlyPolicyName'] = this.lateEarlyPolicyName;
    data['lateEarlyPolicyType'] = this.lateEarlyPolicyType;
    data['latedeductionfrom'] = this.latedeductionfrom;
    data['latedeductioncycle'] = this.latedeductioncycle;
    data['latedeductioncategory'] = this.latedeductioncategory;
    data['latenoof'] = this.latenoof;
    data['latemaxminute'] = this.latemaxminute;
    data['latedeductiontype'] = this.latedeductiontype;
    data['latevalue'] = this.latevalue;
    data['graceInTime'] = this.graceInTime;
    data['earlydeductionfrom'] = this.earlydeductionfrom;
    data['earlydeductioncycle'] = this.earlydeductioncycle;
    data['earlydeductioncategory'] = this.earlydeductioncategory;
    data['earlynoof'] = this.earlynoof;
    data['earlymaxminute'] = this.earlymaxminute;
    data['earlydeductiontype'] = this.earlydeductiontype;
    data['earlyvalue'] = this.earlyvalue;
    return data;
  }
}
