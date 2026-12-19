import 'package:error_handler/error_handler.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:formz/formz.dart';
import 'package:green/features/profile/data/mappers/update_profile_mapper.dart';
import 'package:green/features/profile/domain/entities/edited_profile_entity.dart';
import 'package:green/features/profile/domain/entities/profile_entity.dart';
import 'package:green/features/profile/domain/use_cases/profile_use_cases.dart';
import 'package:green/features/profile/present/bloc/profile_bloc.dart';
import 'package:mocktail/mocktail.dart';

class _MockUseCases extends Mock implements ProfileUseCases {}

void main() {
  setUpAll(() {
    registerFallbackValue(const EditedProfileEntity());
  });

  test('mapper keeps the picked local avatar path in the update model', () {
    const edited = EditedProfileEntity(avatar: 'avatar.png');
    expect(edited.toModel().avatar, 'avatar.png');
  });

  test('picking an avatar enables save and passes it to updateProfile', () async {
    final useCases = _MockUseCases();
    const profile = ProfileEntity(id: 1, name: 'مزارع');
    when(() => useCases.getProfile()).thenAnswer(
      (_) async => const ExecuteGuard.success(data: profile),
    );
    when(
      () => useCases.updateProfile(editableProfile: any(named: 'editableProfile')),
    ).thenAnswer((_) async => const ExecuteGuard.success(data: profile));

    final bloc = ProfileBloc(useCases);
    await bloc.stream.firstWhere((state) => state.profile != null);

    const picked = EditedProfileEntity(avatar: 'avatar.png');
    bloc.add(ProfileEvent.dataChanged(editedProfile: picked));
    final changed = await bloc.stream.firstWhere(
      (state) => state.profile?.avatar == 'avatar.png',
    );

    final status = changed.map(
      loading: (_) => FormzSubmissionStatus.initial,
      loaded: (st) => st.formzSubmissionStatus,
      success: (_) => FormzSubmissionStatus.initial,
      failure: (_) => FormzSubmissionStatus.failure,
    );
    expect(status, FormzSubmissionStatus.success);

    bloc.add(const ProfileEvent.updateProfile());
    await Future<void>.delayed(Duration.zero);

    verify(
      () => useCases.updateProfile(
        editableProfile: const EditedProfileEntity(avatar: 'avatar.png'),
      ),
    ).called(1);
    await bloc.close();
  });
}
