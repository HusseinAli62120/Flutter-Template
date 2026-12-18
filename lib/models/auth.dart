import 'package:flutter_learn/core/constants/enums/auth.dart';

class Auth {
  final String id;
  final String userName;
  final Role role;
  final String token;

  Auth({
    required this.id,
    required this.userName,
    required this.role,
    required this.token,
  });
}
