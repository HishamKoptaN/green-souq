import 'package:supabase_flutter/supabase_flutter.dart';

import '../../../../core/config/supabase_config.dart';
import '../../../../core/models/meta_model.dart';
import '../models/job_model.dart';
import '../models/jobs_res_model.dart';

/// مصدر بيانات الوظائف عبر Supabase.
class SupabaseJobsDataSource {
  SupabaseJobsDataSource(this._client);

  final SupabaseClient _client;
  static const int pageSize = 15;

  static const String _columns =
      'id,title,description,location,company_name,status,created_at';

  Future<JobsResModel> getJobs({required int page, String? query}) async {
    var request = _client.from('jobs').select(_columns).eq('status', 'open');
    final search = query?.trim() ?? '';
    if (search.isNotEmpty) {
      request = request.ilike('title', '%$search%');
    }
    final rows = await request
        .order('created_at', ascending: false)
        .range((page - 1) * pageSize, page * pageSize - 1);

    final jobs = rows
        .map((row) => mapJob(Map<String, dynamic>.from(row)))
        .toList();

    return JobsResModel(
      data: jobs,
      meta: MetaModel(
        currentPage: page,
        perPage: pageSize,
        hasNextPage: jobs.length == pageSize,
        hasPreviousPage: page > 1,
      ),
    );
  }

  /// تحويل صف Supabase إلى نموذج الوظيفة المستخدم في الواجهة.
  Future<void> createJob({
    required String title,
    required String description,
    required String contactPhone,
    String? contactEmail,
  }) async {
    final uid = SupabaseConfig.currentUserId;
    await _client.from('jobs').insert({
      'title': title,
      'description': description,
      'contact_phone': contactPhone,
      'contact_email': (contactEmail ?? '').trim().isEmpty ? null : contactEmail!.trim(),
      'status': 'open',
      if (uid != null) 'owner_id': uid,
    });
  }

  static JobModel mapJob(Map<String, dynamic> row) {
    return JobModel(
      id: row['id'].toString(),
      title: row['title'] as String? ?? '',
      description: row['description'] as String? ?? '',
      location: row['location'] as String? ?? '',
      companyName:
          (row['company_name'] ?? row['companyName']) as String? ?? '',
      status: row['status'] as String? ?? 'open',
    );
  }
}
