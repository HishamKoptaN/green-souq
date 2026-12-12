import 'package:bloc_test/bloc_test.dart';
import 'package:error_handler/error_handler.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:green/features/posts/hide/domain/entities/hide_req.dart';
import 'package:green/features/posts/hide/present/bloc/hide_bloc.dart';
import 'package:green/features/posts/hide/present/bloc/hide_event.dart';
import 'package:green/core/enums/post_type.dart';
import 'package:green/features/posts/posts/data/models/create_post_body.dart';
import 'package:green/features/posts/posts/domain/entities/create_post_entity.dart';
import 'package:green/features/posts/posts/domain/entities/posts_res_entity.dart';
import 'package:green/features/posts/posts/domain/usecases/posts_use_cases.dart';
import 'package:green/features/posts/posts/present/bloc/posts_bloc.dart';
import 'package:green/features/posts/reports/domain/entities/report_req.dart';
import 'package:green/features/posts/reports/present/bloc/reports_bloc.dart';
import 'package:green/features/posts/reports/present/bloc/reports_event.dart';
import 'package:mocktail/mocktail.dart';

class _MockPostsUseCases extends Mock implements PostsUseCases {}

class _MockReportBloc extends Mock implements ReportBloc {}

class _MockHideBloc extends Mock implements HideBloc {}

void main() {
  setUpAll(() {
    registerFallbackValue(
      const HideEvent.hide(hideReq: HideReq(id: 0, type: 'social')),
    );
    registerFallbackValue(
      const ReportEvent.report(
        reportReq: ReportReq(id: 0, type: 'post', reason: 'spam'),
      ),
    );
    registerFallbackValue(const CreatePostModel(type: PostType.social));
  });

  late _MockPostsUseCases useCases;
  late _MockReportBloc reportBloc;
  late _MockHideBloc hideBloc;

  setUp(() {
    useCases = _MockPostsUseCases();
    reportBloc = _MockReportBloc();
    hideBloc = _MockHideBloc();
    when(() => useCases.watch())
        .thenAnswer((_) => Stream.value(const PostsResEntity()));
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
      final captured =
          verify(() => hideBloc.add(captureAny())).captured.single as HideEvent;
      captured.map(hide: (event) => expect(event.hideReq?.id, 7));
    },
  );

  void seedTwoPosts() {
    when(() => useCases.watch()).thenAnswer((_) async* {
      yield const PostsResEntity(posts: [PostEntity(id: 1), PostEntity(id: 2)]);
    });
  }

  Future<List<PostsState>> runEvents(
    PostsBloc bloc,
    List<PostsEvent> events,
  ) async {
    final states = <PostsState>[];
    final subscription = bloc.stream.listen(states.add);
    for (final event in events) {
      bloc.add(event);
      await Future<void>.delayed(const Duration(milliseconds: 80));
    }
    await Future<void>.delayed(const Duration(milliseconds: 80));
    await subscription.cancel();
    return states;
  }

  bool hasFailure(List<PostsState> states) =>
      states.any((s) => s.maybeMap(failure: (_) => true, orElse: () => false));

  List<int>? loadedPostIds(List<PostsState> states) {
    for (final state in states.reversed) {
      final ids = state.mapOrNull(
        loaded: (s) => s.postsRes.posts.map((p) => p.id).toList(),
      );
      if (ids != null) return ids;
    }
    return null;
  }

  test('deletePost success removes the post from the loaded list', () async {
    seedTwoPosts();
    when(() => useCases.deletePost(id: any(named: 'id')))
        .thenAnswer((_) async => const ExecuteGuard.success(data: null));
    final bloc = buildBloc();
    addTearDown(bloc.close);

    final states = await runEvents(bloc, const [
      PostsEvent.watch(),
      PostsEvent.deletePost(id: 1),
    ]);

    expect(loadedPostIds(states), [2]);
    verify(() => useCases.deletePost(id: 1)).called(1);
  });

  test('deletePost failure emits a failure state', () async {
    seedTwoPosts();
    when(() => useCases.deletePost(id: any(named: 'id'))).thenAnswer(
      (_) async => const ExecuteGuard.failure(
        errorInfo: ErrorInfo(title: 'خطأ', message: 'تعذر الحذف'),
      ),
    );
    final bloc = buildBloc();
    addTearDown(bloc.close);

    final states = await runEvents(bloc, const [
      PostsEvent.watch(),
      PostsEvent.deletePost(id: 1),
    ]);

    expect(hasFailure(states), isTrue);
  });

  test('createPost success emits success and resets the draft', () async {
    when(
      () => useCases.createPost(
        createPostReqBody: any(named: 'createPostReqBody'),
        mediaFiles: any(named: 'mediaFiles'),
      ),
    ).thenAnswer((_) async => const ExecuteGuard.success(data: null));
    final bloc = buildBloc();
    addTearDown(bloc.close);

    final states = await runEvents(bloc, const [
      PostsEvent.watch(),
      PostsEvent.updateData(
        createPost: CreatePostEntity(content: 'منشور جديد'),
      ),
      PostsEvent.createPost(),
    ]);

    expect(
      states.any(
        (s) =>
            s.maybeMap(success: (v) => v.create ?? false, orElse: () => false),
      ),
      isTrue,
    );
    verify(
      () => useCases.createPost(
        createPostReqBody: any(named: 'createPostReqBody'),
        mediaFiles: any(named: 'mediaFiles'),
      ),
    ).called(1);
    final loaded = states.last.mapOrNull(loaded: (s) => s);
    expect(loaded?.createPost.content, isNull);
    expect(loaded?.isCreatePostLoading, isFalse);
  });

  test('createPost failure emits failure and stops loading', () async {
    when(
      () => useCases.createPost(
        createPostReqBody: any(named: 'createPostReqBody'),
        mediaFiles: any(named: 'mediaFiles'),
      ),
    ).thenAnswer(
      (_) async => const ExecuteGuard.failure(
        errorInfo: ErrorInfo(title: 'خطأ', message: 'تعذر النشر'),
      ),
    );
    final bloc = buildBloc();
    addTearDown(bloc.close);

    final states = await runEvents(bloc, const [
      PostsEvent.watch(),
      PostsEvent.createPost(),
    ]);

    expect(hasFailure(states), isTrue);
    final loaded = states.reversed
        .map((s) => s.mapOrNull(loaded: (v) => v))
        .firstWhere((v) => v != null);
    expect(loaded!.isCreatePostLoading, isFalse);
  });

  test('report forwards to the report bloc and removes the post', () async {
    seedTwoPosts();
    final bloc = buildBloc();
    addTearDown(bloc.close);

    final states = await runEvents(bloc, const [
      PostsEvent.watch(),
      PostsEvent.report(
        reportReq: ReportReq(id: 1, type: 'post', reason: 'spam'),
      ),
    ]);

    expect(loadedPostIds(states), [2]);
    final captured =
        verify(() => reportBloc.add(captureAny())).captured.single
            as ReportEvent;
    captured.map(report: (event) => expect(event.reportReq?.id, 1));
  });
}
