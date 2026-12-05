class Myadvance_model {
  Myadvance_model({
    required this.status,
    required this.data,
    required this.totalcount,
  });
  late final int status;
  late final List<Data> data;
  late final int totalcount;

  Myadvance_model.fromJson(Map<String, dynamic> json) {
    status = json['status'];
    data = List.from(json['data']).map((e) => Data.fromJson(e)).toList();
    totalcount = json['totalcount'];
  }

  Map<String, dynamic> toJson() {
    final _data = <String, dynamic>{};
    _data['status'] = status;
    _data['data'] = data.map((e) => e.toJson()).toList();
    _data['totalcount'] = totalcount;
    return _data;
  }
}

class Data {
  Data({
    required this.description,
    required this.amount,
    required this.advanceDate,
    required this.paymentYearMonth,
    required this.paymentmode,
    required this.referenceNO,
    required this.referenceDate,
    required this.advanceStatus,
    required this.rejectionRemark,
  });

  late final String? description;
  late final dynamic amount;
  late final String? advanceDate;
  late final int? paymentYearMonth;
  late final String? paymentmode;
  late final String? referenceNO;
  late final String? referenceDate;
  late final int? advanceStatus;
  late final String? rejectionRemark;

  Data.fromJson(Map<String, dynamic> json) {
    description = json['description'];
    amount = json['amount'];
    advanceDate = json['advanceDate'];
    paymentYearMonth = json['paymentYearMonth'];
    paymentmode = json['paymentmode'];
    referenceNO = json['referenceNO'] == null ? "" : json['referenceNO'];
    referenceDate = json['referenceDate'] == null ? "" : json['referenceDate'];

    advanceStatus = json['AdvanceStatus'];
    rejectionRemark = json['RejectionRemark'];
  }

  Map<String, dynamic> toJson() {
    final _data = <String, dynamic>{};

    _data['description'] = description;
    _data['amount'] = amount;
    _data['advanceDate'] = advanceDate;
    _data['paymentYearMonth'] = paymentYearMonth;
    _data['paymentmode'] = paymentmode;
    _data['referenceNO'] = referenceNO;
    _data['referenceDate'] = referenceDate;

    _data['AdvanceStatus'] = advanceStatus;
    _data['RejectionRemark'] = rejectionRemark;
    return _data;
  }
}
