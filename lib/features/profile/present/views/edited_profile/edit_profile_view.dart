import 'package:material_ui/material_ui.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import 'package:skeletonizer/skeletonizer.dart';

import '../../../../../core/di/dependency_injection.dart';
import '../../../../../core/widgets/custom_scaffold.dart';
import '../../../../../core/widgets/feedback/app_snackbar.dart';
import '../../../../../core/widgets/feedback/custom_error_widg.dart';
import '../../../../../core/widgets/forms/translated_text.dart';
import '../../../domain/entities/profile_entity.dart';
import '../../../domain/entities/profile_state_entity.dart';
import '../../bloc/profile_bloc.dart';
import 'edit_profile_body.dart';
import 'widgets/profile_sticky_dock.dart';

class EditProfileView extends StatefulWidget {
  const EditProfileView({super.key});
  static const String routeName = 'edit-profile';

  @override
  State<EditProfileView> createState() {
    return _EditProfileViewState();
  }
}

class _EditProfileViewState extends State<EditProfileView> {
  int _formRevision = 0;

  @override
  Widget build(BuildContext context) {
    return CustomScaffold(
      scroll: true,
      appBar: AppBar(title: const TrText('تعديل بيانات الملف الشخصي')),
      body: BlocConsumer<ProfileBloc, ProfileState>(
        bloc: getIt<ProfileBloc>(),
        listener: (context, state) {
          state.whenOrNull(
            success: () {
              setState(() => _formRevision++);
              context.showSuccessSnackBar(title: 'تم تحديث الملف الشخصي بنجاح');
            },
            failure: (error) {
              context.showErrorSnackBar(title: error);
            },
          );
        },
        builder: (context, state) {
          return state.maybeMap(
            loaded: (st) {
              return Column(
                spacing: 16.h,
                children: [
                  EditProfileBody(
                    key: ValueKey(_formRevision),
                    profileState: st.profileState,
                    formzSubmissionStatus: st.formzSubmissionStatus,
                  ),
                  ProfileStickyDock(
                    formzSubmissionStatus: st.formzSubmissionStatus,
                    onCancel: () {
                      getIt<ProfileBloc>().add(
                        const .dataChanged(editedProfile: null),
                      );
                      setState(() => _formRevision++);
                      if (context.canPop()) {
                        context.pop();
                      }
                    },
                  ),
                ],
              );
            },
            failure: (st) {
              return CustomErrorWidget(
                retryText: 'إعادة المحاولة',
                message: st.error,
                onRetry: () {
                  getIt<ProfileBloc>().add(const .getProfile());
                },
              );
            },
            orElse: () {
              return Skeletonizer(
                enabled: true,
                child: EditProfileBody(
                  profileState: ProfileStateEntity(
                    profile: ProfileEntity(id: 0),
                  ),
                  formzSubmissionStatus: .initial,
                ),
              );
            },
          );
        },
      ),
    );
  }
}
