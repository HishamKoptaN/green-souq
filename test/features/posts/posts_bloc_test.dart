import 'package:bloc_test/bloc_test.dart';
import 'package:error_handler/error_handler.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:green/features/posts/hide/domain/entities/hide_req.dart';
import 'package:green/features/posts/hide/present/bloc/hide_bloc.dart';
import 'package:green/features/posts/hide/present/bloc/hide_event.dart';
import 'package:green/features/posts/posts/domain/entities/posts_res_entity.dart';
import 'package:green/features/posts/posts/domain/usecases/posts_use_cases.dart';
import 'package:green/features/posts/posts/present/bloc/posts_bloc.dart';
import 'package:green/features/posts/reports/present/bloc/reports_bloc.dart';
import 'package:mocktail/mocktail.dart';

class _MockPostsUseCases extends Mock implements PostsUseCases {}

class _MockReportBloc extends Mock implements ReportBloc {}

class _MockHideBloc extends Mock implements HideBloc {}

void main() {
  setUpAll(() {
    registerFallbackValue(
      const HideEvent.hide(hideReq: HideReq(id: 0, type: 'social')),
    );
  });

  late _MockPostsUseCases useCases;
  late _MockReportBloc reportBloc;
  late _MockHideBloc hideBloc;

  setUp(() {
    useCases = _MockPostsUseCases();
    reportBloc = _MockReportBloc();
    hideBloc = _MockHideBloc();
    when(
      () => useCases.watch(),
    ).thenAnswer((_) => Stream.value(const PostsResEntity()));
    when(
      () => useCases.get(
        page: any(named: 'page'),
        type: any(named: 'type'),
        userId: any(named: 'userId'),
      ),
    ).thenAnswer((_) async => const ExecuteGuard.success(data: null));
  });

  PostsBloc buildBloc() =>
      PostsBloc(useCases: useCases, reportBloc: reportBloc, hideBloc: hideBloc);

  blocTest<PostsBloc, PostsState>(
    'watch emits loading then loaded posts',
    build: buildBloc,
    act: (bloc) => bloc.add(const PostsEvent.watch()),
    expect: () => [isA<PostsState>(), isA<PostsState>()],
    verify: (_) {
      verify(
        () => useCases.get(
          page: 1,
          type: any(named: 'type'),
          userId: any(named: 'userId'),
        ),
      ).called(1);
    },
  );

  blocTest<PostsBloc, PostsState>(
    'hide forwards a HideEvent to the hide bloc',
    build: buildBloc,
    act: (bloc) => bloc.add(
      const PostsEvent.hide(hideReq: HideReq(id: 7, type: 'social')),
    ),
    verify: (_) {
      final captured = verify(
        () => hideBloc.add(captureAny()),
      ).captured.single as HideEvent;
      captured.map(hide: (event) => expect(event.hideReq?.id, 7));
    },
  );
}
