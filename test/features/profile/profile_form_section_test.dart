import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:green/core/di/dependency_injection.dart';
import 'package:green/features/profile/domain/entities/edited_profile_entity.dart';
import 'package:green/features/profile/domain/entities/profile_entity.dart';
import 'package:green/features/profile/domain/entities/profile_state_entity.dart';
import 'package:green/features/profile/present/bloc/profile_bloc.dart';
import 'package:green/features/profile/present/views/edited_profile/widgets/profile_form_section.dart';
import 'package:material_ui/material_ui.dart';
import 'package:mocktail/mocktail.dart';

class _MockProfileBloc extends Mock implements ProfileBloc {}

Widget _wrap(Widget child) {
  return ScreenUtilInit(
    designSize: const Size(375, 812),
    builder: (_, _) {
      return MaterialApp(
        home: Scaffold(body: SingleChildScrollView(child: child)),
      );
    },
  );
}

void main() {
  late _MockProfileBloc profileBloc;

  setUpAll(() {
    registerFallbackValue(
      const ProfileEvent.dataChanged(editedProfile: EditedProfileEntity()),
    );
  });

  setUp(() {
    profileBloc = _MockProfileBloc();
    if (getIt.isRegistered<ProfileBloc>()) {
      getIt.unregister<ProfileBloc>();
    }
    getIt.registerSingleton<ProfileBloc>(profileBloc);
  });

  tearDown(() async {
    if (getIt.isRegistered<ProfileBloc>()) {
      await getIt.unregister<ProfileBloc>(disposingFunction: (_) async {});
    }
  });

  const stateEntity = ProfileStateEntity(
    profile: ProfileEntity(
      id: 1,
      name: 'اسم أولي',
      username: 'user_one',
      bio: 'نبذة عن النشاط',
    ),
  );

  testWidgets('renders all profile form fields with initial values', (
    tester,
  ) async {
    await tester.pumpWidget(
      _wrap(const ProfileFormSection(profileState: stateEntity)),
    );
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 300));

    expect(find.text('الاسم الكامل'), findsOneWidget);
    expect(find.text('اسم المستخدم'), findsOneWidget);
    expect(find.text('إحداثيات الموقع الجغرافي (GPS)'), findsOneWidget);
    expect(find.widgetWithText(TextFormField, 'اسم أولي'), findsOneWidget);
    expect(find.widgetWithText(TextFormField, 'user_one'), findsOneWidget);
    expect(find.text('+20'), findsOneWidget);
  });

  testWidgets('typing a new name dispatches a dataChanged event', (
    tester,
  ) async {
    await tester.pumpWidget(
      _wrap(const ProfileFormSection(profileState: stateEntity)),
    );
    await tester.pump();

    await tester.enterText(
      find.widgetWithText(TextFormField, 'اسم أولي'),
      'اسم جديد',
    );
    await tester.pump();

    final captured = verify(() => profileBloc.add(captureAny())).captured;
    expect(captured, isNotEmpty);
    final event = captured.last as ProfileEvent;
    event.map(
      dataChanged: (e) {
        expect(e.editedProfile?.name?.value, 'اسم جديد');
      },
      getProfile: (_) => fail('unexpected event'),
      updateProfile: (_) => fail('unexpected event'),
    );
  });
}
