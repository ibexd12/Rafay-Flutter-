class UserEntity {
  final String uid;
  final String? email;
  final String? name;
  final String? deviceName;
  final String? ip;

  UserEntity({
    required this.uid,
    this.email,
    this.name,
    this.deviceName,
    this.ip,
  });

  UserEntity copyWith({
    String? uid,
    String? email,
    String? name,
    String? deviceName,
    String? ip,
  }) {
    return UserEntity(
      uid: uid ?? this.uid,
      email: email ?? this.email,
      name: name ?? this.name,
      deviceName: deviceName ?? this.deviceName,
      ip: ip ?? this.ip,
    );
  }

  @override
  String toString() {
    return 'UserEntity(uid: $uid, email: $email, name: $name, deviceName: $deviceName, ip: $ip)';
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    return other is UserEntity && other.uid == uid;
  }

  @override
  int get hashCode => uid.hashCode;
}
