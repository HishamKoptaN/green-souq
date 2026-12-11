import 'dart:async';

import 'package:bloc/bloc.dart';
import 'package:flutter/foundation.dart';
import 'package:green/core/config/supabase_config.dart';
import 'package:supabase_flutter/supabase_flutter.dart' hide AuthState;
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:injectable/injectable.dart';
import 'package:error_handler/error_handler.dart';

import '../../domain/usecases/auth_use_casees.dart';
part 'auth_bloc.freezed.dart';
part 'auth_event.dart';
part 'auth_state.dart';

@singleton
class AuthBloc extends Bloc<AuthEvent, AuthState> {
  final AuthUseCases authUseCases;
  StreamSubscription<dynamic>? _authStateSubscription;
  bool _skipInitialAuthState = true;

  /// إنهاء الجلسة ثم الانتظار حتى يصبح المستخدم غير مصادق قبل التنقل.
  Future<void> signOut() async {
    add(const AuthEvent.signedOut());
    await stream.firstWhere(
      (state) {
        return state.maybeWhen(
          unauthenticated: () => true,
          orElse: () => false,
        );
      },
    );
  }

  AuthBloc({required this.authUseCases}) : super(const .loading()) {
    on<AuthEvent>((event, emit) async {
      await event.when(
        check: (completer) async {
          await authUseCases.check().then((res) async {
            await res.when(
              success: (_) {
                emit(const .authenticated());
              },
              failure: (e) {
                emit(const .unauthenticated());
              },
            );
          });
          completer?.complete();
        },
        authToken: (completer) async {
          await authUseCases.authToken().then((result) async {
            await result.when(
              success: (v) {
                emit(const AuthState.authenticated());
              },
              failure: (_) {
                emit(const AuthState.unauthenticated());
              },
            );
          });
          completer?.complete();
        },
        signedOut: () async {
          await authUseCases.signOut().then((result) {
            result.when(
              success: (data) {
                emit(const .unauthenticated());
              },
              failure: (error) {
                emit(.failure(error.message));
                emit(const .unauthenticated());
              },
            );
          });
        },
      );
    });

    // Supabase يبث الحالة الحالية فوراً؛ حدث `check` الأول يتعامل معها،
    // فنردّ فقط على التغيرات اللاحقة.
    if (SupabaseConfig.isConfigured) {
      _authStateSubscription = Supabase.instance.client.auth.onAuthStateChange
          .listen((authState) {
            if (_skipInitialAuthState) {
              _skipInitialAuthState = false;
              return;
            }
            if (isClosed) {
              return;
            }
            final alreadyAuthenticated = state.maybeWhen(
              authenticated: () => true,
              orElse: () => false,
            );
            final alreadyUnauthenticated = state.maybeWhen(
              unauthenticated: () => true,
              orElse: () => false,
            );
            if (authState.session == null) {
              if (!alreadyUnauthenticated) {
                add(const AuthEvent.signedOut());
              }
            } else if (!alreadyAuthenticated) {
              add(const AuthEvent.authToken());
            }
          });
    }
    add(.check());
  }

  @override
  Future<void> close() {
    _authStateSubscription?.cancel();
    return super.close();
  }
}
