import 'package:flutter_test/flutter_test.dart';
import 'package:green/features/posts/reports/data/datasources/reports_api.dart';
import 'package:green/features/posts/reports/data/models/report_req_model.dart';
import 'package:green/features/posts/reports/data/repositories/reports_repo_impl.dart';
import 'package:green/features/posts/reports/domain/entities/report_req.dart';
import 'package:mocktail/mocktail.dart';

class _MockReportApi extends Mock implements ReportApi {}

void main() {
  late _MockReportApi api;
  const request = ReportReq(id: 1, type: 'post', reason: 'مخالف');

  setUp(() {
    registerFallbackValue(const ReportReqModel(id: 0, type: '', reason: ''));
    api = _MockReportApi();
  });

  test('returns success after reporting a post', () async {
    when(() => api.report(reportReqModel: any(named: 'reportReqModel')))
        .thenAnswer((_) async {});

    final result = await ReportRepoImpl(reportApi: api)
        .report(reportReq: request);

    expect(result.toString(), contains('success'));
  });

  test('returns a failure when the API throws', () async {
    when(() => api.report(reportReqModel: any(named: 'reportReqModel')))
        .thenThrow(Exception('boom'));

    final result = await ReportRepoImpl(reportApi: api)
        .report(reportReq: request);

    expect(result.toString(), contains('failure'));
  });
}
