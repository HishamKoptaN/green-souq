import 'package:material_ui/material_ui.dart';
import 'package:flutter/services.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

AppBarTheme appBarTheme({required ColorScheme colorScheme}) {
  return AppBarTheme(
    toolbarHeight: 56.h,
    leadingWidth: 50.w,
    titleSpacing: 16.w,
    actionsPadding: .symmetric(horizontal: 10.w),
    iconTheme: IconThemeData(size: 30.r, opticalSize: 30.r),
    actionsIconTheme: IconThemeData(size: 22.r),
    systemOverlayStyle: colorScheme.brightness == .dark
        ? SystemUiOverlayStyle.light
        : SystemUiOverlayStyle.dark,
    shape: RoundedRectangleBorder(
      borderRadius: .only(
        bottomLeft: .circular(6.r),
        bottomRight: .circular(6.r),
      ),
    ),
  );
}
