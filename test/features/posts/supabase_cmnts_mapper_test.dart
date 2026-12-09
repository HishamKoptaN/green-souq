import 'package:flutter_test/flutter_test.dart';
import 'package:green/features/posts/cmnts/data/datasources/supabase_cmnts_data_source.dart';

void main() {
  test('maps a Supabase comment row into the comment model used by the UI', () {
    final cmnt = SupabaseCmntsDataSource.mapComment(
      {
        'id': 9,
        'post_id': 12,
        'user_id': 'uid-1',
        'comment': 'سعر ممتاز',
        'author': {'id': 3, 'name': 'مزارع', 'type': 'farmer', 'avatar': null},
        'created_at': '2026-12-05T10:00:00Z',
      },
      viewerUid: 'uid-1',
    );

    expect(cmnt.id, 9);
    expect(cmnt.comment, 'سعر ممتاز');
    expect(cmnt.author?.name, 'مزارع');
    expect(cmnt.isAuthor, isTrue);
  });

  test('marks a comment as not owned when the viewer is another user', () {
    final cmnt = SupabaseCmntsDataSource.mapComment({
      'id': 4,
      'user_id': 'uid-2',
      'comment': 'هل متوفر؟',
    }, viewerUid: 'uid-1');

    expect(cmnt.isAuthor, isFalse);
    expect(cmnt.author, isNull);
  });
}
