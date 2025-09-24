class UserModel {
  final String id;
  final String username;
  final String password;
  
  UserModel({required this.id, required this.password, required this.username});

  factory UserModel.fromJson(Map<String, dynamic> json) {
    return UserModel(
      id: json['\$id'],
      username: json['username'],
      password: json['password'],
    );
  }

  Map<String, dynamic> toJson() => {'password': password, 'username': username};
}
