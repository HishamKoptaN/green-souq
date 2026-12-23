import 'package:material_ui/material_ui.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:green/core/utils/constants.dart';

void main() {
  testWidgets('padding constants resolve with screen util sizes', (
    tester,
  ) async {
    await tester.pumpWidget(
      ScreenUtilInit(
        designSize: const Size(375, 812),
        builder: (_, _) => const SizedBox(),
      ),
    );

    expect(AppPadding.defaultSize, greaterThan(0));
    expect(AppPadding.all16, EdgeInsets.all(AppPadding.defaultSize));
    expect(AppPadding.horizontal.right, greaterThan(0));
    expect(AppPadding.pagePadding.top, greaterThan(0));
    expect(AppPadding.internalChildSymmetric.left, greaterThan(0));
  });
}
