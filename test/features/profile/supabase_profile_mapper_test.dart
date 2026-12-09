import 'package:flutter_test/flutter_test.dart';
import 'package:green/features/profile/data/datasources/supabase_profile_data_source.dart';

void main() {
  test('maps a Supabase profile row into the profile model', () {
    final profile = SupabaseProfileDataSource.mapProfile({
      'user_id': 'uid-1',
      'user_type': 'farmer',
      'name': 'مزارع',
      'phone': '01000000000',
      'latitude': '30.04',
      'longitude': '31.23',
      'verified': true,
      'created_at': '2026-12-05T10:00:00Z',
    });

    expect(profile.id, 'uid-1'.hashCode);
    expect(profile.userType, 'farmer');
    expect(profile.name, 'مزارع');
    expect(profile.latitude, '30.04');
    expect(profile.longitude, '31.23');
    expect(profile.verified, isTrue);
  });

  test('defaults missing fields safely', () {
    final profile = SupabaseProfileDataSource.mapProfile({'user_id': 'uid-2'});

    expect(profile.verified, isFalse);
    expect(profile.createdAt, '');
    expect(profile.name, isNull);
  });
}
