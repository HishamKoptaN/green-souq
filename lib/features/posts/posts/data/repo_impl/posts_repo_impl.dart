import 'package:error_handler/error_handler.dart';
import 'package:image_picker/image_picker.dart';
import 'package:injectable/injectable.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
import 'package:rxdart/rxdart.dart';

import 'package:green/core/config/supabase_config.dart';

import '../../domain/entities/posts_res_entity.dart';
import '../../domain/repo/posts_repo.dart';
import '../datasources/supabase_posts_data_source.dart';
import '../mapper/mapper.dart';
import '../models/create_post_body.dart';
import '../../data/models/posts_res_model.dart';
import '../models/toggle_like_req_body.dart';

@LazySingleton(as: PostsRepo)
class PostsRepoImpl implements PostsRepo {
  PostsRepoImpl();
  final _nots$ = BehaviorSubject<PostsResEntity>.seeded(PostsResEntity());
  SupabasePostsDataSource? _supabaseDataSource;

  /// مصدر بيانات Supabase (الافتراضي في كل البيئات المنشورة).
  SupabasePostsDataSource? get _supabase {
    if (!SupabaseConfig.isConfigured) {
      return null;
    }
    return _supabaseDataSource ??= SupabasePostsDataSource(
      Supabase.instance.client,
    );
  }

  @override
  Stream<PostsResEntity> watch() {
    return _nots$.stream;
  }

  @override
  Future<ExecuteGuard<void>> getPosts({
    required int page,
    String? type,
    int? userId,
  }) async {
    try {
      final supabase = _supabase;
      if (supabase == null) {
        return const .failure(
          errorInfo: ErrorInfo(message: 'Supabase غير مهيأ'),
        );
      }
      final postsResEntity = PostsResModel(
        posts: await supabase.getPosts(page: page, type: type, userId: userId),
      ).toEntity();
      _nots$.add(
        postsResEntity.copyWith(
          posts: page == 1
              ? postsResEntity.posts
              : [..._nots$.value.posts, ...postsResEntity.posts],
        ),
      );
      return .success(data: null);
    } catch (error) {
      return .failure(errorInfo: ErrorHandler.handle(error: error));
    }
  }

  @override
  Future<ExecuteGuard<PostModel?>> createPost({
    required CreatePostModel createPostReqBody,
    List<XFile>? mediaFiles,
  }) async {
    final supabase = _supabase;
    if (supabase == null) {
      return const .failure(errorInfo: ErrorInfo(message: 'Supabase غير مهيأ'));
    }
    try {
      return .success(data: await supabase.createPost(createPostReqBody));
    } catch (error) {
      return .failure(errorInfo: ErrorHandler.handle(error: error));
    }
  }

  @override
  Future<ExecuteGuard<void>> toggleLike({
    required ToggleLikeReqBody toggleLikeReqBody,
  }) async {
    final previous = _nots$.value;
    final supabase = _supabase;
    try {
      _nots$.add(
        _nots$.value.copyWith(
          posts: _nots$.value.posts.map((post) {
            if (post.postable?.id == toggleLikeReqBody.likeableId) {
              final isLiked = !(post.postable?.isLike ?? false);
              final currentLikes = post.postable?.likesCount ?? 0;
              return post.copyWith(
                postable: post.postable?.copyWith(
                  isLike: isLiked,
                  likesCount: isLiked
                      ? currentLikes + 1
                      : (currentLikes - 1).clamp(0, 999999),
                ),
              );
            }
            return post;
          }).toList(),
        ),
      );
      if (supabase == null) {
        throw StateError('Supabase is not configured');
      }
      final id = toggleLikeReqBody.likeableId;
      if (id == null) {
        return const .failure(
          errorInfo: ErrorInfo(message: 'معرّف المنشور مطلوب'),
        );
      }
      await supabase.toggleLike(id);
      return const .success(data: null);
    } catch (error) {
      _nots$.add(
        _nots$.value.copyWith(
          posts: _nots$.value.posts.map((post) {
            if (post.postable?.id != toggleLikeReqBody.likeableId) {
              return post;
            }
            final originalIndex = previous.posts.indexWhere(
              (p) => p.id == post.id,
            );
            if (originalIndex == -1) {
              return post;
            }
            return post.copyWith(
              postable: previous.posts[originalIndex].postable,
            );
          }).toList(),
        ),
      );
      return .failure(errorInfo: ErrorHandler.handle(error: error));
    }
  }

  @override
  Future<ExecuteGuard<void>> deletePost({required int id}) async {
    try {
      final supabase = _supabase;
      if (supabase == null) {
        return const .failure(
          errorInfo: ErrorInfo(message: 'Supabase غير مهيأ'),
        );
      }
      await supabase.deletePost(id);
      return const .success(data: null);
    } catch (error) {
      return .failure(errorInfo: ErrorHandler.handle(error: error));
    }
  }
}
