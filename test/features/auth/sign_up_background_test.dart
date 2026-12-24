import 'package:material_ui/material_ui.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:green/features/auth/sign_up/present/views/widgets/sign_up_background.dart';

void main() {
  testWidgets('renders its child in a full-size box', (tester) async {
    await tester.pumpWidget(
      const MaterialApp(
        home: SignInBackground(child: Text('محتوى الخلفية')),
      ),
    );

    expect(find.text('محتوى الخلفية'), findsOneWidget);
    final box = tester.widget<SizedBox>(find.byType(SizedBox));
    expect(box.width, double.infinity);
    expect(box.height, double.infinity);
    expect(find.byType(IntrinsicHeight), findsOneWidget);
  });
}
