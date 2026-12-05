class NewExpenseModel {
  List<Data>? data;
  int? status;
  int? totalcount;
  UserExpenseCalculations? userExpenseCalculations;

  NewExpenseModel({this.data, this.status, this.totalcount, this.userExpenseCalculations});

  NewExpenseModel.fromJson(Map<String, dynamic> json) {
    if (json['data'] != null) {
      data = <Data>[];
      json['data'].forEach((v) {
        data!.add(new Data.fromJson(v));
      });
    }
    status = json['status'];
    totalcount = json['totalcount'];
    userExpenseCalculations = json['userExpenseCalculations'] != null
        ? new UserExpenseCalculations.fromJson(json['userExpenseCalculations'])
        : null;
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    if (this.data != null) {
      data['data'] = this.data!.map((v) => v.toJson()).toList();
    }
    data['status'] = this.status;
    data['totalcount'] = this.totalcount;
    if (this.userExpenseCalculations != null) {
      data['userExpenseCalculations'] = this.userExpenseCalculations!.toJson();
    }
    return data;
  }
}

class Data {
  int? userExpenseID;
  dynamic visitID;
  int? userMasterID;
  int? toursMasterID;
  String? expenseDate;
  int? status;
  int? projectID;
  String? createBy;
  String? serviceNumber;
  String? serviceDate;
  String? createdAt;
  String? updatedAt;
  ExpenseSummary? expenseSummary;

  Data(
      {this.userExpenseID,
      this.visitID,
      this.userMasterID,
      this.toursMasterID,
      this.expenseDate,
      this.status,
      this.projectID,
      this.createBy,
      this.serviceNumber,
      this.serviceDate,
      this.createdAt,
      this.updatedAt,
      this.expenseSummary});

  Data.fromJson(Map<String, dynamic> json) {
    userExpenseID = json['userExpenseID'];
    visitID = json['visitID'];
    userMasterID = json['userMasterID'];
    toursMasterID = json['ToursMasterID'];
    expenseDate = json['expense_date'];
    status = json['status'];
    projectID = json['projectID'];
    createBy = json['createBy'];
    serviceNumber = json['serviceNumber'];
    serviceDate = json['serviceDate'];
    createdAt = json['createdAt'];
    updatedAt = json['updatedAt'];
    expenseSummary = json['expenseSummary'] != null ? new ExpenseSummary.fromJson(json['expenseSummary']) : null;
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['userExpenseID'] = this.userExpenseID;
    data['visitID'] = this.visitID;
    data['userMasterID'] = this.userMasterID;
    data['ToursMasterID'] = this.toursMasterID;
    data['expense_date'] = this.expenseDate;
    data['status'] = this.status;
    data['projectID'] = this.projectID;
    data['createBy'] = this.createBy;
    data['serviceNumber'] = this.serviceNumber;
    data['serviceDate'] = this.serviceDate;
    data['createdAt'] = this.createdAt;
    data['updatedAt'] = this.updatedAt;
    if (this.expenseSummary != null) {
      data['expenseSummary'] = this.expenseSummary!.toJson();
    }
    return data;
  }
}

class ExpenseSummary {
  dynamic pending;
  dynamic approved;
  dynamic paid;
  dynamic rejected;
  dynamic reapplied;
  dynamic total;
  dynamic pendingAmount;
  dynamic approvedAmount;
  dynamic paidAmount;
  dynamic rejectedAmount;
  dynamic totalExpenseAmount;
  dynamic reappliedAmount;

  ExpenseSummary(
      {this.pending,
      this.approved,
      this.paid,
      this.rejected,
      this.reapplied,
      this.total,
      this.pendingAmount,
      this.approvedAmount,
      this.paidAmount,
      this.rejectedAmount,
      this.totalExpenseAmount,
      this.reappliedAmount});

  ExpenseSummary.fromJson(Map<String, dynamic> json) {
    pending = json['pending'];
    approved = json['approved'];
    paid = json['paid'];
    rejected = json['rejected'];
    reapplied = json['reapplied'];
    total = json['total'];
    pendingAmount = json['pendingAmount'];
    approvedAmount = json['approvedAmount'];
    paidAmount = json['paidAmount'];
    rejectedAmount = json['rejectedAmount'];
    totalExpenseAmount = json['totalExpenseAmount'];
    reappliedAmount = json['reappliedAmount'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['pending'] = this.pending;
    data['approved'] = this.approved;
    data['paid'] = this.paid;
    data['rejected'] = this.rejected;
    data['reapplied'] = this.reapplied;
    data['total'] = this.total;
    data['pendingAmount'] = this.pendingAmount;
    data['approvedAmount'] = this.approvedAmount;
    data['paidAmount'] = this.paidAmount;
    data['rejectedAmount'] = this.rejectedAmount;
    data['totalExpenseAmount'] = this.totalExpenseAmount;
    data['reappliedAmount'] = this.reappliedAmount;
    return data;
  }
}

class UserExpenseCalculations {
  dynamic accepted;
  dynamic pending;
  dynamic rejected;
  dynamic paid;

  UserExpenseCalculations({this.accepted, this.pending, this.rejected, this.paid});

  UserExpenseCalculations.fromJson(Map<String, dynamic> json) {
    accepted = json['Accepted'];
    pending = json['Pending'];
    rejected = json['Rejected'];
    paid = json['Paid'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['Accepted'] = this.accepted;
    data['Pending'] = this.pending;
    data['Rejected'] = this.rejected;
    data['Paid'] = this.paid;
    return data;
  }
}
