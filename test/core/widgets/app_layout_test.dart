import 'package:material_ui/material_ui.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:green/core/widgets/layouts/app_layout.dart';

void main() {
  testWidgets('renders the body without an app bar when disabled', (
    tester,
  ) async {
    await tester.pumpWidget(
      const MaterialApp(
        home: AppLayout(
          route: 'عنوان',
          body: Text('المحتوى'),
          showAppBar: false,
        ),
      ),
    );

    expect(find.text('المحتوى'), findsOneWidget);
    expect(find.byType(AppBar), findsNothing);
  });

  testWidgets('renders the app bar with title and back arrow', (tester) async {
    await tester.pumpWidget(
      const MaterialApp(
        home: AppLayout(
          route: 'عنوان',
          body: Text('المحتوى'),
          showAppBar: true,
        ),
      ),
    );

    expect(find.byType(AppBar), findsOneWidget);
    expect(find.byIcon(Icons.arrow_back), findsOneWidget);
    expect(find.byIcon(Icons.language), findsOneWidget);
  });

  testWidgets('hides the back arrow when disabled', (tester) async {
    await tester.pumpWidget(
      const MaterialApp(
        home: AppLayout(
          route: 'عنوان',
          body: Text('المحتوى'),
          showAppBar: true,
          backArow: false,
        ),
      ),
    );

    expect(find.byIcon(Icons.arrow_back), findsNothing);
  });

  testWidgets('back arrow pops the current route', (tester) async {
    await tester.pumpWidget(
      MaterialApp(
        home: Builder(
          builder: (context) {
            return Scaffold(
              body: TextButton(
                onPressed: () {
                  Navigator.of(context).push(
                    MaterialPageRoute<void>(
                      builder: (_) => const AppLayout(
                        route: 'عنوان',
                        body: Text('المحتوى'),
                        showAppBar: true,
                      ),
                    ),
                  );
                },
                child: const Text('افتح'),
              ),
            );
          },
        ),
      ),
    );

    await tester.tap(find.text('افتح'));
    await tester.pumpAndSettle();
    expect(find.text('المحتوى'), findsOneWidget);

    await tester.tap(find.byIcon(Icons.arrow_back));
    await tester.pumpAndSettle();
    expect(find.text('المحتوى'), findsNothing);
    expect(find.text('افتح'), findsOneWidget);
  });
}
