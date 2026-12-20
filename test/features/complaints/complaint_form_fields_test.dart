import 'package:material_ui/material_ui.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:green/features/complaints/present/screens/widgets/complaint_form_fields.dart';

void main() {
  testWidgets('renders fields with errors and updates controllers', (
    tester,
  ) async {
    final titleController = TextEditingController();
    final descriptionController = TextEditingController();
    addTearDown(titleController.dispose);
    addTearDown(descriptionController.dispose);

    await tester.pumpWidget(
      ScreenUtilInit(
        designSize: const Size(375, 812),
        builder: (_, _) {
          return MaterialApp(
            home: Scaffold(
              body: ComplaintFormFields(
                titleController: titleController,
                descriptionController: descriptionController,
                titleError: 'العنوان مطلوب',
                descriptionError: 'الوصف مطلوب',
              ),
            ),
          );
        },
      ),
    );

    expect(find.text('العنوان'), findsOneWidget);
    expect(find.text('الوصف'), findsOneWidget);
    expect(find.text('العنوان مطلوب'), findsOneWidget);
    expect(find.text('الوصف مطلوب'), findsOneWidget);

    await tester.enterText(find.byType(TextField).first, 'شكوى');
    await tester.pump();
    expect(titleController.text, 'شكوى');
  });
}
