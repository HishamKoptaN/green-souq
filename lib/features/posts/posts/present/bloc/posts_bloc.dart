import 'package:bloc_concurrency/bloc_concurrency.dart';
import 'package:error_handler/error_handler.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:formz/formz.dart';
import 'package:injectable/injectable.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

import '../../../hide/domain/entities/hide_req.dart';
import '../../../reports/domain/entities/report_req.dart';

import 'package:green/core/enums/post_type.dart';

import '../../data/models/create_post_body.dart';
import '../../../hide/present/bloc/hide_bloc.dart';
import '../../../hide/present/bloc/hide_event.dart';
import '../../../reports/present/bloc/reports_bloc.dart';
import '../../../reports/present/bloc/reports_event.dart';
import '../../data/models/posts_res_model.dart';
import '../../domain/entities/create_post_entity.dart';
import '../../domain/entities/posts_res_entity.dart';
import '../../domain/usecases/posts_use_cases.dart';
part 'posts_bloc.freezed.dart';
part 'posts_event.dart';
part 'posts_state.dart';

@lazySingleton
class PostsBloc extends Bloc<PostsEvent, PostsState> {
  final ReportBloc reportBloc;
  final HideBloc hideBloc;
  PostsUseCases useCases;
  String? _type;
  int? _userId;
  PostsBloc({
    required this.useCases,
    required this.reportBloc,
    required this.hideBloc,
  }) : super(.loaded()) {
    on<_Watch>((_Watch ev, Emitter<PostsState> emit) async {
      _type = ev.type;
      _userId = ev.userId;
      try {
        emit(.loading());
        await useCases.get(page: 1, type: _type, userId: _userId);
      } catch (e) {
        emit(.failure(errorInfo: ErrorInfo(message: e.toString())));
      }
      await emit.forEach(
        useCases.watch(),
        onData: (data) {
          return .loaded(postsRes: data);
        },
        onError: (error, _) {
          return .failure(errorInfo: ErrorInfo(message: error.toString()));
        },
      );
    }, transformer: restartable());
    on<_FetchNext>((_FetchNext ev, Emitter<PostsState> emit) async {
      final st = state.mapOrNull(
        loaded: (st) {
          return st;
        },
      );
      try {
        await useCases.get(
          page: (st?.postsRes.meta.currentPage ?? 0) + 1,
          type: _type,
          userId: _userId,
        );
      } catch (e) {
        emit(.failure(errorInfo: ErrorInfo(message: e.toString())));
      }
    }, transformer: droppable());
    on<_Refresh>((_Refresh ev, Emitter<PostsState> emit) async {
      try {
        await useCases.get(page: 1, type: _type, userId: _userId);
      } catch (e) {
        emit(.failure(errorInfo: ErrorInfo(message: e.toString())));
      }
    }, transformer: restartable());
    on<PostsEvent>((event, emit) async {
      await event.mapOrNull(
        createPost: (ev) async {
          final st = state.mapOrNull(loaded: (s) => s);
          if (st == null) return;
          try {
            emit(st.copyWith(isCreatePostLoading: true));
            final reqBody = CreatePostModel(
              type: PostType.social,
              content: st.createPost.content,
            );
            final res = await useCases.createPost(
              createPostReqBody: reqBody,
              mediaFiles: st.createPost.mediaFiles,
            );
            res.when(
              success: (newPost) {
                emit(
                  const .success(
                    create: true,
                    share: false,
                    scheduled: false,
                    draft: false,
                  ),
                );
                _emitCustomLoaded(
                  emit: emit,
                  loaded: st.copyWith(
                    isCreatePostLoading: false,
                    createPost: const CreatePostEntity(),
                  ),
                );
              },
              failure: (errorInfo) {
                emit(st.copyWith(isCreatePostLoading: false));
                emit(PostsState.failure(errorInfo: errorInfo));
              },
            );
          } catch (e) {
            emit(st.copyWith(isCreatePostLoading: false));
            emit(
              PostsState.failure(
                errorInfo: ErrorHandler.handle(error: e.toString()),
              ),
            );
          }
        },
        updateData: (ev) {
          state.mapOrNull(
            loaded: (st) {
              final updatedSt = st.copyWith(createPost: ev.createPost);
              _emitCustomLoaded(emit: emit, loaded: updatedSt);
            },
          );
        },
        deletePost: (ev) async {
          final st = state.mapOrNull(loaded: (s) => s);
          if (st == null) return;
          try {
            final res = await useCases.deletePost(id: ev.id);
            res.when(
              success: (_) {
                _emitCustomLoaded(
                  emit: emit,
                  loaded: st.copyWith(
                    postsRes: st.postsRes.copyWith(
                      posts: st.postsRes.posts
                          .where((post) => post.id != ev.id)
                          .toList(),
                    ),
                  ),
                );
              },
              failure: (errorInfo) {
                emit(PostsState.failure(errorInfo: errorInfo));
              },
            );
          } catch (e) {
            emit(
              PostsState.failure(
                errorInfo: ErrorHandler.handle(error: e.toString()),
              ),
            );
          }
        },
        report: (event) async {
          final reportReq = event.reportReq;
          reportBloc.add(ReportEvent.report(reportReq: reportReq));
          final st = state.mapOrNull(loaded: (s) => s);
          if (st == null) return;
          _emitCustomLoaded(
            emit: emit,
            loaded: st.copyWith(
              postsRes: st.postsRes.copyWith(
                posts: st.postsRes.posts.where((post) => post.id != reportReq.id).toList(),
              ),
            ),
          );
        },
        hide: (event) async {
          final hideReq = event.hideReq;
          hideBloc.add(HideEvent.hide(hideReq: hideReq));
          final st = state.mapOrNull(loaded: (s) => s);
          if (st == null) return;
          _emitCustomLoaded(
            emit: emit,
            loaded: st.copyWith(
              postsRes: st.postsRes.copyWith(
                posts: st.postsRes.posts
                    .where((post) => post.id != hideReq.id)
                    .toList(),
              ),
            ),
          );
        },
      );
    });
  }

  bool _validatePost(CreatePostEntity createPost) {
    final hasContent =
        createPost.content != null && createPost.content!.trim().isNotEmpty;
    final hasMedia =
        createPost.mediaFiles != null && createPost.mediaFiles!.isNotEmpty;
    return hasContent || hasMedia;
  }

  void _emitCustomLoaded({
    required Emitter<PostsState> emit,
    required _Loaded? loaded,
    FormzSubmissionStatus? formzSubmissionStatus,
  }) {
    if (loaded != null) {
      final isValid = _validatePost(loaded.createPost);
      emit(
        loaded.copyWith(
          formzSubmissionStatus:
              formzSubmissionStatus ??
              (isValid
                  ? FormzSubmissionStatus.success
                  : FormzSubmissionStatus.initial),
        ),
      );
    }
  }

  void emitCustomLoaded({required Emitter<PostsState> emit}) {
    final st = state.mapOrNull(loaded: (s) => s);
    if (st != null) {
      _emitCustomLoaded(emit: emit, loaded: st);
    } else {
      return emit(const .loaded());
    }
  }

  void emitFaliure({
    required Emitter<PostsState> emit,
    required ErrorInfo errorInfo,
  }) {
    return emit(.failure(errorInfo: errorInfo));
  }
}
