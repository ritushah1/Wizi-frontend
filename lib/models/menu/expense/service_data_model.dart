class GetServiceDataModel {
  Data? data;
  int? status;

  GetServiceDataModel({this.data, this.status});

  GetServiceDataModel.fromJson(Map<String, dynamic> json) {
    data = json['data'] != null ? Data.fromJson(json['data']) : null;
    status = json['status'];
  }
}

class Data {
  String? serviceNumber;
  String? serviceDate;
  String? serviceRemarks;
  String? serialNo;
  String? itemName;
  String? serviceTitle;
  String? machineStatus;
  String? complainStatus;
  String? customerName;
  String? customerAddress;
  String? customerCompanyName;
  List<VisitData>? visitData;

  Data(
      {this.serviceNumber,
        this.serviceDate,
        this.serviceRemarks,
        this.serialNo,
        this.itemName,
        this.serviceTitle,
        this.machineStatus,
        this.complainStatus,
        this.customerName,
        this.customerAddress,
        this.customerCompanyName,
        this.visitData});

  Data.fromJson(Map<String, dynamic> json) {
    serviceNumber = json['serviceNumber'];
    serviceDate = json['serviceDate'];
    serviceRemarks = json['serviceRemarks'];
    serialNo = json['serialNo'];
    itemName = json['itemName'];
    serviceTitle = json['serviceTitle'];
    machineStatus = json['machineStatus'];
    complainStatus = json['complainStatus'];
    customerName = json['customerName'];
    customerAddress = json['customerAddress'];
    customerCompanyName = json['customerCompanyName'];
    if (json['visitData'] != null) {
      visitData = <VisitData>[];
      json['visitData'].forEach((v) {
        visitData!.add(VisitData.fromJson(v));
      });
    }
  }
}

class VisitData {
  String? checkInDateTime;
  String? checkOutDateTime;
  String? visitRemarks;

  VisitData({this.checkInDateTime, this.checkOutDateTime, this.visitRemarks});

  VisitData.fromJson(Map<String, dynamic> json) {
    checkInDateTime = json['checkInDateTime'];
    checkOutDateTime = json['checkOutDateTime'];
    visitRemarks = json['visitRemarks'];
  }
}
