import 'package:material_ui/material_ui.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:green/core/localization/app_localization_setup.dart';
import 'package:green/core/widgets/custom_text_form_field.dart';

Widget wrap(Widget child) {
  return MaterialApp(
    locale: const Locale('ar'),
    supportedLocales: AppLocalizationSetup.supportedLocales,
    localizationsDelegates: AppLocalizationSetup.localizationDelegates,
    home: Scaffold(body: child),
  );
}

void main() {
  testWidgets('renders the hint and writes into the controller', (
    tester,
  ) async {
    final controller = TextEditingController();
    addTearDown(controller.dispose);

    await tester.pumpWidget(
      wrap(CustomTextFormField(controller: controller, hintText: 'اكتب هنا')),
    );
    await tester.pump();

    expect(find.text('اكتب هنا'), findsOneWidget);

    await tester.enterText(find.byType(TextFormField), 'مرحبًا');
    await tester.pump();

    expect(controller.text, 'مرحبًا');
  });
}
