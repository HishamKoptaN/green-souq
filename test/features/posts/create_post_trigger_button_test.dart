import 'package:material_ui/material_ui.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:green/features/posts/posts/present/view/widgets/create_post_widgets/buttons/create_post_trigger_button.dart';

void main() {
  testWidgets('renders the icon in the given color and the label', (
    tester,
  ) async {
    await tester.pumpWidget(
      ScreenUtilInit(
        designSize: const Size(375, 812),
        builder: (_, _) {
          return const MaterialApp(
            home: Scaffold(
              body: CreatePostTriggerButton(
                icon: Icons.photo_library,
                label: 'ألبوم صور',
                color: Colors.green,
              ),
            ),
          );
        },
      ),
    );

    expect(find.text('ألبوم صور'), findsOneWidget);
    final icon = tester.widget<Icon>(find.byIcon(Icons.photo_library));
    expect(icon.color, Colors.green);
  });
}
