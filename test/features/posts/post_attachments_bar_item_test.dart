import 'package:material_ui/material_ui.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:green/features/posts/posts/present/view/widgets/create_post_widgets/post_attachments_bar/post_attachments_bar_item.dart';

void main() {
  testWidgets('renders the text, svg icon and click cursor', (tester) async {
    await tester.pumpWidget(
      const MaterialApp(
        home: Scaffold(
          body: PostAttachmentsBarItem(
            text: 'صورة',
            icon: 'assets/icons/cart.svg',
          ),
        ),
      ),
    );
    await tester.pump();

    expect(find.text('صورة'), findsOneWidget);
    expect(find.byType(SvgPicture), findsOneWidget);
    final region = tester.widget<MouseRegion>(
      find.descendant(
        of: find.byType(PostAttachmentsBarItem),
        matching: find.byType(MouseRegion),
      ),
    );
    expect(region.cursor, SystemMouseCursors.click);
  });

  testWidgets('invokes onTap when pressed', (tester) async {
    var tapped = 0;
    await tester.pumpWidget(
      MaterialApp(
        home: Scaffold(
          body: PostAttachmentsBarItem(
            text: 'فيديو',
            icon: 'assets/icons/cart.svg',
            onTap: () => tapped++,
          ),
        ),
      ),
    );
    await tester.pump();

    await tester.tap(find.text('فيديو'));
    expect(tapped, 1);
  });
}
