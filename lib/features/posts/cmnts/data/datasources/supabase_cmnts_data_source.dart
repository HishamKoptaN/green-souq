import 'package:firebase_auth/firebase_auth.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

import '../../../../../core/di/dependency_injection.dart';
import '../../../../../core/models/meta_model.dart';
import '../../../posts/data/models/author.dart';
import '../models/cmnt_model.dart';
import '../models/cmnts_res_model.dart';

/// مصدر بيانات التعليقات عبر Supabase (الهوية لا يزال Firebase UID).
class SupabaseCmntsDataSource {
  SupabaseCmntsDataSource(this._client);

  final SupabaseClient _client;
  static const int pageSize = 15;

  String get _uid => getIt<FirebaseAuth>().currentUser?.uid ?? 'anonymous';

  static const String _columns =
      'id,post_id,commentable_type,user_id,comment,image_url,video_url,author,created_at';

  Future<CmntsResModel> getCmnts({
    required int page,
    required int commentableId,
    required String commentableType,
  }) async {
    final rows = await _client
        .from('post_comments')
        .select(_columns)
        .eq('post_id', commentableId)
        .eq('commentable_type', commentableType)
        .order('created_at', ascending: false)
        .range((page - 1) * pageSize, page * pageSize - 1);

    final cmnts = rows
        .map((row) => mapComment(Map<String, dynamic>.from(row), viewerUid: _uid))
        .toList();

    return CmntsResModel(
      cmnts: cmnts,
      meta: MetaModel(
        currentPage: page,
        perPage: pageSize,
        hasNextPage: cmnts.length == pageSize,
        hasPreviousPage: page > 1,
      ),
    );
  }

  Future<CmntModel> createCmnt({
    required int? commentableId,
    required String? commentableType,
    String? comment,
    String? imageUrl,
    String? videoUrl,
  }) async {
    final uid = _uid;
    final user = getIt<FirebaseAuth>().currentUser;
    final row = await _client
        .from('post_comments')
        .insert({
          'post_id': commentableId,
          'commentable_type': commentableType ?? 'social',
          'user_id': uid,
          'comment': comment ?? '',
          'image_url': imageUrl,
          'video_url': videoUrl,
          'author': {
            'id': uid.hashCode,
            'type': 'farmer',
            'name': user?.displayName ?? 'مستخدم',
            'avatar': user?.photoURL,
          },
        })
        .select(_columns)
        .single();

    return mapComment(Map<String, dynamic>.from(row), viewerUid: uid);
  }

  /// تحويل صف Supabase إلى نموذج التعليق المستخدم في الواجهة.
  static CmntModel mapComment(
    Map<String, dynamic> row, {
    String? viewerUid,
  }) {
    final rawAuthor = row['author'];
    final author = rawAuthor is Map
        ? AuthorModel.fromJson(Map<String, dynamic>.from(rawAuthor))
        : null;
    return CmntModel(
      id: (row['id'] as num).toInt(),
      comment: row['comment'] as String?,
      author: author,
      isAuthor: viewerUid != null && row['user_id'] == viewerUid,
      createdAt: row['created_at'] as String?,
    );
  }
}
