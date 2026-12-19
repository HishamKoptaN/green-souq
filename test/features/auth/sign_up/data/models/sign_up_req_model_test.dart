import 'package:flutter_test/flutter_test.dart';
import 'package:green/features/auth/sign_up/data/models/sign_up_req_model.dart';

void main() {
  test('SignUpReqModel.fromJson maps required fields', () {
    final model = SignUpReqModel.fromJson(<String, dynamic>{
      'name': 'نورة',
      'phone': '0100000000',
      'id_token': 'token-1',
      'user_type': 'shop',
    });
    expect(model.name, 'نورة');
    expect(model.idToken, 'token-1');
    expect(model.userType, 'shop');
    expect(model.isGuest, isFalse);
  });

  test('SignUpReqModel.toJson serializes json keys', () {
    final model = SignUpReqModel(
      name: 'a',
      phone: 'b',
      idToken: 'c',
      userType: 'farmer',
    );
    final json = model.toJson();
    expect(json['id_token'], 'c');
    expect(json['user_type'], 'farmer');
  });
}
