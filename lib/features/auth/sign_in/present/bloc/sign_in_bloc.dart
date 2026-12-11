import 'dart:async';

import 'package:bloc/bloc.dart';
import 'package:flutter/foundation.dart';
import 'package:form_inputs/form_inputs.dart';
import 'package:formz/formz.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:green/core/config/supabase_config.dart';
import 'package:green/features/auth/sign_in/data/factories/auth_strategy_factory.dart';
import 'package:injectable/injectable.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
import 'package:error_handler/error_handler.dart';

import '../../../auth/present/bloc/auth_bloc.dart';
import '../../domain/entities/sign_in_req_entity.dart';
import '../../domain/use_cases/sign_in_use_cases.dart';
part 'sign_in_bloc.freezed.dart';
part 'sign_in_event.dart';
part 'sign_in_state.dart';

@injectable
class SignInBloc extends Bloc<SignInEvent, SignInState> {
  final SignInUseCases signInUseCases;
  final AuthStrategyFactory _strategyFactory;
  final AuthBloc authBloc;
  SignInBloc({
    required this.signInUseCases,
    required this.authBloc,
    required AuthStrategyFactory strategyFactory,
  }) : _strategyFactory = strategyFactory,
       super(const .loaded(signInReq: SignInReqEntity())) {
    on<SignInEvent>((event, emit) async {
      await event.map(
        dataChanged: (e) async {
          await state.mapOrNull(
            loaded: (loaded) {
              _emitCustomLoaded(
                emit: emit,
                signInReq: e.signInReq,
                loaded: loaded,
              );
            },
          );
        },
        signIn: (e) async {
          await state.mapOrNull(
            loaded: (loaded) async {
              _emitCustomLoaded(
                emit: emit,
                loaded: loaded,
                formzSubmissionStatus: .inProgress,
              );
              await signInUseCases
                  .signIn(
                    signInReq: loaded.signInReq,
                    strategy: _strategyFactory.getStrategy(type: e.type),
                  )
                  .then((result) async {
                    await result.when(
                      success: (data) async {
                        // بعد نجاح Firebase: المصدر الأول Supabase، ثم
                        // Firestore كمرجع احتياطي. لا يتوقف التسجيل على Laravel.
                        authBloc.add(const .authToken());
                        final hasProfile = await _hasCompleteProfile();
                        if (!hasProfile) {
                          emit(const .profileRequired());
                          return;
                        }
                        emit(const .success());
                      },
                      failure: (error) {
                        emit(.failure(errorInfo: error));
                        _emitCustomLoaded(emit: emit, loaded: loaded);
                      },
                    );
                  });
            },
          );
        },
      );
    });
  }

  Future<bool> _hasCompleteProfile() async {
    if (!SupabaseConfig.isConfigured) return false;
    try {
      final uid = Supabase.instance.client.auth.currentUser?.id;
      if (uid == null) return false;
      final row = await Supabase.instance.client
          .from('profiles')
          .select('user_type,name')
          .eq('user_id', uid)
          .maybeSingle();
      if (row == null) return false;
      final userType = row['user_type']?.toString();
      final name = row['name']?.toString();
      return (userType?.trim().isNotEmpty ?? false) ||
          (name?.trim().isNotEmpty ?? false);
    } catch (_) {
      return false;
    }
  }

  void _emitCustomLoaded({
    required Emitter<SignInState> emit,
    required _Loaded? loaded,
    SignInReqEntity? signInReq,
    FormzSubmissionStatus? formzSubmissionStatus,
  }) {
    if (loaded != null) {
      final req = signInReq ?? loaded.signInReq;
      emit(
        SignInState.loaded(
          signInReq: req,
          formzSubmissionStatus:
              formzSubmissionStatus ??
              (Formz.validate([
                    req.email ?? const EmailFormInput.pure(),
                    req.password ?? const PasswordFormInput.pure(),
                  ])
                  ? .success
                  : .failure),
        ),
      );
    }
  }
}
