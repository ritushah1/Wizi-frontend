class HolidayCompensationRuleModel {
  int? status;
  List<HolidayCompensationRuleData>? data;

  HolidayCompensationRuleModel({this.status, this.data});

  HolidayCompensationRuleModel.fromJson(Map<String, dynamic> json) {
    status = json['status'];
    if (json['data'] != null) {
      data = <HolidayCompensationRuleData>[];
      for (var v in json['data']) {
        data!.add(HolidayCompensationRuleData.fromJson(v));
      }
    }
  }
}

class HolidayCompensationRuleData {
  int? holidayCompensationRuleID;
  int? holidayPolicyID;
  List<String>? holidayDate;
  String? compensationType;
  int? minutesForHalfDay;
  int? minutesForFullDay;
  int? minutesForOneAndHalfDay;
  int? minutesForTwoFullDay;
  String? status;
  String? createdAt;
  String? updatedAt;

  HolidayCompensationRuleData({
    this.holidayCompensationRuleID,
    this.holidayPolicyID,
    this.holidayDate,
    this.compensationType,
    this.minutesForHalfDay,
    this.minutesForFullDay,
    this.minutesForOneAndHalfDay,
    this.minutesForTwoFullDay,
    this.status,
    this.createdAt,
    this.updatedAt,
  });

  bool get needsMinutes => compensationType == 'AddLeave' || compensationType == 'AddExtraDays';

  HolidayCompensationRuleData.fromJson(Map<String, dynamic> json) {
    holidayCompensationRuleID = json['holidayCompensationRuleID'];
    holidayPolicyID = json['holidayPolicyID'];
    holidayDate = json['holidayDate']?.cast<String>();
    compensationType = json['compensationType'];
    minutesForHalfDay = json['minutesForHalfDay'];
    minutesForFullDay = json['minutesForFullDay'];
    minutesForOneAndHalfDay = json['minutesForOneAndHalfDay'];
    minutesForTwoFullDay = json['minutesForTwoFullDay'];
    status = json['status'];
    createdAt = json['createdAt'];
    updatedAt = json['updatedAt'];
  }
}
