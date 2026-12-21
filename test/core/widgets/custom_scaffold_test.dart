import 'package:material_ui/material_ui.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:green/core/widgets/custom_scaffold.dart';

Widget wrap(Widget child) {
  return ScreenUtilInit(
    designSize: const Size(375, 812),
    builder: (_, _) {
      return MaterialApp(home: child);
    },
  );
}

void main() {
  testWidgets('renders the body inside a non-scrolling scaffold', (
    tester,
  ) async {
    await tester.pumpWidget(
      wrap(const CustomScaffold(body: Text('محتوى'))),
    );

    expect(find.text('محتوى'), findsOneWidget);
    expect(find.byType(SingleChildScrollView), findsNothing);
  });

  testWidgets('wraps the body in a scroll view when requested', (
    tester,
  ) async {
    await tester.pumpWidget(
      wrap(const CustomScaffold(scroll: true, body: Text('قابل للتمرير'))),
    );

    expect(find.text('قابل للتمرير'), findsOneWidget);
    expect(find.byType(SingleChildScrollView), findsOneWidget);
  });

  testWidgets('renders app bar, drawer handle and bottom navigation', (
    tester,
  ) async {
    await tester.pumpWidget(
      wrap(
        CustomScaffold(
          appBar: AppBar(title: const Text('العنوان')),
          drawer: const Drawer(child: Text('درج')),
          body: const Text('محتوى'),
          bottomNavigationBar: BottomNavigationBar(
            items: const [
              BottomNavigationBarItem(icon: Icon(Icons.home), label: 'الرئيسية'),
              BottomNavigationBarItem(icon: Icon(Icons.person), label: 'حسابي'),
            ],
          ),
        ),
      ),
    );

    expect(find.text('العنوان'), findsOneWidget);
    final scaffold = tester.widget<Scaffold>(find.byType(Scaffold));
    expect(scaffold.drawer, isNotNull);
    expect(find.byType(BottomNavigationBar), findsOneWidget);
  });

  testWidgets('applies the background color', (tester) async {
    await tester.pumpWidget(
      wrap(
        CustomScaffold(
          backgroundColor: const Color(0xFF112233),
          body: const SizedBox(),
        ),
      ),
    );

    final scaffold = tester.widget<Scaffold>(find.byType(Scaffold));
    expect(scaffold.backgroundColor, const Color(0xFF112233));
  });
}
