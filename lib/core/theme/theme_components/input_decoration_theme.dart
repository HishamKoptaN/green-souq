import 'package:material_ui/material_ui.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

/// حقول الإدخال تُبنى من مخطط الألوان الصريح حتى لا تقع في مخطط الثيم
/// الاحتياطي الفاتح عند إنشائها قبل MaterialApp.
InputDecorationTheme inputDecorationTheme({
  required ColorScheme colorScheme,
  required TextTheme textTheme,
}) {
  final border = OutlineInputBorder(borderRadius: .circular(8.r));
  return InputDecorationTheme(
    filled: true,
    fillColor: colorScheme.surfaceContainerLowest,
    hintStyle: textTheme.bodySmall?.copyWith(
      overflow: .ellipsis,
      color: colorScheme.outline,
    ),
    suffixIconConstraints: BoxConstraints(
      minHeight: 40.h,
      minWidth: 40.w,
      maxHeight: 40.h,
      maxWidth: 40.w,
    ),
    prefixStyle: textTheme.bodyMedium?.copyWith(
      fontSize: 10.r,
      color: colorScheme.onSurface,
    ),
    contentPadding: .symmetric(vertical: 14.h, horizontal: 16.w),
    border: border.copyWith(borderSide: .none),
    enabledBorder: border.copyWith(
      borderSide: BorderSide(color: colorScheme.outlineVariant),
    ),
    focusedBorder: border.copyWith(
      borderSide: BorderSide(color: colorScheme.primary),
    ),
  );
}
