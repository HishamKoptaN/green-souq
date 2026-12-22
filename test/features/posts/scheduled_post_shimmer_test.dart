import 'package:material_ui/material_ui.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:green/features/posts/posts/present/view/widgets/create_post_widgets/scheduled/scheduled_post_shimmer.dart';

void main() {
  testWidgets('renders an empty padded placeholder', (tester) async {
    await tester.pumpWidget(
      const MaterialApp(
        home: Scaffold(body: ScheduledPostShimmerCard()),
      ),
    );

    expect(find.byType(ScheduledPostShimmerCard), findsOneWidget);
    final padding = tester.widget<Padding>(find.byType(Padding).first);
    expect(
      padding.padding,
      const EdgeInsets.symmetric(vertical: 10),
    );
  });
}
