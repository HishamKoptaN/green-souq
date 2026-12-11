import 'package:material_ui/material_ui.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:green/core/theme/themes/dark_theme.dart';

Widget _buildApp() => const ScreenUtilInit(
      designSize: Size(360, 690),
      builder: _emptyBuilder,
    );

Widget _emptyBuilder(BuildContext context, Widget? child) => const SizedBox();

void main() {
  group('DarkTheme', () {
    testWidgets('returns a dark Material theme', (tester) async {
      await tester.pumpWidget(_buildApp());

      final theme = darkTheme();
      expect(theme.brightness, Brightness.dark);
      expect(theme.useMaterial3, isTrue);
    });

    testWidgets('uses the dark color scheme surfaces', (tester) async {
      await tester.pumpWidget(_buildApp());

      final theme = darkTheme();
      expect(theme.colorScheme.brightness, Brightness.dark);
      expect(theme.scaffoldBackgroundColor, theme.colorScheme.surface);
      expect(theme.cardTheme.color, theme.colorScheme.surfaceContainerLow);
    });

    testWidgets('builds input decoration from the dark color scheme', (
      tester,
    ) async {
      await tester.pumpWidget(_buildApp());

      final theme = darkTheme();
      expect(
        theme.inputDecorationTheme.fillColor,
        theme.colorScheme.surfaceContainerLowest,
      );
      expect(
        theme.inputDecorationTheme.focusedBorder?.borderSide.color,
        theme.colorScheme.primary,
      );
    });
  });
}
