import 'package:error_handler/error_handler.dart';
import 'package:green/core/config/supabase_config.dart';
import 'package:injectable/injectable.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

import '../../domain/repo/jobs_repo.dart';
import '../../domain/entities/jobs_res_entity.dart';
import '../datasources/jobs_api.dart';
import '../datasources/supabase_jobs_data_source.dart';
import '../models/jobs_res_model.dart';

@LazySingleton(as: JobsRepo)
class JobsRepoImpl implements JobsRepo {
  const JobsRepoImpl(this._api);

  final JobsApi _api;

  SupabaseJobsDataSource? get _supabase {
    if (!SupabaseConfig.isConfigured) return null;
    return SupabaseJobsDataSource(Supabase.instance.client);
  }

  @override
  Future<ExecuteGuard<JobsResEntity>> getJobs({
    int page = 1,
    String? query,
  }) {
    return customExecuteApiCall(() async {
      final supabase = _supabase;
      final response = supabase != null
          ? await supabase.getJobs(page: page, query: query)
          : await _api.getJobs(page: page, query: query);
      return response.toEntity();
    });
  }
}
