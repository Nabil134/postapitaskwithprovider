class UserModel {
  String? token;
  String? email;

  UserModel({this.token, this.email});

  // From JSON
  UserModel.fromJson(Map<String, dynamic> json) {
    token = json['token'];
    email = json['email'];
  }

  // To JSON
  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = {};
    data['token'] = token;
    data['email'] = email;
    return data;
  }
}