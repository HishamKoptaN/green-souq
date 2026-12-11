import 'package:supabase_flutter/supabase_flutter.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:green/features/complaints/data/models/complaint_model.dart';
import 'package:green/features/complaints/data/repo/complaints_repo_impl.dart';
import 'package:green/features/complaints/domain/entities/complaint_entity.dart';
import 'package:mocktail/mocktail.dart';

class _MockRemote extends Mock implements ComplaintsRemoteDataSource {}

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

  test('returns mapped complaints for the signed in user', () async {
    when(() => auth.currentUser).thenReturn(user);
    when(() => user.id).thenReturn('u1');
    when(() => remote.getComplaints('u1')).thenAnswer(
      (_) async => [
        ComplaintModel(
          id: '1',
          title: 'شكوى',
          description: 'وصف',
          createdAt: DateTime(2026),
          userId: 'u1',
        ),
      ],
    );

    final result = await ComplaintsRepoImpl(remote, auth).getComplaints();

    expect(result, hasLength(1));
    expect(result.first.title, 'شكوى');
    verify(() => remote.getComplaints('u1')).called(1);
  });

  test('returns an empty list when signed out', () async {
    when(() => auth.currentUser).thenReturn(null);

    final result = await ComplaintsRepoImpl(remote, auth).getComplaints();

    expect(result, isEmpty);
  });

  test('throws when creating a complaint while signed out', () async {
    when(() => auth.currentUser).thenReturn(null);
    final complaint = ComplaintEntity(
      id: '',
      title: 'شكوى',
      description: 'وصف',
      createdAt: DateTime(2026),
    );

    expect(
      () => ComplaintsRepoImpl(remote, auth).createComplaint(complaint),
      throwsStateError,
    );
  });
}
