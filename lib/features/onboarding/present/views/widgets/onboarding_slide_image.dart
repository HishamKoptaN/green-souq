import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:gap/gap.dart';
import 'package:material_ui/material_ui.dart';

import '../../../../../core/theme/extensions/theme_ext.dart';
import '../../../../../core/widgets/forms/translated_text.dart';
import '../../../domain/entities/onboarding_slide_entity.dart';

class OnboardingSlideImage extends StatelessWidget {
  const OnboardingSlideImage({
    super.key,
    required this.slide,
    required this.languageCode,
  });

  final OnboardingSlideEntity slide;
  final String languageCode;

  @override
  Widget build(BuildContext context) {
    final description = slide.description;
    return Stack(
      fit: .expand,
      children: [
        Image.asset(
          slide.imagePathFor(languageCode),
          fit: .cover,
          width: double.infinity,
          height: double.infinity,
        ),
        Align(
          alignment: .bottomCenter,
          child: Container(
            width: double.infinity,
            padding: .fromLTRB(24.w, 80.h, 24.w, 160.h),
            decoration: BoxDecoration(
              gradient: LinearGradient(
                begin: .topCenter,
                end: .bottomCenter,
                colors: [
                  Colors.transparent,
                  context.colorScheme.scrim.withValues(alpha: 0.75),
                ],
              ),
            ),
            child: Column(
              mainAxisSize: .min,
              children: [
                TrText(
                  slide.title,
                  textAlign: .center,
                  style: context.textTheme.headlineSmall?.copyWith(
                    color: Colors.white,
                    fontWeight: .bold,
                  ),
                ),
                if (description != null) ...[
                  Gap(8.h),
                  TrText(
                    description,
                    textAlign: .center,
                    style: context.textTheme.bodyMedium?.copyWith(
                      color: Colors.white.withValues(alpha: 0.92),
                    ),
                  ),
                ],
              ],
            ),
          ),
        ),
      ],
    );
  }
}
