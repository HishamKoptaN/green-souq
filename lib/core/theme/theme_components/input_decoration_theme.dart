import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

InputDecorationTheme inputDecorationTheme({required ColorScheme colorScheme}) {
  final textTheme = ThemeData(colorScheme: colorScheme).textTheme;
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
    border: OutlineInputBorder(borderRadius: .circular(8.r), borderSide: .none),
  );
}
