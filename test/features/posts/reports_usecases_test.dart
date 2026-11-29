import 'package:error_handler/error_handler.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:green/features/posts/reports/domain/entities/report_req.dart';
import 'package:green/features/posts/reports/domain/repositories/reports_repo.dart';
import 'package:green/features/posts/reports/domain/usecases/reports_usecases.dart';
import 'package:mocktail/mocktail.dart';

class _MockReportRepo extends Mock implements ReportRepo {}

void main() {
  late _MockReportRepo repo;
  const request = ReportReq(id: 1, type: 'post', reason: 'مخالف');

  setUp(() {
    registerFallbackValue(request);
    repo = _MockReportRepo();
  });

  test('report delegates to the repository', () async {
    when(() => repo.report(reportReq: any(named: 'reportReq'))).thenAnswer(
      (_) async => const ExecuteGuard.success(data: null),
    );

    await ReportUseCases(reportRepo: repo).report(reportReq: request);

    verify(() => repo.report(reportReq: request)).called(1);
  });
}
