import 'package:material_ui/material_ui.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:green/features/test_screen/widgets/engineer_card.dart';
import 'package:green/features/test_screen/widgets/store_card.dart';

Widget wrap(Widget child) {
  return ScreenUtilInit(
    designSize: const Size(375, 812),
    builder: (_, _) {
      return MaterialApp(home: Scaffold(body: SingleChildScrollView(child: child)));
    },
  );
}

void main() {
  testWidgets('renders an engineer card', (tester) async {
    await tester.pumpWidget(
      wrap(
        EngineerCard(
          initials: 'م و',
          name: 'مهندس الواحة',
          role: 'مهندس',
          distance: '2 كم',
          statusText: 'متاح',
          phone: '0123',
          isVerified: true,
          onToast: (_) {},
        ),
      ),
    );

    expect(find.text('مهندس الواحة'), findsOneWidget);
    expect(find.text('2 كم'), findsOneWidget);
  });

  testWidgets('renders a store card when the search matches', (tester) async {
    await tester.pumpWidget(
      wrap(
        StoreCard(
          title: 'متجر الواحة',
          category: 'بذور',
          distance: '1 كم',
          rating: 4.5,
          imageIcon: Icons.store,
          searchQuery: 'واحة',
          onReview: () {},
          onToast: (_) {},
        ),
      ),
    );

    expect(find.text('متجر الواحة'), findsOneWidget);
  });

  testWidgets('hides a store card when the search does not match', (
    tester,
  ) async {
    await tester.pumpWidget(
      wrap(
        StoreCard(
          title: 'متجر الواحة',
          category: 'بذور',
          distance: '1 كم',
          rating: 4.5,
          imageIcon: Icons.store,
          searchQuery: 'غيرمطابق',
          onReview: () {},
          onToast: (_) {},
        ),
      ),
    );

    expect(find.text('متجر الواحة'), findsNothing);
  });
}
