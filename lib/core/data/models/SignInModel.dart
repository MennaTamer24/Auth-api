class SignInModel {
  String? status;
  String? token;
  int? expiresIn;
  User? user;

  SignInModel({this.status, this.token, this.expiresIn, this.user});

  SignInModel.fromJson(Map<String, dynamic> json) {
    status = json['status'];
    token = json['token'];
    expiresIn = json['expires_in'];
    user = json['user'] != null ? User.fromJson(json['user']) : null;
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = {};

    data['status'] = status;
    data['token'] = token;
    data['expires_in'] = expiresIn;

    if (user != null) {
      data['user'] = user!.toJson();
    }

    return data;
  }
}

class User {
  int? id;
  String? name;
  String? email;

  User({this.id, this.name, this.email});

  User.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    name = json['name'];
    email = json['email'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = {};

    data['id'] = id;
    data['name'] = name;
    data['email'] = email;

    return data;
  }
}
