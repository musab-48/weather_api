class UserModel {
  final String fullName;
  final String email;

  UserModel({
    required this.fullName,
    required this.email,
  });

  factory UserModel.fromJson(Map<String, dynamic> json) {
    return UserModel(
      fullName: json['full_name'],
      email: json['email'],
    );
  }
}
