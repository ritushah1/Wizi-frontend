class GetMaterialRequestDetailModel {
  int? status;
  Data? data;

  GetMaterialRequestDetailModel({this.status, this.data});

  GetMaterialRequestDetailModel.fromJson(Map<String, dynamic> json) {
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
  int? complainInwardId;
  int? companyId;
  int? branchId;
  int? inwardCategoryId;
  int? customerId;
  String? complainNo;
  String? machineCode;
  String? machineName;
  String? machineModel;
  String? machineProductCode;
  int? machineQuantity;
  String? serialNo;
  String? unit;
  int? unitQuantity;
  String? complainType;
  String? priority;
  String? complainSource;
  String? remark;
  String? detailDescription;
  bool? billingRequired;
  String? title;
  String? machineStatus;
  String? serviceCallType;
  int? referenceId;
  String? tableName;
  String? inwardExpectedScheduleDate;
  String? address;
  int? itemMasterId;
  String? branchName;
  String? categoryName;
  String? accountName;
  int? complainManagementidpk;
  int? complainManagementid;
  int? complainInwardIdPK;
  int? categoryID;
  int? docNo;
  String? docDate;
  int? authorizationRequired;
  int? employeeAccountMasterId;
  String? expectedScheduleDate;
  String? startDateTime;
  String? endDateTime;
  String? materialRequestDate;
  String? engineerName;
  List<Children>? children;

  Data(
      {this.complainInwardId,
      this.companyId,
      this.branchId,
      this.inwardCategoryId,
      this.customerId,
      this.complainNo,
      this.machineCode,
      this.machineName,
      this.machineModel,
      this.machineProductCode,
      this.machineQuantity,
      this.serialNo,
      this.unit,
      this.unitQuantity,
      this.complainType,
      this.priority,
      this.complainSource,
      this.remark,
      this.detailDescription,
      this.billingRequired,
      this.title,
      this.machineStatus,
      this.serviceCallType,
      this.referenceId,
      this.tableName,
      this.inwardExpectedScheduleDate,
      this.address,
      this.itemMasterId,
      this.branchName,
      this.categoryName,
      this.accountName,
      this.complainManagementidpk,
      this.complainManagementid,
      this.complainInwardIdPK,
      this.categoryID,
      this.docNo,
      this.docDate,
      this.authorizationRequired,
      this.employeeAccountMasterId,
      this.expectedScheduleDate,
      this.startDateTime,
      this.endDateTime,
      this.materialRequestDate,
      this.engineerName,
      this.children});

  Data.fromJson(Map<String, dynamic> json) {
    complainInwardId = json['complainInwardId'];
    companyId = json['companyId'];
    branchId = json['branchId'];
    inwardCategoryId = json['Inward_categoryId'];
    customerId = json['customerId'];
    complainNo = json['complainNo'];
    machineCode = json['Machine_Code'];
    machineName = json['Machine_Name'];
    machineModel = json['Machine_Model'];
    machineProductCode = json['Machine_ProductCode'];
    machineQuantity = json['Machine_Quantity'];
    serialNo = json['serialNo'];
    unit = json['unit'];
    unitQuantity = json['unitQuantity'];
    complainType = json['complainType'];
    priority = json['priority'];
    complainSource = json['complainSource'];
    remark = json['remark'];
    detailDescription = json['detailDescription'];
    billingRequired = json['billingRequired'];
    title = json['title'];
    machineStatus = json['machineStatus'];
    serviceCallType = json['serviceCallType'];
    referenceId = json['ReferenceId'];
    tableName = json['TableName'];
    inwardExpectedScheduleDate = json['Inward_ExpectedScheduleDate'];
    address = json['Address'];
    itemMasterId = json['ItemMasterId'];
    branchName = json['BranchName'];
    categoryName = json['CategoryName'];
    accountName = json['AccountName'];
    complainManagementidpk = json['ComplainManagementidpk'];
    complainManagementid = json['ComplainManagementid'];
    complainInwardIdPK = json['ComplainInwardIdPK'];
    categoryID = json['CategoryID'];
    docNo = json['DocNo'];
    docDate = json['DocDate'];
    authorizationRequired = json['AuthorizationRequired'];
    employeeAccountMasterId = json['EmployeeAccountMasterId'];
    expectedScheduleDate = json['ExpectedScheduleDate'];
    startDateTime = json['StartDateTime'];
    endDateTime = json['EndDateTime'];
    materialRequestDate = json['materialRequestDate'];
    engineerName = json['engineerName'];
    if (json['Children'] != null) {
      children = <Children>[];
      json['Children'].forEach((v) {
        children!.add(new Children.fromJson(v));
      });
    }
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['complainInwardId'] = this.complainInwardId;
    data['companyId'] = this.companyId;
    data['branchId'] = this.branchId;
    data['Inward_categoryId'] = this.inwardCategoryId;
    data['customerId'] = this.customerId;
    data['complainNo'] = this.complainNo;
    data['Machine_Code'] = this.machineCode;
    data['Machine_Name'] = this.machineName;
    data['Machine_Model'] = this.machineModel;
    data['Machine_ProductCode'] = this.machineProductCode;
    data['Machine_Quantity'] = this.machineQuantity;
    data['serialNo'] = this.serialNo;
    data['unit'] = this.unit;
    data['unitQuantity'] = this.unitQuantity;
    data['complainType'] = this.complainType;
    data['priority'] = this.priority;
    data['complainSource'] = this.complainSource;
    data['remark'] = this.remark;
    data['detailDescription'] = this.detailDescription;
    data['billingRequired'] = this.billingRequired;
    data['title'] = this.title;
    data['machineStatus'] = this.machineStatus;
    data['serviceCallType'] = this.serviceCallType;
    data['ReferenceId'] = this.referenceId;
    data['TableName'] = this.tableName;
    data['Inward_ExpectedScheduleDate'] = this.inwardExpectedScheduleDate;
    data['Address'] = this.address;
    data['ItemMasterId'] = this.itemMasterId;
    data['BranchName'] = this.branchName;
    data['CategoryName'] = this.categoryName;
    data['AccountName'] = this.accountName;
    data['ComplainManagementidpk'] = this.complainManagementidpk;
    data['ComplainManagementid'] = this.complainManagementid;
    data['ComplainInwardIdPK'] = this.complainInwardIdPK;
    data['CategoryID'] = this.categoryID;
    data['DocNo'] = this.docNo;
    data['DocDate'] = this.docDate;
    data['AuthorizationRequired'] = this.authorizationRequired;
    data['EmployeeAccountMasterId'] = this.employeeAccountMasterId;
    data['ExpectedScheduleDate'] = this.expectedScheduleDate;
    data['StartDateTime'] = this.startDateTime;
    data['EndDateTime'] = this.endDateTime;
    data['materialRequestDate'] = this.materialRequestDate;
    data['engineerName'] = this.engineerName;
    if (this.children != null) {
      data['Children'] = this.children!.map((v) => v.toJson()).toList();
    }
    return data;
  }
}

class Children {
  int? complainManagementMaterialRequestidpk;
  int? complainManagementMaterialRequestid;
  int? complainManagementidpk;
  int? itemMasterId;
  dynamic quantity;
  String? remarks;
  bool? billingRequired;
  String? partIssue;
  String? unit;
  int? conversionFactor;
  String? itemCode;
  String? itemName;
  String? alternateItemName;
  String? productCode;

  Children(
      {this.complainManagementMaterialRequestidpk,
      this.complainManagementMaterialRequestid,
      this.complainManagementidpk,
      this.itemMasterId,
      this.quantity,
      this.remarks,
      this.billingRequired,
      this.partIssue,
      this.unit,
      this.conversionFactor,
      this.itemCode,
      this.itemName,
      this.alternateItemName,
      this.productCode});

  Children.fromJson(Map<String, dynamic> json) {
    complainManagementMaterialRequestidpk = json['ComplainManagementMaterialRequestidpk'];
    complainManagementMaterialRequestid = json['ComplainManagementMaterialRequestid'];
    complainManagementidpk = json['ComplainManagementidpk'];
    itemMasterId = json['ItemMasterId'];
    quantity = json['Quantity'];
    remarks = json['Remarks'];
    billingRequired = json['BillingRequired'];
    partIssue = json['PartIssue'];
    unit = json['Unit'];
    conversionFactor = json['ConversionFactor'];
    itemCode = json['ItemCode'];
    itemName = json['ItemName'];
    alternateItemName = json['AlternateItemName'];
    productCode = json['ProductCode'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['ComplainManagementMaterialRequestidpk'] = this.complainManagementMaterialRequestidpk;
    data['ComplainManagementidpk'] = this.complainManagementidpk;
    data['ItemMasterId'] = this.itemMasterId;
    data['Quantity'] = this.quantity;
    data['Remarks'] = this.remarks;
    data['BillingRequired'] = this.billingRequired;
    data['PartIssue'] = this.partIssue;
    data['Unit'] = this.unit;
    data['ConversionFactor'] = this.conversionFactor;
    data['ItemCode'] = this.itemCode;
    data['ItemName'] = this.itemName;
    data['AlternateItemName'] = this.alternateItemName;
    data['ProductCode'] = this.productCode;
    return data;
  }
}
