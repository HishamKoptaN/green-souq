import 'package:material_ui/material_ui.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:green/core/utils/extensions/locale_extensions.dart';

void main() {
  testWidgets('falls back to Arabic when no language bloc is provided', (
    tester,
  ) async {
    late BuildContext ctx;
    await tester.pumpWidget(
      MaterialApp(
        home: Builder(
          builder: (context) {
            ctx = context;
            return const SizedBox();
          },
        ),
      ),
    );

    expect(ctx.currentLocale, const Locale('ar'));
  });
}
