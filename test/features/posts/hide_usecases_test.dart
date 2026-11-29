import 'package:error_handler/error_handler.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:green/features/posts/hide/domain/entities/hide_req.dart';
import 'package:green/features/posts/hide/domain/repositories/hide_repo.dart';
import 'package:green/features/posts/hide/domain/usecases/hide_usecases.dart';
import 'package:mocktail/mocktail.dart';

class _MockHideRepo extends Mock implements HideRepo {}

void main() {
  late _MockHideRepo repo;
  const request = HideReq(id: 1, type: 'post');

  setUp(() {
    registerFallbackValue(request);
    repo = _MockHideRepo();
  });

  test('hide delegates to the repository', () async {
    when(() => repo.hide(hideReq: any(named: 'hideReq'))).thenAnswer(
      (_) async => const ExecuteGuard.success(data: null),
    );

    await HideUseCases(hideRepo: repo).hide(hideReq: request);

    verify(() => repo.hide(hideReq: request)).called(1);
  });
}
