import 'package:material_ui/material_ui.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:gap/gap.dart';

import '../../../../../../core/di/dependency_injection.dart';
import '../../../../../../core/theme/extensions/theme_ext.dart';
import '../../../../../../core/widgets/forms/custom_text_form_header.dart';
import '../../../../domain/entities/edited_profile_entity.dart';
import '../../../../domain/entities/profile_state_entity.dart';
import '../../../bloc/profile_bloc.dart';

/// حقول ربط ملفات التواصل الاجتماعي بالملف الشخصي.
class SocialLinksSection extends StatelessWidget {
  const SocialLinksSection({super.key, required this.profileState});

  final ProfileStateEntity profileState;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: .start,
      children: [
        CustomTextFormHeader(
          labelText: 'روابط التواصل الاجتماعي',
          isRequired: false,
        ),
        Gap(8.h),
        _socialField(
          context,
          label: 'فيسبوك',
          hint: 'https://facebook.com/...',
          icon: FontAwesomeIcons.facebook,
          initialValue: profileState.facebook,
          onChanged: (v) => _update(facebook: v),
        ),
        Gap(12.h),
        _socialField(
          context,
          label: 'واتساب',
          hint: 'https://wa.me/...',
          icon: FontAwesomeIcons.whatsapp,
          initialValue: profileState.whatsapp,
          onChanged: (v) => _update(whatsapp: v),
        ),
        Gap(12.h),
        _socialField(
          context,
          label: 'إنستغرام',
          hint: 'https://instagram.com/...',
          icon: FontAwesomeIcons.instagram,
          initialValue: profileState.instagram,
          onChanged: (v) => _update(instagram: v),
        ),
        Gap(12.h),
        _socialField(
          context,
          label: 'تيك توك',
          hint: 'https://tiktok.com/@...',
          icon: FontAwesomeIcons.tiktok,
          initialValue: profileState.tiktok,
          onChanged: (v) => _update(tiktok: v),
        ),
      ],
    );
  }

  void _update({
    String? facebook,
    String? whatsapp,
    String? instagram,
    String? tiktok,
  }) {
    final current =
        profileState.editedProfile ?? const EditedProfileEntity();
    getIt<ProfileBloc>().add(
      .dataChanged(
        editedProfile: current.copyWith(
          facebook: facebook ?? current.facebook,
          whatsapp: whatsapp ?? current.whatsapp,
          instagram: instagram ?? current.instagram,
          tiktok: tiktok ?? current.tiktok,
        ),
      ),
    );
  }

  Widget _socialField(
    BuildContext context, {
    required String label,
    required String hint,
    required FaIconData icon,
    required String? initialValue,
    required ValueChanged<String> onChanged,
  }) {
    return TextFormField(
      initialValue: initialValue,
      onChanged: onChanged,
      keyboardType: TextInputType.url,
      decoration: InputDecoration(
        labelText: label,
        filled: true,
        fillColor: context.colorScheme.surfaceContainerLow,
        // FaIcon لا يتمركز تلقائيًا داخل خانة الأيقونة كما تفعل Icon،
        // لذا نلفّه في مربع متمركز حتى لا يخرج عن الحقل.
        prefixIcon: SizedBox.square(
          dimension: 48.w,
          child: Center(
            child: FaIcon(icon, color: context.colorScheme.primary, size: 20.r),
          ),
        ),
        prefixIconConstraints: BoxConstraints(minWidth: 48.w, minHeight: 48.h),
        border: OutlineInputBorder(
          borderRadius: .circular(12.r),
          borderSide: .none,
        ),
        hintText: hint,
      ),
    );
  }
}
