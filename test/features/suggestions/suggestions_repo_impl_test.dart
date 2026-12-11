import 'package:supabase_flutter/supabase_flutter.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:green/features/suggestions/data/datasources/suggestions_remote_data_source.dart';
import 'package:green/features/suggestions/data/models/suggestion_model.dart';
import 'package:green/features/suggestions/data/repo/suggestions_repo_impl.dart';
import 'package:green/features/suggestions/domain/entities/suggestion_entity.dart';
import 'package:mocktail/mocktail.dart';

class _MockRemote extends Mock implements SuggestionsRemoteDataSource {}

class _MockAuth extends Mock implements GoTrueClient {}

class _MockUser extends Mock implements User {}

void main() {
  late _MockRemote remote;
  late _MockAuth auth;
  late _MockUser user;

  setUp(() {
    remote = _MockRemote();
    auth = _MockAuth();
    user = _MockUser();
  });

  test('returns mapped suggestions for the signed in user', () async {
    when(() => auth.currentUser).thenReturn(user);
    when(() => user.id).thenReturn('u1');
    when(() => remote.getSuggestions('u1')).thenAnswer(
      (_) async => [
        SuggestionModel(
          id: '1',
          title: 'اقتراح',
          description: 'وصف',
          createdAt: DateTime(2026),
          userId: 'u1',
        ),
      ],
    );

    final result = await SuggestionsRepoImpl(remote, auth).getSuggestions();

    expect(result, hasLength(1));
    expect(result.first.title, 'اقتراح');
  });

  test('returns an empty list when signed out', () async {
    when(() => auth.currentUser).thenReturn(null);

    final result = await SuggestionsRepoImpl(remote, auth).getSuggestions();

    expect(result, isEmpty);
  });

  test('throws when creating a suggestion while signed out', () async {
    when(() => auth.currentUser).thenReturn(null);
    final suggestion = SuggestionEntity(
      id: '',
      title: 'اقتراح',
      description: 'وصف',
      createdAt: DateTime(2026),
    );

    expect(
      () => SuggestionsRepoImpl(remote, auth).createSuggestion(suggestion),
      throwsStateError,
    );
  });
}
