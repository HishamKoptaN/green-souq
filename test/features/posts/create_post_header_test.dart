import 'package:material_ui/material_ui.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:formz/formz.dart';
import 'package:green/features/posts/posts/present/view/widgets/create_post_widgets/header/green_create_post_header.dart';

Widget wrap(Widget child) {
  return ScreenUtilInit(
    designSize: const Size(375, 812),
    builder: (_, _) {
      return MaterialApp(home: Scaffold(body: child));
    },
  );
}

void main() {
  testWidgets('disables publish until the form succeeds', (tester) async {
    await tester.pumpWidget(
      wrap(const CreatePostHeader(status: FormzSubmissionStatus.initial)),
    );

    expect(find.text('إنشاء منشور جديد'), findsOneWidget);
    final button = tester.widget<FilledButton>(find.byType(FilledButton));
    expect(button.onPressed, isNull);
  });

  testWidgets('shows a progress indicator while publishing', (tester) async {
    await tester.pumpWidget(
      wrap(const CreatePostHeader(status: FormzSubmissionStatus.inProgress)),
    );

    expect(find.byType(CircularProgressIndicator), findsOneWidget);
    expect(find.byIcon(Icons.send), findsNothing);
  });

  testWidgets('shows the send icon and enabled button on success', (
    tester,
  ) async {
    await tester.pumpWidget(
      wrap(const CreatePostHeader(status: FormzSubmissionStatus.success)),
    );

    expect(find.byIcon(Icons.send), findsOneWidget);
    final button = tester.widget<FilledButton>(find.byType(FilledButton));
    expect(button.onPressed, isNotNull);
  });
}
