import 'package:flutter_test/flutter_test.dart';
import 'package:green/features/auth/sign_up/domain/entities/sign_up_req_entity.dart';

void main() {
  test('SignUpReqEntity has expected defaults', () {
    const entity = SignUpReqEntity();
    expect(entity.obscurePassword, isTrue);
    expect(entity.rememberMe, isFalse);
    expect(entity.address, '');
    expect(entity.acceptTerms, isFalse);
    expect(entity.determineLocation, isFalse);
  });

  test('UserType exposes all sign-up user types', () {
    expect(UserType.values.length, 8);
    expect(UserType.values.map((e) => e.name), containsAll(<String>[
      'shop',
      'salesEngineer',
      'farmer',
      'jobSeeker',
    ]));
  });
}
