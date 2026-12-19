import 'package:go_router/go_router.dart';

import '../../../core/di/dependency_injection.dart';
import '../../feature_flags/feature_flags_service.dart';
import 'package:green/features/app_install/present/views/app_install_view.dart';

import '../../../features/auth/auth/present/views/auth_view.dart';
import '../../../features/auth/auth_choice/present/views/select_account_type_view.dart';
import '../../../features/auth/auth_choice/present/views/profile_completion_view.dart';
import '../../../features/auth/change_pass/present/views/change_pass_view.dart';
import '../../../features/auth/forgot_password/present/views/forgot_pass_view.dart';
import '../../../features/auth/sign_in/present/views/sign_in_view.dart';
import '../../../features/auth/sign_up/domain/entities/sign_up_req_entity.dart';
import '../../../features/auth/sign_up/present/views/sign_up_view.dart';
import '../../../features/legal/present/views/delete_account_view.dart';
import '../../../features/legal/present/views/terms_and_conditions_view.dart';
import '../../../features/legal/present/views/privacy_policy_view.dart';
import '../../../features/jobs/present/views/jobs_view.dart';
import '../../../features/auctions/present/views/auctions_view.dart';
import '../../../features/ask_green_souq/present/views/ask_green_souq_view.dart';
import '../../../features/green_info/present/views/green_info_view.dart';
import '../../../features/products/present/view/products_coming_soon_view.dart';
import '../../../features/settings/present/views/settings_view.dart';
import '../../../features/settings/present/views/mfa_view.dart';
import '../../../features/complaints/present/screens/complaints_screen.dart';
import '../../../features/suggestions/present/screens/suggestions_screen.dart';

import 'package:green/features/shops/present/view/shops_view.dart';

import '../../../features/home/present/view/home.dart';
import '../../../features/instructions/present/view/instructions_view.dart';
import '../../../features/profile/present/views/edited_profile/edit_profile_view.dart';
import '../../../features/shops/present/view/details/shop_details_view.dart';
import '../../../features/sales_engineers/domain/entities/sales_engineer_entity.dart';
import '../../../features/sales_engineers/present/view/sales_engineer_details_view.dart';
import '../../../features/sales_engineers/present/view/sales_engineers_body.dart';
import '../../../scaffold_with_nav_bar.dart';
import '../../language/view/select_language.dart';
import '../../../features/notifications/present/view/notifications_view.dart';
import '../../../features/onboarding/present/views/onboarding_view.dart';
import '../../../features/profile/present/bloc/profile_bloc.dart';
import '../../../features/role_intro/present/views/role_intro_view.dart';
import '../../../features/profile/present/views/profile/profile_view.dart';
import '../../../features/splash/start_view.dart';
import '../../material3.dart';
import '../utils/route_builder.dart';

