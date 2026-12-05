class ExpenseTourModel {
  int? status;
  Data? data;

  ExpenseTourModel({this.status, this.data});

  ExpenseTourModel.fromJson(Map<String, dynamic> json) {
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
  String? toursName;
  String? fromDate;
  String? toDate;
  String? totalDays;
  List<CoPersonId>? coPersonId;
  String? description;
  Assign? assign;

  Data(
      {this.toursName,
      this.fromDate,
      this.toDate,
      this.totalDays,
      this.coPersonId,
      this.description,
      this.assign});

  Data.fromJson(Map<String, dynamic> json) {
    toursName = json['ToursName'];
    fromDate = json['FromDate'];
    toDate = json['ToDate'];
    totalDays = json['TotalDays'];
    if (json['CoPersonId'] != null) {
      coPersonId = <CoPersonId>[];
      json['CoPersonId'].forEach((v) {
        coPersonId!.add(new CoPersonId.fromJson(v));
      });
    }
    description = json['Description'];
    assign = json['assign'] != null ? new Assign.fromJson(json['assign']) : null;
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['ToursName'] = this.toursName;
    data['FromDate'] = this.fromDate;
    data['ToDate'] = this.toDate;
    data['TotalDays'] = this.totalDays;
    if (this.coPersonId != null) {
      data['CoPersonId'] = this.coPersonId!.map((v) => v.toJson()).toList();
    }
    data['Description'] = this.description;
    if (this.assign != null) {
      data['assign'] = this.assign!.toJson();
    }
    return data;
  }
}

class CoPersonId {
  String? name;

  CoPersonId({
    this.name,
  });

  CoPersonId.fromJson(Map<String, dynamic> json) {
    name = json['Name'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['Name'] = this.name;
    return data;
  }
}

class Assign {
  String? displayName;

  Assign({
    this.displayName,
  });

  Assign.fromJson(Map<String, dynamic> json) {
    displayName = json['displayName'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['displayName'] = this.displayName;
    return data;
  }
}
