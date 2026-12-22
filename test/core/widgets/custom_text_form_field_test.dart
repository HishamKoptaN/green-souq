import 'package:material_ui/material_ui.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:green/core/localization/app_localization_setup.dart';
import 'package:green/core/widgets/forms/custom_text_form_field.dart';

Widget wrap(Widget child) {
  return MaterialApp(
    locale: const Locale('ar'),
    supportedLocales: AppLocalizationSetup.supportedLocales,
    localizationsDelegates: AppLocalizationSetup.localizationDelegates,
    home: Scaffold(body: child),
  );
}

void main() {
  testWidgets('renders label and hint', (tester) async {
    await tester.pumpWidget(
      wrap(
        const CustomTextFormField(
          labelText: 'الاسم',
          hintText: 'اكتب اسمك',
        ),
      ),
    );
    await tester.pump();

    expect(find.text('الاسم'), findsOneWidget);
    expect(find.text('اكتب اسمك'), findsOneWidget);
  });

  testWidgets('seeds initial value and reports changes', (tester) async {
    final changes = <String>[];
    await tester.pumpWidget(
      wrap(
        CustomTextFormField(
          initialValue: 'قيمة',
          onChanged: changes.add,
        ),
      ),
    );
    await tester.pump();

    expect(find.text('قيمة'), findsOneWidget);

    await tester.enterText(find.byType(TextFormField), 'جديد');
    await tester.pump();
    expect(changes, ['جديد']);
  });

  testWidgets('applies input formatters', (tester) async {
    await tester.pumpWidget(
      wrap(
        CustomTextFormField(
          inputFormatters: [FilteringTextInputFormatter.digitsOnly],
        ),
      ),
    );
    await tester.pump();

    await tester.enterText(find.byType(TextFormField), 'a1b2');
    await tester.pump();
    expect(find.text('12'), findsOneWidget);
  });

  testWidgets('validates through a surrounding form', (tester) async {
    final formKey = GlobalKey<FormState>();
    await tester.pumpWidget(
      wrap(
        Form(
          key: formKey,
          child: CustomTextFormField(
            validator: (value) =>
                (value == null || value.isEmpty) ? 'مطلوب' : null,
          ),
        ),
      ),
    );
    await tester.pump();

    expect(formKey.currentState!.validate(), isFalse);
    await tester.pump();
    expect(find.text('مطلوب'), findsOneWidget);
  });
}
