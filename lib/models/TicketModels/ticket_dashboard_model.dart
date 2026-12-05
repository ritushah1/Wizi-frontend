class TicketDashboardModel {
  String? message;
  Data? data;

  TicketDashboardModel({this.message, this.data});

  TicketDashboardModel.fromJson(Map<String, dynamic> json) {
    message = json['message'];
    data = json['data'] != null ? new Data.fromJson(json['data']) : null;
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['message'] = this.message;
    if (this.data != null) {
      data['data'] = this.data!.toJson();
    }
    return data;
  }
}

class Data {
  int? totalTickets;
  List<TicketsByCategory>? ticketsByCategory;
  List<TicketsBySubCategory>? ticketsBySubCategory;
  List<TicketsByUser>? ticketsByUser;
  List<AvgResolutionTime>? avgResolutionTime;
  List<TicketStatusDistribution>? ticketStatusDistribution;
  List<TicketPriorityDistribution>? ticketPriorityDistribution;

  Data(
      {this.totalTickets,
      this.ticketsByCategory,
      this.ticketsBySubCategory,
      this.ticketsByUser,
      this.avgResolutionTime,
      this.ticketStatusDistribution,
      this.ticketPriorityDistribution});

  Data.fromJson(Map<String, dynamic> json) {
    totalTickets = json['totalTickets'];
    if (json['ticketsByCategory'] != null) {
      ticketsByCategory = <TicketsByCategory>[];
      json['ticketsByCategory'].forEach((v) {
        ticketsByCategory!.add(new TicketsByCategory.fromJson(v));
      });
    }
    if (json['ticketsBySubCategory'] != null) {
      ticketsBySubCategory = <TicketsBySubCategory>[];
      json['ticketsBySubCategory'].forEach((v) {
        ticketsBySubCategory!.add(new TicketsBySubCategory.fromJson(v));
      });
    }
    if (json['ticketsByUser'] != null) {
      ticketsByUser = <TicketsByUser>[];
      json['ticketsByUser'].forEach((v) {
        ticketsByUser!.add(new TicketsByUser.fromJson(v));
      });
    }
    if (json['avgResolutionTime'] != null) {
      avgResolutionTime = <AvgResolutionTime>[];
      json['avgResolutionTime'].forEach((v) {
        avgResolutionTime!.add(new AvgResolutionTime.fromJson(v));
      });
    }
    if (json['ticketStatusDistribution'] != null) {
      ticketStatusDistribution = <TicketStatusDistribution>[];
      json['ticketStatusDistribution'].forEach((v) {
        ticketStatusDistribution!.add(new TicketStatusDistribution.fromJson(v));
      });
    }
    if (json['ticketPriorityDistribution'] != null) {
      ticketPriorityDistribution = <TicketPriorityDistribution>[];
      json['ticketPriorityDistribution'].forEach((v) {
        ticketPriorityDistribution!.add(new TicketPriorityDistribution.fromJson(v));
      });
    }
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['totalTickets'] = this.totalTickets;
    if (this.ticketsByCategory != null) {
      data['ticketsByCategory'] = this.ticketsByCategory!.map((v) => v.toJson()).toList();
    }
    if (this.ticketsBySubCategory != null) {
      data['ticketsBySubCategory'] = this.ticketsBySubCategory!.map((v) => v.toJson()).toList();
    }
    if (this.ticketsByUser != null) {
      data['ticketsByUser'] = this.ticketsByUser!.map((v) => v.toJson()).toList();
    }
    if (this.avgResolutionTime != null) {
      data['avgResolutionTime'] = this.avgResolutionTime!.map((v) => v.toJson()).toList();
    }
    if (this.ticketStatusDistribution != null) {
      data['ticketStatusDistribution'] =
          this.ticketStatusDistribution!.map((v) => v.toJson()).toList();
    }
    if (this.ticketPriorityDistribution != null) {
      data['ticketPriorityDistribution'] =
          this.ticketPriorityDistribution!.map((v) => v.toJson()).toList();
    }
    return data;
  }
}

class TicketsByCategory {
  String? count;
  TicketCategory? ticketCategory;

  TicketsByCategory({this.count, this.ticketCategory});

  TicketsByCategory.fromJson(Map<String, dynamic> json) {
    count = json['count'];
    ticketCategory =
        json['ticketCategory'] != null ? new TicketCategory.fromJson(json['ticketCategory']) : null;
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['count'] = this.count;
    if (this.ticketCategory != null) {
      data['ticketCategory'] = this.ticketCategory!.toJson();
    }
    return data;
  }
}

class TicketCategory {
  String? name;

  TicketCategory({this.name});

  TicketCategory.fromJson(Map<String, dynamic> json) {
    name = json['name'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['name'] = this.name;
    return data;
  }
}

class TicketsBySubCategory {
  String? count;
  TicketCategory? ticketSubCategory;

  TicketsBySubCategory({this.count, this.ticketSubCategory});

  TicketsBySubCategory.fromJson(Map<String, dynamic> json) {
    count = json['count'];
    ticketSubCategory = json['ticketSubCategory'] != null
        ? new TicketCategory.fromJson(json['ticketSubCategory'])
        : null;
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['count'] = this.count;
    if (this.ticketSubCategory != null) {
      data['ticketSubCategory'] = this.ticketSubCategory!.toJson();
    }
    return data;
  }
}

class TicketsByUser {
  String? count;
  TicketAssignedTo? ticketAssignedTo;

  TicketsByUser({this.count, this.ticketAssignedTo});

  TicketsByUser.fromJson(Map<String, dynamic> json) {
    count = json['count'];
    ticketAssignedTo = json['ticketAssignedTo'] != null
        ? new TicketAssignedTo.fromJson(json['ticketAssignedTo'])
        : null;
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['count'] = this.count;
    if (this.ticketAssignedTo != null) {
      data['ticketAssignedTo'] = this.ticketAssignedTo!.toJson();
    }
    return data;
  }
}

class TicketAssignedTo {
  String? displayName;
  String? photo;
  String? userNumber;

  TicketAssignedTo({this.displayName, this.photo, this.userNumber});

  TicketAssignedTo.fromJson(Map<String, dynamic> json) {
    displayName = json['displayName'];
    photo = json['photo'];
    userNumber = json['userNumber'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['displayName'] = this.displayName;
    data['photo'] = this.photo;
    data['userNumber'] = this.userNumber;
    return data;
  }
}

class AvgResolutionTime {
  String? avgResolutionTime;

  AvgResolutionTime({this.avgResolutionTime});

  AvgResolutionTime.fromJson(Map<String, dynamic> json) {
    avgResolutionTime = json['avgResolutionTime'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['avgResolutionTime'] = this.avgResolutionTime;
    return data;
  }
}

class TicketStatusDistribution {
  String? status;
  String? count;

  TicketStatusDistribution({this.status, this.count});

  TicketStatusDistribution.fromJson(Map<String, dynamic> json) {
    status = json['status'];
    count = json['count'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['status'] = this.status;
    data['count'] = this.count;
    return data;
  }
}

class TicketPriorityDistribution {
  String? priority;
  String? count;

  TicketPriorityDistribution({this.priority, this.count});

  TicketPriorityDistribution.fromJson(Map<String, dynamic> json) {
    priority = json['priority'];
    count = json['count'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['priority'] = this.priority;
    data['count'] = this.count;
    return data;
  }
}
