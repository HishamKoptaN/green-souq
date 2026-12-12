import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:green/core/widgets/forms/custom_phone_form_field.dart';
import 'package:material_ui/material_ui.dart';

Widget _wrap(Widget child) {
  return ScreenUtilInit(
    designSize: const Size(375, 812),
    builder: (_, _) {
      return MaterialApp(home: Scaffold(body: child));
    },
  );
}

void main() {
  testWidgets('shows Egypt dial code by default and emits national number', (
    tester,
  ) async {
    final captured = <PhoneNumber>[];

    await tester.pumpWidget(
      _wrap(
        CustomPhoneFormField(
          labelText: 'رقم الهاتف',
          isRequired: true,
          onChanged: captured.add,
        ),
      ),
    );
    await tester.pump();

    expect(find.text('رقم الهاتف'), findsOneWidget);
    expect(find.text('+20'), findsOneWidget);
    expect(find.byType(TextFormField), findsOneWidget);

    await tester.enterText(find.byType(TextFormField), '01012345678');
    await tester.pump();

    expect(captured, isNotEmpty);
    final phone = captured.last;
    expect(phone.countryCode, '+20');
    expect(phone.countryISOCode, 'EG');
    expect(phone.number, '1012345678');
    expect(phone.completeNumber, '+201012345678');
    expect(phone.isValidNumber(), isTrue);
  });

  testWidgets('picking another country updates the dial code', (tester) async {
    final captured = <PhoneNumber>[];

    await tester.pumpWidget(
      _wrap(
        CustomPhoneFormField(
          labelText: 'رقم الهاتف',
          isRequired: true,
          onChanged: captured.add,
        ),
      ),
    );
    await tester.pump();

    await tester.tap(find.text('+20'));
    await tester.pumpAndSettle();

    expect(find.text('اختر رمز الدولة'), findsOneWidget);

    await tester.tap(find.text('السعودية'));
    await tester.pumpAndSettle();

    expect(find.text('+966'), findsOneWidget);

    await tester.enterText(find.byType(TextFormField), '512345678');
    await tester.pump();

    expect(captured.last.countryCode, '+966');
    expect(captured.last.completeNumber, '+966512345678');
  });

  test('parse of complete number format', () {
    const phone = PhoneNumber(
      countryCode: '+20',
      number: '1012345678',
      countryISOCode: 'EG',
    );

    expect(phone.completeNumber, '+201012345678');
    expect(phone.isValidNumber(), isTrue);
  });
}
