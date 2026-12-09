import 'package:flutter_test/flutter_test.dart';
import 'package:green/features/jobs/data/datasources/supabase_jobs_data_source.dart';

void main() {
  test('maps a Supabase job row into the job model', () {
    final job = SupabaseJobsDataSource.mapJob({
      'id': 3,
      'title': 'مهندس زراعي',
      'description': 'مطلوب مهندس مبيعات',
      'location': 'القاهرة',
      'company_name': 'السوق الأخضر',
      'status': 'open',
    });

    expect(job.id, '3');
    expect(job.title, 'مهندس زراعي');
    expect(job.location, 'القاهرة');
    expect(job.companyName, 'السوق الأخضر');
    expect(job.status, 'open');
  });

  test('defaults missing job fields safely', () {
    final job = SupabaseJobsDataSource.mapJob({'id': 9, 'title': 'وظيفة'});

    expect(job.description, '');
    expect(job.status, 'open');
  });
}
