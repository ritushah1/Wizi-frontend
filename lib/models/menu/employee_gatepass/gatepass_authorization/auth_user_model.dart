class AuthUserModel {
  final int status;
  final Map<String, dynamic> message;
  final List<User> data;

  AuthUserModel({
    required this.status,
    required this.message,
    required this.data,
  });

  factory AuthUserModel.fromJson(Map<String, dynamic> json) {
    return AuthUserModel(
      status: json['status'],
      message: json['message'],
      data: (json['data'] as List)
          .map((item) => User.fromJson(item))
          .toList(),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'status': status,
      'message': message,
      'data': data.map((user) => user.toJson()).toList(),
    };
  }
}

class User {
  final int userMasterID;
  final String userName;
  final String number;
  bool isSelected = false;

  User({
    required this.userMasterID,
    required this.userName,
    required this.number,
  });

  factory User.fromJson(Map<String, dynamic> json) {
    return User(
      userMasterID: json['userMasterID'],
      userName: json['userName'],
      number: json['Number'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'userMasterID': userMasterID,
      'userName': userName,
      'Number': number,
    };
  }
}
