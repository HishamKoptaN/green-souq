import 'package:material_ui/material_ui.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import 'package:green/core/theme/extensions/theme_ext.dart';
import 'package:green/core/widgets/feedback/app_snackbar.dart';
import 'package:green/features/auth/sign_up/domain/entities/sign_up_req_entity.dart';

import '../../../../../../../core/di/dependency_injection.dart';
import '../../../../../../../core/widgets/custom_scaffold.dart';
import 'package:skeletonizer/skeletonizer.dart';
import '../bloc/sign_up_bloc.dart';
import 'types/farmer/farmer_sign_up_view.dart';
import 'types/job_seeker/job_seeker_sign_up_view.dart';
import 'types/sales_engineer/sales_engineer_sign_up_body.dart';
import 'types/shop/store_sign_up_body.dart';
import 'widgets/sign_up_actions.dart';
import 'widgets/terms_acceptance_widget.dart';

class SignUpView extends StatelessWidget {
  const SignUpView({super.key, required this.userType});
  final UserType userType;
  static const String routeName = 'sign-up';

  Widget _skeletonBox(BuildContext context, {required double height}) {
    return Container(
      height: height,
      width: double.infinity,
      decoration: BoxDecoration(
        color: context.colorScheme.surfaceContainerHighest,
        borderRadius: BorderRadius.circular(12.r),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) {
        return getIt<SignUpBloc>()
          ..add(.dataChanged(signUpReq: SignUpReqEntity(userType: userType)));
      },
      child: Theme(
        data: context.theme,
        child: CustomScaffold(
          scroll: true,
          body: BlocListener<SignUpBloc, SignUpState>(
            listener: (context, state) {
              state.maybeMap(
                failure: (state) {
                  context.showErrorSnackBar(title: 'خطأ', message: state.error);
                },
                success: (_) {
                  context.go('/role-intro/${userType.name}');
                },
                orElse: () {},
              );
            },
            child: BlocBuilder<SignUpBloc, SignUpState>(
              builder: (context, state) {
                return state.maybeMap(
                  loaded: (state) {
                    return Column(
                      spacing: 14.h,
                      children: [
                        switch (userType) {
                          //.company => CompanySignUpBody(
                          //  signUpReq: state.signUpReq,
                          //  formzSubmissionStatus: state.formzSubmissionStatus,
                          //),
                          .shop ||
                          .agriculturalToolsMerchant => StoreSignUpBody(
                            signUpReq: state.signUpReq,
                            formzSubmissionStatus: state.formzSubmissionStatus,
                            userType: userType,
                          ),
                          .salesEngineer ||
                          .technicalSupportEngineer ||
                          .landscapeEngineer ||
                          .agriculturalMechanizationEngineer =>
                            SalesEngineerSignUpBody(
                              signUpReq: state.signUpReq,
                              formzSubmissionStatus: state.formzSubmissionStatus,
                            ),
                          .farmer => FarmerSignUpForm(
                            signUpReq: state.signUpReq,
                          ),
                          .jobSeeker => JobSeekerSignUpView(
                            signUpReq: state.signUpReq,
                          ),
                        },
                        TermsAcceptanceWidget(
                          accepted: state.signUpReq.acceptTerms,
                          onChanged: (value) {
                            context.read<SignUpBloc>().add(
                              .dataChanged(
                                signUpReq: state.signUpReq.copyWith(
                                  acceptTerms: value,
                                ),
                              ),
                            );
                          },
                        ),
                        SignUpActions(
                          formzSubmissionStatus: state.formzSubmissionStatus,
                        ),
                      ],
                    );
                  },
                  orElse: () {
                    return Skeletonizer(
                      enabled: true,
                      child: Padding(
                        padding: EdgeInsets.all(16.r),
                        child: Column(
                          spacing: 12.h,
                          children: [
                            _skeletonBox(context, height: 120.h),
                            _skeletonBox(context, height: 56.h),
                            _skeletonBox(context, height: 56.h),
                            _skeletonBox(context, height: 56.h),
                            _skeletonBox(context, height: 48.h),
                          ],
                        ),
                      ),
                    );
                  },
                );
              },
            ),
          ),
        ),
      ),
    );
  }
}
