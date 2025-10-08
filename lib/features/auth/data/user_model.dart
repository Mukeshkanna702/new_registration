class User {
  final int id;
  final String username;
  final String? email;
  final String firstName;
  final String lastName;
  final int? mobileNumber;
  final String? password;
  final int? age;
  final String? token;

  User({
    required this.id,
    required this.username,
    required this.firstName,
    required this.lastName,
    this.email,
    this.mobileNumber,
    this.password,
    this.age,
    this.token,
  });

  factory User.fromJson(Map<String, dynamic> json) {
    return User(
      id: json['id'] is int
          ? json['id']
          : int.tryParse(json['id'].toString()) ?? 0,
      username: json['username'] ?? json['username'] ?? '',
      email: json['email'] ?? '',
      firstName: json['firstName'] ?? json['firstName'] ?? '',
      lastName: json['lastName'] ?? json['lastName'] ?? '',
      mobileNumber: json['mobile_number'] is int
          ? json['mobile_number']
          : int.tryParse(json['mobile_number']?.toString() ?? ''),
      password: json['password'] ?? '',
      age: json['age'] is int
          ? json['age']
          : int.tryParse(json['age']?.toString() ?? ''),
      token: json['token'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      "id": id,
      "username": username,
      "email": email,
      "firstName": firstName,
      "lastName": lastName,
      "mobile_number": mobileNumber,
      "password": password,
      "age": age,
      "token": token,
    };
  }
}
