import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:green/core/di/dependency_injection.dart';
import 'package:green/core/widgets/feedback/custom_empty_widget.dart';
import 'package:green/features/posts/cmnts/present/bloc/cmnts_bloc.dart';
import 'package:green/features/posts/posts/domain/entities/posts_res_entity.dart';
import 'package:green/features/posts/posts/present/view/widgets/post/show_comments_sheet.dart';
import 'package:green/features/profile/domain/entities/profile_entity.dart';
import 'package:green/features/profile/domain/entities/profile_state_entity.dart';
import 'package:green/features/profile/present/bloc/profile_bloc.dart';
import 'package:material_ui/material_ui.dart';
import 'package:mocktail/mocktail.dart';

class _MockCmntsBloc extends Mock implements CmntsBloc {}

class _MockProfileBloc extends Mock implements ProfileBloc {}

Widget _wrap(Widget child) {
  return ScreenUtilInit(
    designSize: const Size(375, 812),
    builder: (_, _) {
      return MaterialApp(home: child);
    },
  );
}

void main() {
  late _MockCmntsBloc cmntsBloc;
  late _MockProfileBloc profileBloc;

  setUpAll(() {
    registerFallbackValue(
      const CmntsEvent.getCmnts(page: 1, commentableId: 0, commentableType: ''),
    );
  });

  setUp(() {
    cmntsBloc = _MockCmntsBloc();
    profileBloc = _MockProfileBloc();
    when(() => cmntsBloc.state).thenReturn(const CmntsState.loaded());
    when(
      () => cmntsBloc.stream,
    ).thenAnswer((_) => Stream.value(const CmntsState.loaded()));
    const profileState = ProfileState.loaded(
      profileState: ProfileStateEntity(profile: ProfileEntity(id: 1)),
    );
    when(() => profileBloc.state).thenReturn(profileState);
    when(
      () => profileBloc.stream,
    ).thenAnswer((_) => Stream.value(profileState));
    if (getIt.isRegistered<CmntsBloc>()) {
      getIt.unregister<CmntsBloc>();
    }
    if (getIt.isRegistered<ProfileBloc>()) {
      getIt.unregister<ProfileBloc>();
    }
    getIt.registerSingleton<CmntsBloc>(cmntsBloc);
    getIt.registerSingleton<ProfileBloc>(profileBloc);
  });

  tearDown(() async {
    await getIt.unregister<CmntsBloc>(disposingFunction: (_) async {});
    await getIt.unregister<ProfileBloc>(disposingFunction: (_) async {});
  });

  testWidgets('opens comments sheet and requests comments for the post', (
    tester,
  ) async {
    const post = PostEntity(
      id: 9,
      type: 'post',
      postable: PostableEntity(id: 5),
    );

    await tester.pumpWidget(
      _wrap(
        Builder(
          builder: (context) => Scaffold(
            body: Center(
              child: ElevatedButton(
                onPressed: () =>
                    showCommentsSheet(context: context, post: post),
                child: const Text('افتح التعليقات'),
              ),
            ),
          ),
        ),
      ),
    );
    await tester.pump();

    await tester.tap(find.text('افتح التعليقات'));
    await tester.pumpAndSettle(
      const Duration(milliseconds: 100),
      EnginePhase.sendSemanticsUpdate,
      const Duration(seconds: 20),
    );

    expect(find.byType(CustomEmptyWidget), findsOneWidget);
    final captured = verify(() => cmntsBloc.add(captureAny())).captured;
    expect(captured, isNotEmpty);
    (captured.first as CmntsEvent).map(
      getCmnts: (e) {
        expect(e.page, 1);
        expect(e.commentableId, 5);
        expect(e.commentableType, 'post');
      },
      createCmnt: (_) => fail('unexpected event'),
      dataChanged: (_) => fail('unexpected event'),
    );
  });
}
