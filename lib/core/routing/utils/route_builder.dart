import 'package:material_ui/material_ui.dart';
import 'package:go_router/go_router.dart';

import '../../feature_flags/feature_flags_service.dart';
import '../../feature_flags/section_disabled_view.dart';
import '../../widgets/forms/translated_text.dart';

/// مسار يفتح فقط إذا كان القسم مفعّلًا من لوحة التحكم، وإلا يعرض شاشة توضيحية.
GoRoute gatedGoRoute({
  required String routeName,
  required String flagKey,
  required Widget Function(BuildContext context, GoRouterState state) builder,
}) {
  return goRoute(
    routeName: routeName,
    builder: (context, state) {
      return FeatureFlagsService.instance.isEnabled(flagKey)
          ? builder(context, state)
          : const SectionDisabledView();
    },
  );
}

GoRoute goRoute({
  required String routeName,
  required Widget Function(BuildContext context, GoRouterState state) builder,
  List<RouteBase> routes = const [],
}) {
  return GoRoute(
    path: '/$routeName',
    name: routeName,
    builder: builder,
    routes: routes,
    pageBuilder: (context, state) {
      return CustomTransitionPage(
        key: state.pageKey,
        child: builder(context, state),
        transitionsBuilder: (context, animation, secondaryAnimation, child) {
          return FadeTransition(opacity: animation, child: child);
        },
        // transitionsBuilder: (context, animation, secondaryAnimation, child) {
        // const begin = Offset(1.0, 0.0); // يبدأ من اليمين
        // const end = Offset.zero;        // ينتهي في المنتصف
        // const curve = Curves.easeInOut; // نوع المنحنى الحركي
        // var tween = Tween(begin: begin, end: end).chain(CurveTween(curve: curve));
        // var offsetAnimation = animation.drive(tween);
        // return SlideTransition(
        // position: offsetAnimation,
        // child: child,
        // );
        // },
        // transitionsBuilder: (context, animation, secondaryAnimation, child) {
        // var tween = Tween<double>(begin: 0.0, end: 1.0)
        // .chain(CurveTween(curve: Curves.easeOutBack));
        //
        // return ScaleTransition(
        // scale: animation.drive(tween),
        // child: child,
        // );
        // },
      );
    },
  );
}

NoTransitionPage<dynamic> errorPageBuilder(
  BuildContext context,
  GoRouterState state,
) {
  return NoTransitionPage(
    key: state.pageKey,
    child: Scaffold(
      body: Center(child: TrText('Page not found: ${state.uri.path}')),
    ),
  );
}
