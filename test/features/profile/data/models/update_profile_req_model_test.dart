import 'package:flutter_test/flutter_test.dart';
import 'package:green/features/profile/data/models/update_profile_req_model.dart';

void main() {
  test('UpdateProfileReqModel.fromJson maps fields', () {
    final model = UpdateProfileReqModel.fromJson(<String, dynamic>{
      'avatar': 'http://example.com/a.png',
    });
    expect(model.avatar, 'http://example.com/a.png');
  });

  test('UpdateProfileReqModel omits null fields in toJson', () {
    expect(const UpdateProfileReqModel().toJson(), isEmpty);
  });

  test('UpdateProfileReqModel.toJson includes set fields', () {
    const model = UpdateProfileReqModel(avatar: 'http://example.com/a.png');
    final json = model.toJson();
    expect(json['avatar'], 'http://example.com/a.png');
  });
}
