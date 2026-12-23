import 'package:material_ui/material_ui.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:green/core/theme/extensions/theme_ext.dart';

Widget probe(ThemeData theme, void Function(BuildContext context) onBuild) {
  return MaterialApp(
    theme: theme,
    home: Builder(
      builder: (context) {
        onBuild(context);
        return const SizedBox();
      },
    ),
  );
}

void main() {
  testWidgets('exposes the theme and its parts', (tester) async {
    final theme = ThemeData(
      colorScheme: ColorScheme.fromSeed(seedColor: const Color(0xFF16834B)),
      brightness: Brightness.light,
    );
    late BuildContext ctx;
    await tester.pumpWidget(probe(theme, (c) => ctx = c));

    expect(ctx.theme.colorScheme, theme.colorScheme);
    expect(ctx.colorScheme, theme.colorScheme);
    expect(ctx.textTheme.bodyMedium, isNotNull);
  });

  testWidgets('reports light brightness', (tester) async {
    late BuildContext ctx;
    await tester.pumpWidget(
      probe(
        ThemeData(brightness: Brightness.light),
        (c) => ctx = c,
      ),
    );

    expect(ctx.isLight, isTrue);
    expect(ctx.isDark, isFalse);
  });

  testWidgets('reports dark brightness', (tester) async {
    late BuildContext ctx;
    await tester.pumpWidget(
      probe(
        ThemeData(brightness: Brightness.dark),
        (c) => ctx = c,
      ),
    );

    expect(ctx.isDark, isTrue);
    expect(ctx.isLight, isFalse);
  });
}
