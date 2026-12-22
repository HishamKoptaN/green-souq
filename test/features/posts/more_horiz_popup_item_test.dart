import 'package:material_ui/material_ui.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:green/features/posts/posts/present/view/widgets/post/custom_more_horiz_popup.dart';

void main() {
  testWidgets('renders the title and an svg icon', (tester) async {
    await tester.pumpWidget(
      ScreenUtilInit(
        designSize: const Size(375, 812),
        builder: (_, _) {
          return const MaterialApp(
            home: Scaffold(
              body: MoreHorizPopupPostItem(
                iconPath: 'assets/icons/cart.svg',
                title: 'إبلاغ',
              ),
            ),
          );
        },
      ),
    );
    await tester.pump();

    expect(find.text('إبلاغ'), findsOneWidget);
    expect(find.byType(SvgPicture), findsOneWidget);
  });
}
