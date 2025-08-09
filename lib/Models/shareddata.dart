class UserModel {
  final String? id;
  final String? email;
  final String? username;
  final String? mobile;
  final String? photoUrl;

  UserModel({
    this.id,
    this.email,
    this.username,
    this.mobile,
    this.photoUrl,
  });

  factory UserModel.fromJson(Map<String, dynamic> json) {
    return UserModel(
      id: json['id'],
      email: json['email'],
      username: json['username'],
      mobile: json['mobile'],
      photoUrl: json['photoUrl'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'email': email,
      'username': username,
      'mobile': mobile,
      'photoUrl': photoUrl,
    };
  }
}