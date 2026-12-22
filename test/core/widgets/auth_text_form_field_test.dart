import 'package:material_ui/material_ui.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:green/core/localization/app_localization_setup.dart';
import 'package:green/core/widgets/forms/auth_text_form_field.dart';

Widget wrap(Widget child) {
  return ScreenUtilInit(
    designSize: const Size(375, 812),
    builder: (_, _) {
      return MaterialApp(
        locale: const Locale('ar'),
        supportedLocales: AppLocalizationSetup.supportedLocales,
        localizationsDelegates: AppLocalizationSetup.localizationDelegates,
        home: Scaffold(body: child),
      );
    },
  );
}

void main() {
  testWidgets('renders label, required tag and hint', (tester) async {
    await tester.pumpWidget(
      wrap(
        const CustomAuthTextFormField(
          labelText: 'البريد',
          hintText: 'أدخل بريدك',
          isRequired: true,
        ),
      ),
    );
    await tester.pump();

    expect(find.text('البريد'), findsOneWidget);
    expect(find.text('مطلوب'), findsOneWidget);
    expect(find.text('أدخل بريدك'), findsOneWidget);
  });

  testWidgets('uses the provided controller and reports changes', (
    tester,
  ) async {
    final controller = TextEditingController();
    addTearDown(controller.dispose);
    final changes = <String>[];

    await tester.pumpWidget(
      wrap(
        CustomAuthTextFormField(
          controller: controller,
          labelText: 'الاسم',
          onChanged: changes.add,
        ),
      ),
    );
    await tester.pump();

    await tester.enterText(find.byType(TextFormField), 'أحمد');
    await tester.pump();

    expect(controller.text, 'أحمد');
    expect(changes, ['أحمد']);
  });

  testWidgets('seeds an internal controller from initialValue', (
    tester,
  ) async {
    await tester.pumpWidget(
      wrap(
        const CustomAuthTextFormField(
          initialValue: 'قيمة أولية',
          labelText: 'حقل',
        ),
      ),
    );
    await tester.pump();

    expect(find.text('قيمة أولية'), findsOneWidget);
  });

  testWidgets('obscures the text when requested', (tester) async {
    await tester.pumpWidget(
      wrap(
        const CustomAuthTextFormField(
          labelText: 'كلمة المرور',
          obscureText: true,
        ),
      ),
    );
    await tester.pump();

    final editable = tester.widget<EditableText>(
      find.byType(EditableText),
    );
    expect(editable.obscureText, isTrue);
  });

  testWidgets('validates through a surrounding form', (tester) async {
    final formKey = GlobalKey<FormState>();
    await tester.pumpWidget(
      wrap(
        Form(
          key: formKey,
          child: CustomAuthTextFormField(
            labelText: 'رقم',
            validator: (value) =>
                (value == null || value.isEmpty) ? 'مطلوب' : null,
          ),
        ),
      ),
    );
    await tester.pump();

    expect(formKey.currentState!.validate(), isFalse);
    await tester.pump();
    expect(find.text('مطلوب'), findsWidgets);
  });
}
