class UserProfileModel {
  int? id;
  String? firstName;
  String? lastName;
  String? email;
  String? phone;
  String? username;
  Address? address;
  Company? company;

  UserProfileModel({
    this.id,
    this.firstName,
    this.lastName,
    this.email,
    this.phone,
    this.username,
    this.address,
    this.company,
  });

  UserProfileModel.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    firstName = json['firstName'];
    lastName = json['lastName'];
    email = json['email'];
    phone = json['phone'];
    username = json['username'];

    address = json['address'] != null
        ? Address.fromJson(json['address'])
        : null;

    company = json['company'] != null
        ? Company.fromJson(json['company'])
        : null;
  }
}

class Address {
  String? street;
  String? city;
  String? state;
  String? country;

  Address({this.street, this.city, this.state, this.country});

  Address.fromJson(Map<String, dynamic> json) {
    street = json['street'];
    city = json['city'];
    state = json['state'];
    country = json['country'];
  }
}

class Company {
  String? name;
  String? jobTitle;

  Company({this.name, this.jobTitle});

  Company.fromJson(Map<String, dynamic> json) {
    name = json['name'];
    jobTitle = json['jobTitle'];
  }
}
