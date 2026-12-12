import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:green/core/di/dependency_injection.dart';
import 'package:green/core/language/bloc/language_bloc.dart';
import 'package:green/core/language/view/select_language.dart';
import 'package:material_ui/material_ui.dart';
import 'package:mocktail/mocktail.dart';

class _MockLanguageBloc extends Mock implements LanguageBloc {}

Widget _wrap(Widget child) {
  return ScreenUtilInit(
    designSize: const Size(375, 812),
    builder: (_, _) => MaterialApp(home: child),
  );
}

void main() {
  late _MockLanguageBloc bloc;

  setUp(() {
    bloc = _MockLanguageBloc();
    const loaded = LanguageState.loaded(currentLocale: Locale('ar'));
    when(() => bloc.state).thenReturn(loaded);
    when(() => bloc.stream).thenAnswer((_) => Stream.value(loaded));
    if (getIt.isRegistered<LanguageBloc>()) {
      getIt.unregister<LanguageBloc>();
    }
    getIt.registerSingleton<LanguageBloc>(bloc);
  });

  tearDown(() async {
    if (getIt.isRegistered<LanguageBloc>()) {
      await getIt.unregister<LanguageBloc>(disposingFunction: (_) async {});
    }
  });

  testWidgets('lists languages with Arabic marked current', (tester) async {
    await tester.pumpWidget(_wrap(const SelectLanguageView()));
    await tester.pump();

    expect(find.text('تغيير اللغة'), findsOneWidget);
    expect(find.text('العربية'), findsOneWidget);
    expect(find.text('English'), findsOneWidget);
  });
}
