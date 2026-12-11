import 'package:material_ui/material_ui.dart';
import 'package:go_router/go_router.dart';

import '../../../../features/auth/auth/present/bloc/auth_bloc.dart';
import '../../../../features/auth/sign_in/present/views/sign_in_view.dart';
import '../../../di/dependency_injection.dart';

abstract class AuthGuard {
  static String? redirect(BuildContext context, GoRouterState state) {
    return getIt<AuthBloc>().state.maybeMap(
      authenticated: (_) {
        return null;
      },
      orElse: () {
        return '/${SignInView.routeName}';
      },
    );
  }
}
