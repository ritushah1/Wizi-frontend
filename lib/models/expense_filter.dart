class expense_Filter_Model {
  int? status;
  List<Data>? data;
  List<TotalCount>? totalCount;
  List<TotalExpenseAccept>? totalExpenseAccepted;
  List<TotalExpensePending>? totalExpensePending;
  List<TotalExpenseReject>? totalExpenseRejected;

  expense_Filter_Model(
      {this.status,
      this.data,
      this.totalCount,
      this.totalExpenseAccepted,
      this.totalExpensePending,
      this.totalExpenseRejected});

  expense_Filter_Model.fromJson(Map<String, dynamic> json) {
    status = json['status'];
    if (json['data'] != null) {
      data = <Data>[];
      json['data'].forEach((v) {
        data!.add(new Data.fromJson(v));
      });
    }
    if (json['totalCount'] != null) {
      totalCount = <TotalCount>[];
      json['totalCount'].forEach((v) {
        totalCount!.add(new TotalCount.fromJson(v));
      });
    }

    if (json['TotalExpenseAccepted'] != null) {
      totalExpenseAccepted = <TotalExpenseAccept>[];
      json['TotalExpenseAccepted'].forEach((v) {
        totalExpenseAccepted!.add(new TotalExpenseAccept.fromJson(v));
      });
    }

    if (json['TotalExpenseRejected'] != null) {
      totalExpenseRejected = <TotalExpenseReject>[];
      json['TotalExpenseRejected'].forEach((v) {
        totalExpenseRejected!.add(new TotalExpenseReject.fromJson(v));
      });
    }

    if (json['TotalExpensePending'] != null) {
      totalExpensePending = <TotalExpensePending>[];
      json['TotalExpensePending'].forEach((v) {
        totalExpensePending!.add(new TotalExpensePending.fromJson(v));
      });
    }
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['status'] = this.status;
    if (this.data != null) {
      data['data'] = this.data!.map((v) => v.toJson()).toList();
    }
    if (this.totalCount != null) {
      data['totalCount'] = this.totalCount!.map((v) => v.toJson()).toList();
    }

    if (this.totalExpenseAccepted != null) {
      data['TotalExpenseAccepted'] = this.totalExpenseAccepted!.map((v) => v.toJson()).toList();
    }

    if (this.totalExpenseRejected != null) {
      data['TotalExpenseRejected'] = this.totalExpenseRejected!.map((v) => v.toJson()).toList();
    }

    if (this.totalExpensePending != null) {
      data['TotalExpensePending'] = this.totalExpensePending!.map((v) => v.toJson()).toList();
    }

    return data;
  }
}

class Data {
  int? userExpenseTransactionID;
  String? expenseHead;
  String? expenseDate;
  dynamic expenseAmount;
  String? description;
  dynamic authorizationStatus;
  int? version;
  int? oldExpenseTransID;
  String? authType;
  String? accept;
  String? pending;
  String? reject;

  Data(
      {this.userExpenseTransactionID,
      this.expenseHead,
      this.expenseDate,
      this.expenseAmount,
      this.description,
      this.authorizationStatus,
      this.version,
      this.oldExpenseTransID,
      this.authType,
      this.accept,
      this.pending,
      this.reject});

  Data.fromJson(Map<String, dynamic> json) {
    userExpenseTransactionID = json['userExpenseTransactionID'];
    expenseHead = json['expenseHead'];
    expenseDate = json['expense_date'];
    expenseAmount = json['expenseAmount'];
    description = json['description'];
    authorizationStatus = json['authorizationStatus'];
    version = json['version'];
    oldExpenseTransID = json['oldExpenseTransID'];
    authType = json['AuthType'];
    accept = json['Accept'];
    pending = json['Pending'];
    reject = json['reject'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['userExpenseTransactionID'] = this.userExpenseTransactionID;
    data['expenseHead'] = this.expenseHead;
    data['expense_date'] = this.expenseDate;
    data['expenseAmount'] = this.expenseAmount;
    data['description'] = this.description;
    data['authorizationStatus'] = this.authorizationStatus;
    data['version'] = this.version;
    data['oldExpenseTransID'] = this.oldExpenseTransID;
    data['AuthType'] = this.authType;
    data['Accept'] = this.accept;
    data['Pending'] = this.pending;
    data['reject'] = this.reject;
    return data;
  }
}

class TotalCount {
  String? count;

  TotalCount({this.count});

  TotalCount.fromJson(Map<String, dynamic> json) {
    count = json['count'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['count'] = this.count;
    return data;
  }
}

class TotalExpensePending {
  int? totalExpense;

  TotalExpensePending({this.totalExpense});

  TotalExpensePending.fromJson(Map<String, dynamic> json) {
    totalExpense = json['TotalExpense'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['TotalExpense'] = this.totalExpense;
    return data;
  }
}

class TotalExpenseAccept {
  int? totalExpense;

  TotalExpenseAccept({this.totalExpense});

  TotalExpenseAccept.fromJson(Map<String, dynamic> json) {
    totalExpense = json['TotalExpense'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['TotalExpense'] = this.totalExpense;
    return data;
  }
}

class TotalExpenseReject {
  int? totalExpense;

  TotalExpenseReject({this.totalExpense});

  TotalExpenseReject.fromJson(Map<String, dynamic> json) {
    totalExpense = json['TotalExpense'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['TotalExpense'] = this.totalExpense;
    return data;
  }
}
