import 'package:injectable/injectable.dart';

import '../../../../core/utils/database/shared_pref_helper.dart';
import '../../domain/entities/onboarding_slide_entity.dart';

abstract interface class OnboardingLocalDataSourceContract {
  List<OnboardingSlideEntity> getSlides();

  Future<bool> isCompleted();

  Future<void> markCompleted();

  Future<void> resetCompleted();
}

@LazySingleton(as: OnboardingLocalDataSourceContract)
class OnboardingLocalDataSource implements OnboardingLocalDataSourceContract {
  static const _completedKey = 'onboarding_completed_v1';

  static const slides = [
    OnboardingSlideEntity(
      imagePath: 'assets/onboarding/slide-1.jpg',
      englishImagePath: 'assets/onboarding/en/slide-1.jpg',
      title: 'مرحباً بك في سوق الخضر',
      description: 'اكتشف سوقاً زراعياً يجمع المزارعين والمحال والخبراء في مكان واحد.',
    ),
    OnboardingSlideEntity(
      imagePath: 'assets/onboarding/slide-2.jpg',
      englishImagePath: 'assets/onboarding/en/slide-2.jpg',
      title: 'تصفح المحلات',
      description: 'اعثر على المحلات والمزارع القريبة واطّلع على منتجاتها بسهولة.',
    ),
    OnboardingSlideEntity(
      imagePath: 'assets/onboarding/slide-3.jpg',
      englishImagePath: 'assets/onboarding/en/slide-3.jpg',
      title: 'استشارة الخبراء',
      description: 'تواصل مع مهندسين زراعيين للحصول على نصائح وحلول لمزرعتك.',
    ),
    OnboardingSlideEntity(
      imagePath: 'assets/onboarding/slide-4.jpg',
      englishImagePath: 'assets/onboarding/en/slide-4.jpg',
      title: 'الوظائف والفرص الزراعية',
      description: 'تابع فرص العمل والعمالة الزراعية المناسبة لك أو لفريقك.',
    ),
    OnboardingSlideEntity(
      imagePath: 'assets/onboarding/slide-5.jpg',
      englishImagePath: 'assets/onboarding/en/slide-5.jpg',
      title: 'مجتمع المزارعين',
      description: 'شارك خبراتك وتعلّم من مجتمع زراعي نشط يدعم نموك.',
    ),
  ];

  @override
  List<OnboardingSlideEntity> getSlides() => slides;

  @override
  Future<bool> isCompleted() {
    return SharedPrefHelper.getBool(key: _completedKey);
  }

  @override
  Future<void> markCompleted() {
    return SharedPrefHelper.setData(key: _completedKey, value: true);
  }

  @override
  Future<void> resetCompleted() {
    return SharedPrefHelper.setData(key: _completedKey, value: false);
  }
}
