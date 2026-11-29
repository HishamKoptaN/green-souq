import 'package:error_handler/error_handler.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:green/features/profile/data/datasources/profile_api.dart';
import 'package:green/features/profile/data/models/profile_res_model.dart';
import 'package:green/features/profile/data/repo/profile_repo_impl.dart';
import 'package:mocktail/mocktail.dart';

class _MockProfileApi extends Mock implements ProfileApi {}

class _MockFirebaseAuth extends Mock implements FirebaseAuth {}

void main() {
  late _MockProfileApi api;
  late _MockFirebaseAuth auth;

  setUp(() {
    api = _MockProfileApi();
    auth = _MockFirebaseAuth();
    when(() => auth.currentUser).thenReturn(null);
  });

  test('maps the profile response into an entity', () async {
    when(() => api.getProfile()).thenAnswer(
      (_) async => const ProfileModel(id: 1, name: 'مزارع', userType: 'farmer'),
    );

    final result = await ProfileRepoImpl(api, auth).getProfile();

    result.maybeWhen(
      success: (data) {
        expect(data?.name, 'مزارع');
        expect(data?.id, 1);
      },
      orElse: () {
        fail('expected success');
      },
    );
  });

  test('returns a failure when the API throws', () async {
    when(() => api.getProfile()).thenThrow(Exception('boom'));

    final result = await ProfileRepoImpl(api, auth).getProfile();

    expect(result.toString(), contains('failure'));
  });
}
