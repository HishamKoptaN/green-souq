import 'package:error_handler/error_handler.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:green/features/posts/posts/data/models/create_post_body.dart';
import 'package:green/features/posts/posts/data/models/toggle_like_req_body.dart';
import 'package:green/features/posts/posts/data/repo_impl/posts_repo_impl.dart';

void main() {
  test('watch emits a seeded empty posts entity', () async {
    final repo = PostsRepoImpl();

    final first = await repo.watch().first;

    expect(first.posts, isEmpty);
  });

  test('getPosts fails when Supabase is not configured', () async {
    final repo = PostsRepoImpl();

    final result = await repo.getPosts(page: 1);

    expect(result, isA<Failure<void>>());
  });

  test('createPost fails when Supabase is not configured', () async {
    final repo = PostsRepoImpl();

    final result = await repo.createPost(
      createPostReqBody: const CreatePostModel(content: 'مرحبا'),
    );

    expect(result, isA<Failure<dynamic>>());
  });

  test('deletePost fails when Supabase is not configured', () async {
    final repo = PostsRepoImpl();

    final result = await repo.deletePost(id: 1);

    expect(result, isA<Failure<void>>());
  });

  test(
    'toggleLike fails and rolls back when Supabase is not configured',
    () async {
      final repo = PostsRepoImpl();

      final result = await repo.toggleLike(
        toggleLikeReqBody: const ToggleLikeReqBody(likeableId: 1),
      );

      expect(result, isA<Failure<void>>());
      final current = await repo.watch().first;
      expect(current.posts, isEmpty);
    },
  );
}
