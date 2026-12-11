import 'package:error_handler/error_handler.dart';
import 'package:form_inputs/form_inputs.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:gap/gap.dart';
import 'package:go_router/go_router.dart';
import 'package:green/core/widgets/feedback/app_snackbar.dart';
import 'package:green/features/auth/sign_up/domain/entities/sign_up_req_entity.dart';

import '../../../../../../core/di/dependency_injection.dart';
import '../../../../../../core/theme/extensions/theme_ext.dart';
import '../../../../../../core/widgets/custom_scaffold.dart';
import '../../../../../../core/widgets/forms/auth_text_form_field.dart';
import '../../../sign_up/domain/use_cases/sign_up_use_cases.dart';
import '../../domain/entities/profile_completion_entity.dart';
import 'widgets/account_type_selector_widget.dart';

class ProfileCompletionView extends StatefulWidget {
  const ProfileCompletionView({
    super.key,
    this.isGuestOverride,
    this.initialNameOverride,
  });
  static const String routeName = 'profile-completion';

  /// تُستخدم في الاختبارات فقط لتجنب الاعتماد على FirebaseAuth.
  final bool? isGuestOverride;

  /// تُستخدم في الاختبارات فقط لتجنب الاعتماد على FirebaseAuth.
  final String? initialNameOverride;

  @override
  State<ProfileCompletionView> createState() => _ProfileCompletionViewState();
}

class _ProfileCompletionViewState extends State<ProfileCompletionView> {
  static const String _guestName = 'زائر السوق الأخضر';

  bool get _isGuest =>
      widget.isGuestOverride ??
      (FirebaseAuth.instance.currentUser?.isAnonymous ?? false);
  String get _initialName =>
      widget.initialNameOverride ??
      (FirebaseAuth.instance.currentUser?.displayName ?? '');
  late final TextEditingController _nameController = TextEditingController(
    text: _isGuest ? _guestName : _initialName,
  );
  UserType? _userType;

  ProfileCompletionEntity get _entity {
    return ProfileCompletionEntity(
      name: GenericFormInput.dirty(value: _nameController.text.trim()),
      initialName: _initialName,
      userType: _userType,
    );
  }

  bool _submitting = false;

  @override
  void initState() {
    super.initState();
    _nameController.addListener(() {
      setState(() {});
    });
  }

  @override
  void dispose() {
    _nameController.dispose();
    super.dispose();
  }

  Future<void> _submit() async {
    final entity = _entity;
    if (!entity.canSubmit || _submitting) {
      return;
    }
    setState(() => _submitting = true);
    try {
      final result = await getIt<SignUpUseCases>()
          .completeProfile(
            name: entity.name.value.trim(),
            userType: entity.userType!,
          )
          .timeout(const Duration(seconds: 20));
      if (!mounted) return;
      await result.when(
        success: (_) async {
          context.go('/role-intro/${entity.userType!.name}');
        },
        failure: (error) {
          setState(() => _submitting = false);
          context.showErrorSnackBar(title: 'خطأ', message: error.message);
        },
      );
    } catch (_) {
      if (!mounted) return;
      setState(() => _submitting = false);
      context.showErrorSnackBar(
        title: 'خطأ',
        message: 'تعذّر إكمال العملية. حاول مرة أخرى.',
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return CustomScaffold(
      scroll: true,
      body: Column(
        crossAxisAlignment: .start,
        spacing: 12.h,
        children: [
          Text(
            _isGuest ? 'اختر نوع حسابك' : 'أكمل بيانات حسابك',
            style: context.textTheme.headlineSmall,
          ),
          if (!_isGuest)
            CustomAuthTextFormField(
              controller: _nameController,
              labelText: 'الاسم',
              hintText: 'اكتب اسمك',
              prefixIcon: const Icon(Icons.person_outlined),
            ),
          AccountTypeSelectorWidget(
            selectedType: _userType,
            onChanged: (type) => setState(() => _userType = type),
          ),
          Gap(8.h),
          FilledButton.tonalIcon(
            onPressed: _submitting || !_entity.canSubmit ? null : _submit,
            label: Text(_submitting ? 'جارٍ الحفظ...' : 'متابعة'),
            icon: _submitting
                ? const SizedBox(
                    width: 16,
                    height: 16,
                    child: CircularProgressIndicator(strokeWidth: 2),
                  )
                : const Icon(Icons.arrow_forward_ios, size: 16),
            iconAlignment: .end,
          ),
        ],
      ),
    );
  }
}
