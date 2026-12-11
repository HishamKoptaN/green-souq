import 'package:material_ui/material_ui.dart';

import '../extensions/theme_ext.dart';

ThemeData authlightTheme({required BuildContext context}) {
  return context.theme.copyWith(
    textButtonTheme: TextButtonThemeData(
      style: TextButton.styleFrom(
        foregroundColor: context.colorScheme.onPrimary,
      ),
    ),
  );
}
