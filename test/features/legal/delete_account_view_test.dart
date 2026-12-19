import 'package:material_ui/material_ui.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:green/features/legal/present/views/delete_account_view.dart';

void main() {
  testWidgets('renders the delete account form and action', (tester) async {
    await tester.pumpWidget(
      ScreenUtilInit(
        designSize: const Size(375, 812),
        builder: (_, _) {
          return const MaterialApp(home: DeleteAccountView());
        },
      ),
    );

    await tester.pump();
    expect(find.byType(DeleteAccountView), findsOneWidget);
    expect(find.byType(Form), findsWidgets);
    expect(find.byType(ElevatedButton), findsWidgets);
  });
}
