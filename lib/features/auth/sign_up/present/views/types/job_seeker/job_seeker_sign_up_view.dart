import 'package:material_ui/material_ui.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:form_inputs/form_inputs.dart';
import 'package:green/core/widgets/forms/auth_text_form_field.dart';
import 'package:green/core/widgets/forms/custom_phone_form_field.dart';

import '../../../../domain/entities/sign_up_req_entity.dart';
import '../../../bloc/sign_up_bloc.dart';

/// نموذج تسجيل باحث عن عمل في المنظومة الزراعية.
class JobSeekerSignUpView extends StatelessWidget {
  const JobSeekerSignUpView({super.key, required this.signUpReq});

  final SignUpReqEntity signUpReq;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Form(
      autovalidateMode: .onUserInteraction,
      child: Column(
        crossAxisAlignment: .start,
        spacing: 16.h,
        children: [
          Container(
            padding: .all(16.r),
            decoration: BoxDecoration(
              color: theme.colorScheme.surfaceContainerLow,
              borderRadius: .circular(12.r),
            ),
            child: Text(
              'تسجيل باحث عن عمل',
              style: theme.textTheme.headlineSmall,
            ),
          ),
          CustomAuthTextFormField(
            initialValue: signUpReq.name?.value ?? '',
            labelText: 'الاسم الكامل',
            isRequired: true,
            prefixIcon: const Icon(Icons.person_outline),
            onChanged: (value) {
              context.read<SignUpBloc>().add(
                    .dataChanged(
                      signUpReq: signUpReq.copyWith(
                        name: GenericFormInput.dirty(value: value),
                      ),
                    ),
                  );
            },
            validator: (value) {
              return GenericFormInput.dirty(value: value ?? '').errorMessage;
            },
          ),
          CustomPhoneFormField(
            labelText: 'رقم الهاتف',
            isRequired: true,
            onChanged: (phone) {
              context.read<SignUpBloc>().add(
                    .dataChanged(
                      signUpReq: signUpReq.copyWith(
                        phone: .dirty(phone.completeNumber),
                        isValidNumber: phone.isValidNumber(),
                      ),
                    ),
                  );
            },
          ),
          // The account is a Firebase email/password account: without these
          // fields the submit button can never become valid.
          CustomAuthTextFormField(
            initialValue: signUpReq.email?.value ?? '',
            labelText: 'البريد الإلكتروني',
            isRequired: true,
            hintText: 'email@gmail.com',
            prefixIcon: const Icon(Icons.alternate_email),
            onChanged: (value) {
              context.read<SignUpBloc>().add(
                    .dataChanged(
                      signUpReq: signUpReq.copyWith(email: .dirty(value)),
                    ),
                  );
            },
            validator: (value) {
              return EmailFormInput.dirty(value ?? '').errorMessage;
            },
          ),
          CustomAuthTextFormField(
            initialValue: signUpReq.password?.value ?? '',
            labelText: 'كلمة المرور',
            isRequired: true,
            hintText: '••••••••',
            prefixIcon: const Icon(Icons.lock_outline),
            obscureText: signUpReq.obscurePassword,
            onChanged: (value) {
              context.read<SignUpBloc>().add(
                    .dataChanged(
                      signUpReq: signUpReq.copyWith(password: .dirty(value)),
                    ),
                  );
            },
            validator: (value) {
              return PasswordFormInput.dirty(value ?? '').errorMessage;
            },
          ),
          CustomAuthTextFormField(
            initialValue: signUpReq.confirmPassword?.value ?? '',
            labelText: 'تأكيد كلمة المرور',
            isRequired: true,
            hintText: '••••••••',
            prefixIcon: const Icon(Icons.lock_reset_outlined),
            obscureText: signUpReq.obscurePassword,
            onChanged: (value) {
              context.read<SignUpBloc>().add(
                    .dataChanged(
                      signUpReq: signUpReq.copyWith(
                        confirmPassword: .dirty(value),
                      ),
                    ),
                  );
            },
            validator: (value) {
              if (value == null || value.isEmpty) {
                return 'يرجى تأكيد كلمة المرور';
              }
              return value == signUpReq.password?.value
                  ? null
                  : 'كلمتا المرور غير متطابقتين';
            },
          ),
        ],
      ),
    );
  }
}
