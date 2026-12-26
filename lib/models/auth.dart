import 'package:flutter_template/core/constants/enums/role.dart';

class Auth {
  final String id;
  final String userName;
  final Role role;
  final String accessToken;

  Auth({
    required this.id,
    required this.userName,
    required this.role,
    required this.accessToken,
  });

  Auth copyWith({
    String? id,
    String? userName,
    Role? role,
    String? accessToken,
  }) {
    return Auth(
      id: id ?? this.id,
      userName: userName ?? this.userName,
      role: role ?? this.role,
      accessToken: accessToken ?? this.accessToken,
    );
  }
}
