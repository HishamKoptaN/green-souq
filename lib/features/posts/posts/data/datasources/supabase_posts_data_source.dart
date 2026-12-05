import 'package:firebase_auth/firebase_auth.dart';
import 'package:get_it/get_it.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

import '../../../../../core/di/dependency_injection.dart';
import '../../../../../core/models/media_model.dart';
import '../models/author.dart';
import '../models/create_post_body.dart';
import '../models/posts_res_model.dart';

/// مصدر بيانات المنشورات عبر Supabase (الهويةلا يزال Firebase UID).
class SupabasePostsDataSource {
  SupabasePostsDataSource(this._client);

  final SupabaseClient _client;
  static const int pageSize = 5;

  String get _uid => getIt<FirebaseAuth>().currentUser?.uid ?? 'anonymous';

  Future<List<PostModel>> getPosts({
    required int page,
    String? type,
    int? userId,
  }) async {
    var query = _client
        .from('posts')
        .select(
          'id,type,content,author,media,likes_count,comments_count,shares_count,created_at',
        );
    if (type == 'me') {
      query = query.eq('user_id', _uid);
    } else if (userId != null) {
      query = query.eq('author->>id', userId.toString());
    }
    final rows = await query
        .order('created_at', ascending: false)
        .range((page - 1) * pageSize, page * pageSize - 1);

    final liked = await _client
        .from('post_likes')
        .select('post_id')
        .eq('user_id', _uid);
    final likedIds = liked
        .map((row) => (row['post_id'] as num?)?.toInt())
        .whereType<int>()
        .toSet();

    return rows
        .map((row) => mapPost(Map<String, dynamic>.from(row), likedIds))
        .toList();
  }

  Future<PostModel> createPost(CreatePostModel body) async {
    final uid = _uid;
    final author = <String, dynamic>{
      'id': uid.hashCode,
      'type': 'farmer',
      'name': getIt<FirebaseAuth>().currentUser?.displayName ?? 'مستخدم',
      'avatar': getIt<FirebaseAuth>().currentUser?.photoURL,
    };
    final row = await _client
        .from('posts')
        .insert({
          'user_id': uid,
          'type': body.type?.name,
          'content': body.content,
          'author': author,
          'media': body.media?.map((m) => m.toJson()).toList() ?? const [],
          'post_id': body.postId,
        })
        .select(
          'id,type,content,author,media,likes_count,comments_count,shares_count,created_at',
        )
        .single();

    return mapPost(Map<String, dynamic>.from(row), const <int>{});
  }

  Future<void> toggleLike(int postId) async {
    final existing = await _client
        .from('post_likes')
        .select('post_id')
        .eq('post_id', postId)
        .eq('user_id', _uid)
        .maybeSingle();
    if (existing != null) {
      await _client
          .from('post_likes')
          .delete()
          .eq('post_id', postId)
          .eq('user_id', _uid);
      return;
    }
    await _client.from('post_likes').insert({
      'post_id': postId,
      'user_id': _uid,
    });
  }

  Future<void> deletePost(int id) async {
    await _client.from('posts').delete().eq('id', id);
  }

  static PostModel mapPost(Map<String, dynamic> row, Set<int> likedIds) {
    final id = (row['id'] as num).toInt();
    final author = row['author'] is Map
        ? AuthorModel.fromJson(Map<String, dynamic>.from(row['author'] as Map))
        : AuthorModel(id: 0);
    final rawMedia = row['media'];
    return PostModel(
      id: id,
      type: row['type'] as String?,
      createdAt: row['created_at'] as String?,
      author: author,
      media: rawMedia is List
          ? rawMedia
                .map((m) => MediaModelX.fromAny(m))
                .whereType<MediaModel>()
                .toList()
          : null,
      postable: PostableModel(
        id: id,
        content: row['content'] as String?,
        likesCount: (row['likes_count'] as num?)?.toInt() ?? 0,
        cmntsCount: (row['comments_count'] as num?)?.toInt() ?? 0,
        sharesCount: (row['shares_count'] as num?)?.toInt() ?? 0,
        isLike: likedIds.contains(id),
      ),
    );
  }
}

/// تحويل آمن لعناصر الوسائط القادمة من Supabase JSON.
abstract final class MediaModelX {
  static MediaModel? fromAny(dynamic value) {
    if (value is Map<String, dynamic>) {
      return MediaModel.fromJson(value);
    }
    if (value is Map) {
      return MediaModel.fromJson(Map<String, dynamic>.from(value));
    }
    return null;
  }
}
