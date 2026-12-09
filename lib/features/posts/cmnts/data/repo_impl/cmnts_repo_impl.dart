import 'dart:async';

import 'package:error_handler/error_handler.dart';
import 'package:green/core/config/supabase_config.dart';
import 'package:injectable/injectable.dart';
import 'package:rxdart/rxdart.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

import '../../domain/entities/create_cmnt_entity.dart';
import '../../domain/repo/cmnts_repo.dart';
import '../datasources/cmnts_api.dart';
import '../datasources/supabase_cmnts_data_source.dart';
import '../models/cmnts_res_model.dart';
import '../models/create_cmnt_req_body.dart';

@LazySingleton(as: CmntsRepo)
class CmntsRepoImpl implements CmntsRepo {
  final CmntsApi cmntsApi;

  CmntsRepoImpl({required this.cmntsApi});
  final _cmnts$ = BehaviorSubject<CmntsResModel>();
  SupabaseCmntsDataSource? _supabaseDataSource;

  /// Supabase يُستخدم عند تمرير SUPABASE_URL / SUPABASE_ANON_KEY عبر dart-define.
  SupabaseCmntsDataSource? get _supabase {
    if (!SupabaseConfig.isConfigured) {
      return null;
    }
    return _supabaseDataSource ??= SupabaseCmntsDataSource(
      Supabase.instance.client,
    );
  }

  @override
  Stream<CmntsResModel> watch() {
    return _cmnts$.stream;
  }

  @override
  Future<ExecuteGuard<void>> getCmnts({
    required int page,
    required int commentableId,
    required String commentableType,
  }) async {
    try {
      final supabase = _supabase;
      final res = supabase != null
          ? await supabase.getCmnts(
              page: page,
              commentableId: commentableId,
              commentableType: commentableType,
            )
          : await cmntsApi.getCmnts(
              page: page,
              commentableId: commentableId,
              commentableType: commentableType,
            );
      _cmnts$.add(
        res.copyWith(
          cmnts: page == 1 ? res.cmnts : [..._cmnts$.value.cmnts, ...res.cmnts],
        ),
      );
      return .success(data: null);
    } catch (error) {
      return .failure(errorInfo: ErrorHandler.handle(error: error));
    }
  }

  @override
  Future<ExecuteGuard<void>> cmnt({
    required CreateCmntEntity createCmnt,
  }) async {
    try {
      final supabase = _supabase;
      final res = supabase != null
          ? await supabase.createCmnt(
              commentableId: createCmnt.commentableId,
              commentableType: createCmnt.commentableType,
              comment: createCmnt.comment.value,
            )
          : await cmntsApi.cmnt(
              createCmntReqBody: CreateCmntReqBody(
                comment: createCmnt.comment.value,
                commentableId: createCmnt.commentableId,
                commentableType: createCmnt.commentableType,
              ),
            );
      _cmnts$.add(_cmnts$.value.copyWith(cmnts: [..._cmnts$.value.cmnts, res]));
      return .success(data: null);
    } catch (error) {
      return .failure(errorInfo: ErrorHandler.handle(error: error));
    }
  }
}
