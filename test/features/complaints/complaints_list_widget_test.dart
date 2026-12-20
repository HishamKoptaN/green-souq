import 'package:material_ui/material_ui.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:green/features/complaints/domain/entities/complaint_entity.dart';
import 'package:green/features/complaints/present/screens/widgets/complaints_list_widget.dart';
import 'package:intl/date_symbol_data_local.dart';

Widget wrap(Widget child) {
  return ScreenUtilInit(
    designSize: const Size(375, 812),
    builder: (_, _) {
      return MaterialApp(home: Scaffold(body: child));
    },
  );
}

void main() {
  setUpAll(() async {
    await initializeDateFormatting('ar');
  });

  testWidgets('shows the empty state when there are no complaints', (
    tester,
  ) async {
    await tester.pumpWidget(wrap(const ComplaintsListWidget(complaints: [])));

    expect(find.text('لا توجد شكاوى حتى الآن'), findsOneWidget);
  });

  testWidgets('renders complaint title and description', (tester) async {
    final complaints = [
      ComplaintEntity(
        id: '1',
        title: 'تأخر الطلب',
        description: 'لم يصلني الطلب بعد أسبوع',
        createdAt: DateTime(2026, 1, 15, 10, 30),
      ),
    ];

    await tester.pumpWidget(wrap(ComplaintsListWidget(complaints: complaints)));

    expect(find.text('تأخر الطلب'), findsOneWidget);
    expect(find.text('لم يصلني الطلب بعد أسبوع'), findsOneWidget);
  });

  test('hasChanges compares trimmed title and description', () {
    final complaint = ComplaintEntity(
      id: '1',
      title: 'عنوان',
      description: 'وصف',
      createdAt: DateTime(2026),
    );

    expect(
      complaint.hasChanges(newTitle: ' عنوان ', newDescription: 'وصف'),
      isFalse,
    );
    expect(
      complaint.hasChanges(newTitle: 'آخر', newDescription: 'وصف'),
      isTrue,
    );
    expect(
      complaint.hasChanges(newTitle: 'عنوان', newDescription: 'آخر'),
      isTrue,
    );
  });
}
