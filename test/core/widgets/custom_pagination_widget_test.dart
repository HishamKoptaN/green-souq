import 'package:material_ui/material_ui.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:green/core/widgets/custom_pagination_widget.dart';

void main() {
  testWidgets('calls the callback when scrolling near the bottom', (
    tester,
  ) async {
    var reached = 0;
    await tester.pumpWidget(
      MaterialApp(
        home: CustomPaginationWidget(
          bottomReachedCallback: () => reached++,
          slivers: [
            SliverList(
              delegate: SliverChildBuilderDelegate(
                (_, index) => SizedBox(
                  height: 200,
                  child: Text('item-$index'),
                ),
                childCount: 20,
              ),
            ),
          ],
        ),
      ),
    );

    await tester.fling(
      find.byType(CustomScrollView),
      const Offset(0, -3000),
      5000,
    );
    await tester.pumpAndSettle();

    expect(reached, greaterThan(0));
  });
}
