import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:green/features/settings/present/views/mfa_view.dart';
import 'package:material_ui/material_ui.dart';

Widget _wrap(Widget child) {
  return ScreenUtilInit(
    designSize: const Size(375, 812),
    builder: (_, _) {
      return MaterialApp(home: child);
    },
  );
}

void main() {
  testWidgets('shows two-factor title and error without Supabase session', (
    tester,
  ) async {
    await tester.pumpWidget(_wrap(const MfaView()));
    await tester.pumpAndSettle(
      const Duration(milliseconds: 100),
      EnginePhase.sendSemanticsUpdate,
      const Duration(seconds: 20),
    );

    expect(find.text('التحقق بخطوتين'), findsOneWidget);
    expect(find.byType(CircularProgressIndicator), findsNothing);
  });
}