abstract class RouteConfig {
  static List<RouteBase> get routes {
    final routes = [
      goRoute(
        routeName: DeleteAccountView.routeName,
        builder: (context, state) {
          return const DeleteAccountView();
        },
      ),
      GoRoute(
        path: '/${ProductsView.legacyRouteName}',
        name: ProductsView.legacyRouteName,
        redirect: (context, state) {
          return '/${ProductsView.routeName}';
        },
      ),
      goRoute(
        routeName: AppInstallView.routeName,
        builder: (context, state) {
          return const AppInstallView();
        },
      ),
      goRoute(
        routeName: Material3View.routeName,
        builder: (context, state) {
          return const Material3View();
        },
      ),
      goRoute(
        routeName: StartView.routeName,
        builder: (context, state) {
          return const StartView();
        },
      ),
      goRoute(
        routeName: AuthView.routeName,
        builder: (context, state) {
          return const AuthView();
        },
      ),
      goRoute(
        routeName: InstructionsView.routeName,
        builder: (context, state) {
          return const InstructionsView();
        },
      ),
      goRoute(
        routeName: 'role-intro/:userType',
        builder: (context, state) {
          final name = state.pathParameters['userType'];
          final type = UserType.values.firstWhere(
            (value) {
              return value.name == name;
            },
            orElse: () {
              return UserType.farmer;
            },
          );
          return RoleIntroView(userType: type);
        },
      ),
      goRoute(
        routeName: OnboardingView.routeName,
        builder: (context, state) {
          final type = getIt<ProfileBloc>().state.profile?.profile.userType ?? UserType.farmer;
          return RoleIntroView(userType: type);
        },
      ),
      goRoute(
        routeName: SelectLanguageView.routeName,
        builder: (context, state) {
          return const SelectLanguageView();
        },
      ),
      goRoute(
        routeName: SelectAccountTypeView.routeName,
        builder: (context, state) {
          return SelectAccountTypeView();
        },
      ),
      goRoute(
        routeName: ProfileCompletionView.routeName,
        builder: (context, state) {
          return const ProfileCompletionView();
        },
      ),
      goRoute(
        routeName: ForgotPassView.routeName,
        builder: (context, state) {
          return const ForgotPassView();
        },
      ),
      goRoute(
        routeName: SignInView.routeName,
        builder: (context, state) {
          return const SignInView();
        },
      ),
      goRoute(
        routeName: '${SignUpView.routeName}/:userType',
        builder: (context, state) {
          final role = UserType.values.firstWhere(
            (e) {
              return e.name == state.pathParameters['userType'];
            },
            orElse: () {
              return UserType.farmer;
            },
          );
          return SignUpView(userType: role);
        },
      ),
      StatefulShellRoute.indexedStack(
        builder: (context, state, navigationShell) {
          return ScaffoldWithNavBar(navigationShell: navigationShell);
        },
        branches: [
          StatefulShellBranch(
            routes: [
              goRoute(
                routeName: HomeView.routeName,
                builder: (context, state) {
                  return const HomeView();
                },
              ),
            ],
          ),
          StatefulShellBranch(
            routes: [
              goRoute(
                routeName: ShopsView.routeName,
                builder: (context, state) {
                  return const ShopsView();
                },
              ),
            ],
          ),
          StatefulShellBranch(
            routes: [
              goRoute(
                routeName: SalesEngineersBody.routeName,
                builder: (context, state) {
                  return SalesEngineersBody();
                },
              ),
            ],
          ),
          StatefulShellBranch(
            routes: [
              gatedGoRoute(
                routeName: JobsView.routeName,
                flagKey: FeatureKeys.jobs,
                builder: (context, state) => const JobsView(),
              ),
            ],
          ),
          StatefulShellBranch(
            routes: [
              goRoute(
                routeName: ProductsView.routeName,
                builder: (context, state) {
                  return const ProductsView();
                },
              ),
            ],
          ),
          StatefulShellBranch(
            routes: [
              goRoute(
                routeName: ProfileView.routeName,
                builder: (context, state) {
                  return ProfileView();
                },
              ),
            ],
          ),
          StatefulShellBranch(
            routes: [
              goRoute(
                routeName: SettingsView.routeName,
                builder: (context, state) {
                  return const SettingsView();
                },
              ),
            ],
          ),
        ],
      ),
      goRoute(
        routeName: SalesEngineerDetailsView.routeName,
        builder: (context, state) {
          final engineer = state.extra;
          return SalesEngineerDetailsView(
            salesEngineer: engineer is SalesEngineerEntity
                ? engineer
                : const SalesEngineerEntity(),
          );
        },
      ),
      goRoute(
        routeName: EditProfileView.routeName,
        builder: (context, state) {
          return EditProfileView();
        },
      ),
      goRoute(
        routeName: '${ShopDetailsView.routeName}/:id',
        builder: (context, state) {
          return ShopDetailsView(
            id: int.parse(state.pathParameters['id'] ?? '0'),
          );
        },
      ),
      goRoute(
        routeName: NotificationsView.routeName,
        builder: (context, state) {
          return const NotificationsView();
        },
      ),
      goRoute(
        routeName: MfaView.routeName,
        builder: (context, state) {
          return const MfaView();
        },
      ),
      goRoute(
        routeName: ChangePassView.routeName,
        builder: (context, state) {
          return const ChangePassView();
        },
      ),
      goRoute(
        routeName: TermsAndConditionsView.routeName,
        builder: (context, state) {
          return const TermsAndConditionsView();
        },
      ),
      goRoute(
        routeName: PrivacyPolicyView.routeName,
        builder: (context, state) {
          return const PrivacyPolicyView();
        },
      ),
      gatedGoRoute(
        routeName: AuctionsView.routeName,
        flagKey: FeatureKeys.auctions,
        builder: (context, state) => const AuctionsView(),
      ),
      gatedGoRoute(
        routeName: AskGreenSouqView.routeName,
        flagKey: FeatureKeys.askGreenSouq,
        builder: (context, state) => const AskGreenSouqView(),
      ),
      gatedGoRoute(
        routeName: GreenInfoView.routeName,
        flagKey: FeatureKeys.greenInfo,
        builder: (context, state) => const GreenInfoView(),
      ),
      goRoute(
        routeName: ComplaintsScreen.routeName,
        builder: (context, state) {
          return const ComplaintsScreen();
        },
      ),
      goRoute(
        routeName: SuggestionsScreen.routeName,
        builder: (context, state) {
          return const SuggestionsScreen();
        },
      ),
    ];
    return routes;
  }
}

