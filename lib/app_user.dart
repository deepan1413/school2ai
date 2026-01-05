import 'package:hive/hive.dart';

part 'app_user.g.dart';

@HiveType(typeId: 1) 
class AppUser {
  @HiveField(0)
  final String uid;

  @HiveField(1)
  final String userName;

  @HiveField(2)
  final String mobileNumber;

  @HiveField(3)
  final String email;

  @HiveField(4)
  final String userClass;

  @HiveField(5)
  final String gender;

  @HiveField(6)
  final String password;

  const AppUser({
    required this.uid,
    required this.userName,
    required this.mobileNumber,
    required this.email,
    required this.userClass,
    required this.gender,
    required this.password,
  });

  Map<String, dynamic> toJson() {
    return {
      'uid': uid,
      'userName': userName,
      'mobileNumber': mobileNumber,
      'email': email,
      'class': userClass,
      'gender': gender,
      'password': password, 
    };
  }

  factory AppUser.fromJson(Map<String, dynamic> json) {
    return AppUser(
      uid: json['uid'] as String,
      userName: json['userName'] as String,
      mobileNumber: json['mobileNumber'] as String,
      email: json['email'] as String,
      userClass: json['class'] as String,
      gender: json['gender'] as String,
      password: json['password'] as String,
    );
  }

  AppUser copyWith({
    String? uid,
    String? userName,
    String? mobileNumber,
    String? email,
    String? userClass,
    String? gender,
    String? password,
  }) {
    return AppUser(
      uid: uid ?? this.uid,
      userName: userName ?? this.userName,
      mobileNumber: mobileNumber ?? this.mobileNumber,
      email: email ?? this.email,
      userClass: userClass ?? this.userClass,
      gender: gender ?? this.gender,
      password: password ?? this.password,
    );
  }
}
