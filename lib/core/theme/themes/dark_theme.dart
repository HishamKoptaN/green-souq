import 'package:cupertino_ui/cupertino_ui.dart';
import 'package:material_ui/material_ui.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../dimensions.dart';
import '../theme_components/app_bar_theme.dart';
import '../theme_components/bottom_sheet_theme.dart';
import '../theme_components/checkbox_theme.dart';
import '../theme_components/dialog_theme_data.dart';
import '../theme_components/input_decoration_theme.dart';
import '../theme_components/snackbar_theme.dart';
import '../theme_components/switch_theme_data.dart';

/// ثيم ليلي مكتمل العناصر؛ يُبنى من colorScheme الخاص به لا من سياق خارجي،
/// حتى لا تتسرب ألوان الثيم الفاتح الاحتياطي إلى حقول الإدخال والبطاقات.
ThemeData darkTheme() {
  final colorScheme = ColorScheme.fromSeed(
    seedColor: const Color(0xFF16834B),
    brightness: .dark,
  );
  final textTheme = ThemeData(
    useMaterial3: true,
    colorScheme: colorScheme,
  ).textTheme;

  return ThemeData(
    useMaterial3: true,
    colorScheme: colorScheme,
    brightness: .dark,
    scaffoldBackgroundColor: colorScheme.surface,
    primaryColor: colorScheme.primary,
    appBarTheme: appBarTheme(colorScheme: colorScheme),
    pageTransitionsTheme: const PageTransitionsTheme(
      builders: {
        .android: ZoomPageTransitionsBuilder(),
        .iOS: CupertinoPageTransitionsBuilder(),
      },
    ),
    cardTheme: CardThemeData(
      color: colorScheme.surfaceContainerLow,
      elevation: 0,
      margin: .all(8.r),
      shape: RoundedRectangleBorder(
        borderRadius: .circular(12.r),
        side: BorderSide(color: colorScheme.outlineVariant),
      ),
      shadowColor: colorScheme.shadow.withValues(alpha: .25),
    ),
    inputDecorationTheme: inputDecorationTheme(
      colorScheme: colorScheme,
      textTheme: textTheme,
    ),
    outlinedButtonTheme: OutlinedButtonThemeData(
      style: OutlinedButton.styleFrom(
        padding: .symmetric(vertical: 2.h, horizontal: 6.w),
        shape: RoundedRectangleBorder(borderRadius: .circular(8.r)),
        side: BorderSide(color: colorScheme.outline),
        foregroundColor: colorScheme.primary,
        iconAlignment: .end,
      ),
    ),
    bottomSheetTheme: bottomSheetTheme(colorScheme: colorScheme),
    dialogTheme: dialogThemeData(colorScheme: colorScheme, textTheme: textTheme),
    snackBarTheme: snackBarTheme(
      colorScheme: colorScheme,
      textTheme: textTheme,
    ),
    switchTheme: switchThemeData(colorScheme: colorScheme),
    checkboxTheme: checkboxTheme(colorScheme: colorScheme),
    filledButtonTheme: FilledButtonThemeData(
      style: ButtonStyle(
        textStyle: .all(
          textTheme.labelLarge?.copyWith(
            color: colorScheme.onPrimary,
            fontWeight: .bold,
          ),
        ),
        iconAlignment: .end,
        minimumSize: .all(Size(.infinity, 50.h)),
        maximumSize: .all(Size(.infinity, 50.h)),
        fixedSize: .all(Size(.infinity, 50.h)),
        tapTargetSize: .padded,
        shape: WidgetStatePropertyAll(
          RoundedRectangleBorder(
            borderRadius: .circular(AppDimensions.defaultRadius.r),
          ),
        ),
        foregroundColor: WidgetStateProperty.resolveWith((states) {
          if (states.contains(WidgetState.disabled)) {
            return colorScheme.onPrimary.withValues(alpha: .70);
          }
          return colorScheme.onPrimary;
        }),
        backgroundColor: WidgetStateProperty.resolveWith((states) {
          if (states.contains(WidgetState.disabled)) {
            return colorScheme.primary.withValues(alpha: .35);
          }
          return colorScheme.primary;
        }),
      ),
    ),
  );
}
