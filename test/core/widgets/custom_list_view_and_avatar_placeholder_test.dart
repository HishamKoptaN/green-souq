import 'package:material_ui/material_ui.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:green/core/widgets/custom_avater_placholder.dart';
import 'package:green/core/widgets/custom_list_view.dart';

Widget wrap(Widget child) {
  return ScreenUtilInit(
    designSize: const Size(375, 812),
    builder: (_, _) {
      return MaterialApp(home: Scaffold(body: child));
    },
  );
}

void main() {
  testWidgets('CustomAvatarPlaceholder renders a person icon', (tester) async {
    await tester.pumpWidget(wrap(const CustomAvatarPlaceholder()));

    expect(find.byIcon(Icons.person_rounded), findsOneWidget);
  });

  testWidgets('CustomListView renders all items', (tester) async {
    await tester.pumpWidget(
      wrap(
        CustomListView<String>(
          items: const ['a', 'b', 'c'],
          builder: (item) => Text('item-$item'),
          shimmerItem: const SizedBox.shrink(),
          hasMorePages: false,
        ),
      ),
    );

    expect(find.text('item-a'), findsOneWidget);
    expect(find.text('item-b'), findsOneWidget);
    expect(find.text('item-c'), findsOneWidget);
  });

  testWidgets('CustomListView shows the shimmer item when more pages exist', (
    tester,
  ) async {
    await tester.pumpWidget(
      wrap(
        CustomListView<String>(
          items: const ['a'],
          builder: (item) => Text('item-$item'),
          shimmerItem: const Text('loading-more'),
          hasMorePages: true,
        ),
      ),
    );

    expect(find.text('item-a'), findsOneWidget);
    expect(find.text('loading-more'), findsOneWidget);
  });

  testWidgets('CustomListView renders nothing extra for a null items list', (
    tester,
  ) async {
    await tester.pumpWidget(
      wrap(
        CustomListView<String>(
          builder: (item) => Text('item-$item'),
          shimmerItem: const SizedBox.shrink(),
          hasMorePages: false,
        ),
      ),
    );

    expect(find.byType(ListView), findsOneWidget);
    expect(find.textContaining('item-'), findsNothing);
  });
}
