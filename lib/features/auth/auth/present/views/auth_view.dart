import 'package:material_ui/material_ui.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:skeletonizer/skeletonizer.dart';

import '../../../../../core/di/dependency_injection.dart';
import '../../../../../core/widgets/forms/translated_text.dart';
import '../bloc/auth_bloc.dart';

class AuthView extends StatelessWidget {
  const AuthView({super.key});
  static const String routeName = 'auth';

  Widget _skeletonBox(BuildContext context, {required double height}) {
    return Container(
      height: height,
      width: double.infinity,
      decoration: BoxDecoration(
        color: Theme.of(context).colorScheme.surfaceContainerHighest,
        borderRadius: BorderRadius.circular(12.r),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: BlocBuilder<AuthBloc, AuthState>(
        bloc: getIt<AuthBloc>(),
        builder: (context, state) {
          return state.maybeMap(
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
                      _skeletonBox(context, height: 48.h),
                    ],
                  ),
                ),
              );
            },
            failure: (message) {
              return Center(
                child: TrText(
                  'خطأ: $message',
                  style: Theme.of(context).textTheme.bodyMedium
                      ?.copyWith(color: Theme.of(context).colorScheme.error),
                ),
              );
            },
          );
        },
      ),
    );
  }
}
