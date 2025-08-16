import 'package:flutter_application_1/features/auth/domain/entities/user_entity.dart';

class UserModel extends UserEntity {
  UserModel({
    required super.uid,
    super.email,
    super.name,
    super.deviceName,
    super.ip,
  });

  factory UserModel.fromJson(Map<String, dynamic> json) {
    return UserModel(
      uid: json['uid'],
      email: json['email'],
      name: json['name'],
      deviceName: json['deviceName'],
      ip: json['ip'],
    );
  }
}
