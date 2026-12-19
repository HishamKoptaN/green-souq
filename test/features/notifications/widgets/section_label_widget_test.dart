import 'package:material_ui/material_ui.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:green/features/notifications/present/view/widgets/section_label_widget.dart';

void main() {
  testWidgets('renders the section label text', (tester) async {
    await tester.pumpWidget(
      ScreenUtilInit(
        designSize: const Size(375, 812),
        builder: (_, _) {
          return const MaterialApp(
            home: Scaffold(body: SectionLabelWidget(text: 'اليوم')),
          );
        },
      ),
    );

    expect(find.text('اليوم'), findsOneWidget);
  });
}
