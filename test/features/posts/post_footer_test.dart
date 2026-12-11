import 'package:error_handler/error_handler.dart';
import 'package:material_ui/material_ui.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:green/core/di/dependency_injection.dart';
import 'package:green/features/profile/domain/entities/profile_entity.dart';
import 'package:green/features/profile/domain/use_cases/profile_use_cases.dart';
import 'package:green/features/profile/present/bloc/profile_bloc.dart';
import 'package:green/features/posts/posts/domain/entities/posts_res_entity.dart';
import 'package:green/features/posts/posts/present/view/widgets/post/post_footer.dart';
import 'package:mocktail/mocktail.dart';

class _MockProfileUseCases extends Mock implements ProfileUseCases {}

void main() {
  testWidgets('renders like and comment counts', (tester) async {
    tester.view.physicalSize = const Size(375, 812);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.reset);

    const post = PostEntity(
      id: 1,
      type: 'social',
      postable: PostableEntity(
        id: 1,
        likesCount: 3,
        cmntsCount: 2,
      ),
    );

    await tester.pumpWidget(
      ScreenUtilInit(
        designSize: const Size(375, 812),
        builder: (_, _) {
          return const MaterialApp(
            home: Scaffold(body: Center(child: PostFooter(post: post))),
          );
        },
      ),
    );

    expect(find.textContaining('3 إعجاب'), findsOneWidget);
    expect(find.textContaining('2 تعليقات'), findsOneWidget);
  });

  testWidgets('hides comments from the shop owner', (tester) async {
    addTearDown(getIt.reset);
    final useCases = _MockProfileUseCases();
    when(() => useCases.getProfile()).thenAnswer(
      (_) async => const ExecuteGuard.success(
        data: ProfileEntity(id: 7, name: 'صاحب المحل'),
      ),
    );
    final bloc = ProfileBloc(useCases);
    bloc.add(const ProfileEvent.getProfile());
    await bloc.stream.firstWhere((state) => state.profile != null);
    getIt.registerSingleton<ProfileBloc>(bloc);

    const post = PostEntity(
      id: 1,
      type: 'social',
      author: AuthorEntity(id: 7),
      postable: PostableEntity(id: 1, cmntsCount: 2),
    );

    await tester.pumpWidget(
      ScreenUtilInit(
        designSize: const Size(375, 812),
        builder: (_, _) {
          return const MaterialApp(
            home: Scaffold(body: Center(child: PostFooter(post: post))),
          );
        },
      ),
    );

    expect(find.textContaining('تعليقات'), findsNothing);
  });
}
