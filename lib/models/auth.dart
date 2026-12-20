import 'package:flutter_learn/core/constants/enums/role.dart';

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
}
