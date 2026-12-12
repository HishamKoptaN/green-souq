import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:formz/formz.dart';
import 'package:green/core/di/dependency_injection.dart';
import 'package:green/features/auth/change_pass/domain/entities/change_pass_req_entity.dart';
import 'package:green/features/auth/change_pass/present/bloc/change_pass_bloc.dart';
import 'package:green/features/auth/change_pass/present/views/change_pass_view.dart';
import 'package:material_ui/material_ui.dart';
import 'package:mocktail/mocktail.dart';

class _MockChangePassBloc extends Mock implements ChangePassBloc {}

Widget _wrap(Widget child) {
  return ScreenUtilInit(
    designSize: const Size(375, 812),
    builder: (_, _) => MaterialApp(home: child),
  );
}

void main() {
  late _MockChangePassBloc bloc;

  setUp(() {
    bloc = _MockChangePassBloc();
    const loaded = ChangePassState.loaded(
      changePasswordReq: ChangePasswordReqEntity(),
      formzSubmissionStatus: FormzSubmissionStatus.initial,
    );
    when(() => bloc.state).thenReturn(loaded);
    when(() => bloc.stream).thenAnswer((_) => Stream.value(loaded));
    if (getIt.isRegistered<ChangePassBloc>()) {
      getIt.unregister<ChangePassBloc>();
    }
    getIt.registerSingleton<ChangePassBloc>(bloc);
  });

  tearDown(() async {
    if (getIt.isRegistered<ChangePassBloc>()) {
      await getIt.unregister<ChangePassBloc>(disposingFunction: (_) async {});
    }
  });

  testWidgets('shows change password title and fields', (tester) async {
    await tester.pumpWidget(_wrap(const ChangePassView()));
    await tester.pump();

    expect(find.text('تغيير كلمة المرور'), findsOneWidget);
    expect(find.byType(TextFormField), findsWidgets);
    expect(find.text('تغيير'), findsOneWidget);
  });
}
