import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:green/core/di/dependency_injection.dart';
import 'package:green/features/complaints/present/bloc/complaints_bloc.dart';
import 'package:green/features/complaints/present/screens/complaints_screen.dart';
import 'package:material_ui/material_ui.dart';
import 'package:mocktail/mocktail.dart';

class _MockComplaintsBloc extends Mock implements ComplaintsBloc {}

Widget _wrap(Widget child) {
  return ScreenUtilInit(
    designSize: const Size(375, 812),
    builder: (_, _) => MaterialApp(home: child),
  );
}

void main() {
  late _MockComplaintsBloc bloc;

  setUpAll(() {
    registerFallbackValue(const ComplaintsEvent.started());
  });

  setUp(() {
    bloc = _MockComplaintsBloc();
    when(() => bloc.close()).thenAnswer((_) async {});
    when(() => bloc.state).thenReturn(const ComplaintsState.initial());
    when(() => bloc.stream)
        .thenAnswer((_) => Stream.value(const ComplaintsState.initial()));
    if (getIt.isRegistered<ComplaintsBloc>()) {
      getIt.unregister<ComplaintsBloc>();
    }
    getIt.registerSingleton<ComplaintsBloc>(bloc);
  });

  tearDown(() async {
    if (getIt.isRegistered<ComplaintsBloc>()) {
      await getIt.unregister<ComplaintsBloc>(disposingFunction: (_) async {});
    }
  });

  testWidgets('shows skeleton complaints and requests the first load', (
    tester,
  ) async {
    await tester.pumpWidget(_wrap(const ComplaintsScreen()));
    await tester.pump();

    expect(find.text('الشكاوى'), findsOneWidget);
    expect(find.text('شكوى'), findsWidgets);
    verify(() => bloc.add(const ComplaintsEvent.started())).called(1);
  });
}
