import 'package:flutter_test/flutter_test.dart';
import 'package:green/features/profile/domain/entities/edited_profile_entity.dart';
import 'package:green/features/profile/domain/entities/profile_entity.dart';
import 'package:green/features/profile/domain/entities/profile_state_entity.dart';

const ProfileEntity baseProfile = ProfileEntity(
  id: 1,
  avatar: 'https://img/a.png',
  name: 'الاسم الأصلي',
  username: 'farmer1',
  bio: 'نبذة',
  phone: '0100000000',
  address: 'القاهرة',
  facebook: 'fb',
);

void main() {
  test('falls back to the profile when nothing is edited', () {
    const state = ProfileStateEntity(profile: baseProfile);

    expect(state.avatar, 'https://img/a.png');
    expect(state.name, 'الاسم الأصلي');
    expect(state.username, 'farmer1');
    expect(state.bio, 'نبذة');
    expect(state.phone, '0100000000');
    expect(state.address, 'القاهرة');
    expect(state.facebook, 'fb');
    expect(state.isChanged, isFalse);
  });

  test('prefers edited values over the profile', () {
    const state = ProfileStateEntity(
      profile: baseProfile,
      editedProfile: EditedProfileEntity(
        avatar: 'data:image/png;base64,AQID',
        username: 'new_name',
        bio: 'نبذة جديدة',
      ),
    );

    expect(state.avatar, 'data:image/png;base64,AQID');
    expect(state.username, 'new_name');
    expect(state.bio, 'نبذة جديدة');
    // حقول غير معدلة ترجع للأصل.
    expect(state.phone, '0100000000');
    expect(state.isChanged, isTrue);
  });

  test('a changed avatar alone marks the state as changed', () {
    const state = ProfileStateEntity(
      profile: baseProfile,
      editedProfile: EditedProfileEntity(avatar: 'https://img/b.png'),
    );

    expect(state.isChanged, isTrue);
  });

  test('editing a field to the same value is not a change', () {
    const state = ProfileStateEntity(
      profile: baseProfile,
      editedProfile: EditedProfileEntity(username: 'farmer1'),
    );

    expect(state.isChanged, isFalse);
  });

  test('an empty edited profile is not a change', () {
    const state = ProfileStateEntity(
      profile: baseProfile,
      editedProfile: EditedProfileEntity(),
    );

    expect(state.isChanged, isFalse);
  });
}
