import 'package:flutter_test/flutter_test.dart';
import 'package:green/features/posts/posts/data/datasources/supabase_posts_data_source.dart';

void main() {
  test('maps a Supabase row into the post model used by the UI', () {
    final post = SupabasePostsDataSource.mapPost(
      {
        'id': 12,
        'type': 'social',
        'content': 'محصول جديد',
        'created_at': '2026-12-05T10:00:00Z',
        'author': {'id': 7, 'name': 'مزارع', 'type': 'farmer', 'avatar': null},
        'media': const [],
        'likes_count': 3,
        'comments_count': 2,
        'shares_count': 1,
      },
      const {12},
    );

    expect(post.id, 12);
    expect(post.type, 'social');
    expect(post.author?.name, 'مزارع');
    expect(post.postable?.content, 'محصول جديد');
    expect(post.postable?.likesCount, 3);
    expect(post.postable?.cmntsCount, 2);
    expect(post.postable?.sharesCount, 1);
    expect(post.postable?.isLike, isTrue);
  });

  test('marks a post as not liked when absent from the liked set', () {
    final post = SupabasePostsDataSource.mapPost({
      'id': 5,
      'author': {'id': 1},
      'media': const [],
      'likes_count': 0,
    }, const {});
    expect(post.postable?.isLike, isFalse);
    expect(post.postable?.likesCount, 0);
  });
}
