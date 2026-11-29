import 'package:flutter_test/flutter_test.dart';
import 'package:green/features/posts/hide/data/datasources/hide_api.dart';
import 'package:green/features/posts/hide/data/models/hide_req_model.dart';
import 'package:green/features/posts/hide/data/repositories/hide_repo_impl.dart';
import 'package:green/features/posts/hide/domain/entities/hide_req.dart';
import 'package:mocktail/mocktail.dart';

class _MockHideApi extends Mock implements HideApi {}

void main() {
  late _MockHideApi api;
  const request = HideReq(id: 1, type: 'post');

  setUp(() {
    registerFallbackValue(const HideReqModel(id: 0, type: ''));
    api = _MockHideApi();
  });

  test('returns success after hiding a post', () async {
    when(() => api.hide(hideReqModel: any(named: 'hideReqModel')))
        .thenAnswer((_) async {});

    final result = await HideRepoImpl(hideApi: api).hide(hideReq: request);

    expect(result.toString(), contains('success'));
    verify(() => api.hide(hideReqModel: any(named: 'hideReqModel'))).called(1);
  });

  test('returns a failure when the API throws', () async {
    when(() => api.hide(hideReqModel: any(named: 'hideReqModel')))
        .thenThrow(Exception('boom'));

    final result = await HideRepoImpl(hideApi: api).hide(hideReq: request);

    expect(result.toString(), contains('failure'));
  });
}
