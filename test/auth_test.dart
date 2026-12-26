import 'package:flutter_template/core/constants/enums/role.dart';
import 'package:flutter_template/models/auth.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  test('Auth.copyWith updates only provided fields', () {
    final auth = Auth(
      id: '1',
      userName: 'alice',
      role: Role.user,
      accessToken: 'token-1',
    );

    final updated = auth.copyWith(role: Role.admin, accessToken: 'token-2');

    expect(updated.id, '1');
    expect(updated.userName, 'alice');
    expect(updated.role, Role.admin);
    expect(updated.accessToken, 'token-2');
  });
}
