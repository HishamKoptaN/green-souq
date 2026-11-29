import 'package:flutter_test/flutter_test.dart';
import 'package:green/features/ratings/data/datasources/ratings_api.dart';
import 'package:green/features/ratings/data/models/rating_req_model.dart';
import 'package:green/features/ratings/data/repo_impl/ratings_repo_impl.dart';
import 'package:mocktail/mocktail.dart';

class _MockRatingsApi extends Mock implements RatingsApi {}

void main() {
  late _MockRatingsApi api;

  setUp(() {
    registerFallbackValue(const RatingReqModel(id: 0, type: '', rating: 0));
    api = _MockRatingsApi();
  });

  test('returns success after calling the API', () async {
    when(() => api.rate(ratingReq: any(named: 'ratingReq')))
        .thenAnswer((_) async {});

    final result = await RatingsRepoImpl(api)
        .rate(id: 1, type: 'post', rating: 5);

    expect(result.toString(), contains('success'));
    verify(() => api.rate(ratingReq: any(named: 'ratingReq'))).called(1);
  });

  test('returns a failure when the API throws', () async {
    when(() => api.rate(ratingReq: any(named: 'ratingReq')))
        .thenThrow(Exception('boom'));

    final result = await RatingsRepoImpl(api)
        .rate(id: 1, type: 'post', rating: 5);

    expect(result.toString(), contains('failure'));
  });
}
