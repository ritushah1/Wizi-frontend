class RequestBox_Model {
  int? status;
  Data? data;

  RequestBox_Model({this.status, this.data});

  RequestBox_Model.fromJson(Map<String, dynamic> json) {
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
  int? pendingLeave;
  int? approvedLeave;
  int? rejectedLeave;
  int? pendingExpense;
  int? approvedExpense;
  int? rejectedExpense;
  int? pendingOvertime;
  int? approvedOvertime;
  int? rejectedOvertime;
  int? pendingLoan;
  int? approvedLoan;
  int? rejectedLoan;
  int? pendingAdvance;
  int? approvedAdvance;
  int? rejectedAdvance;

  Data(
      {this.pendingLeave,
      this.approvedLeave,
      this.rejectedLeave,
      this.pendingExpense,
      this.approvedExpense,
      this.rejectedExpense,
      this.pendingOvertime,
      this.approvedOvertime,
      this.rejectedOvertime,
      this.pendingLoan,
      this.approvedLoan,
      this.rejectedLoan,
      this.pendingAdvance,
      this.approvedAdvance,
      this.rejectedAdvance});

  Data.fromJson(Map<String, dynamic> json) {
    pendingLeave = json['pendingLeave'];
    approvedLeave = json['approvedLeave'];
    rejectedLeave = json['rejectedLeave'];
    pendingExpense = json['pendingExpense'];
    approvedExpense = json['approvedExpense'];
    rejectedExpense = json['rejectedExpense'];
    pendingOvertime = json['pendingOvertime'];
    approvedOvertime = json['approvedOvertime'];
    rejectedOvertime = json['rejectedOvertime'];
    pendingLoan = json['pendingLoan'];
    approvedLoan = json['approvedLoan'];
    rejectedLoan = json['rejectedLoan'];
    pendingAdvance = json['pendingAdvance'];
    approvedAdvance = json['approvedAdvance'];
    rejectedAdvance = json['rejectedAdvance'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['pendingLeave'] = this.pendingLeave;
    data['approvedLeave'] = this.approvedLeave;
    data['rejectedLeave'] = this.rejectedLeave;
    data['pendingExpense'] = this.pendingExpense;
    data['approvedExpense'] = this.approvedExpense;
    data['rejectedExpense'] = this.rejectedExpense;
    data['pendingOvertime'] = this.pendingOvertime;
    data['approvedOvertime'] = this.approvedOvertime;
    data['rejectedOvertime'] = this.rejectedOvertime;
    data['pendingLoan'] = this.pendingLoan;
    data['approvedLoan'] = this.approvedLoan;
    data['rejectedLoan'] = this.rejectedLoan;
    data['pendingAdvance'] = this.pendingAdvance;
    data['approvedAdvance'] = this.approvedAdvance;
    data['rejectedAdvance'] = this.rejectedAdvance;
    return data;
  }
}
