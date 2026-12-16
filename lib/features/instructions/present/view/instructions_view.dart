import 'package:material_ui/material_ui.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:gap/gap.dart';
import 'package:go_router/go_router.dart';

import '../../../../core/di/dependency_injection.dart';
import '../../../../features/auth/auth/present/views/auth_view.dart';
import '../../../../core/theme/extensions/theme_ext.dart';
import '../../../../core/widgets/custom_scaffold.dart';
import '../../../../core/widgets/forms/translated_text.dart';
import '../../../../core/widgets/theme_toggle_button.dart';
import '../bloc/instructions_bloc.dart';

class InstructionsView extends StatefulWidget {
  const InstructionsView({super.key});
  static const String routeName = 'instructions';

  @override
  State<InstructionsView> createState() => _InstructionsViewState();
}

class _InstructionsViewState extends State<InstructionsView> {
  final PageController _pageController = PageController();

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (_pageController.hasClients) {
        _pageController.jumpToPage(0);
      }
      getIt<InstructionsBloc>().add(const .pageChanged(pageIndex: 0));
    });
  }

  @override
  void dispose() {
    _pageController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return CustomScaffold(
      backgroundColor: context.colorScheme.primary,
      appBar: AppBar(
        title: const Text('التعليمات'),
        actions: const [ThemeToggleButton()],
      ),
      body: SingleChildScrollView(
        child: BlocConsumer<InstructionsBloc, InstructionsState>(
          bloc: getIt<InstructionsBloc>(),
          listener: (context, state) {
            state.whenOrNull(
              loaded: (pages, currentPageIndex, isLastPage) {
                if (_pageController.hasClients &&
                    _pageController.page?.round() != currentPageIndex) {
                  _pageController.animateToPage(
                    currentPageIndex,
                    duration: const Duration(milliseconds: 300),
                    curve: Curves.easeInOut,
                  );
                }
              },
            );
          },
          builder: (context, state) {
            return state.maybeWhen(
              loaded: (pages, currentPageIndex, isLastPage) {
                return Column(
                  mainAxisSize: .min,
                  crossAxisAlignment: .stretch,
                  children: [
                    Gap(12.h),
                    SizedBox(
                      height: 300.h,
                      child: PageView.builder(
                        controller: _pageController,
                        physics: const NeverScrollableScrollPhysics(),
                        onPageChanged: (i) {
                          getIt<InstructionsBloc>().add(
                            .pageChanged(pageIndex: i),
                          );
                        },
                        itemCount: pages.length,
                        itemBuilder: (context, index) {
                          final page = pages[index];
                          final locale = Localizations.localeOf(context).languageCode;
                          return Column(
                            mainAxisAlignment: .start,
                            children: [
                              Image.asset(
                                page.imagePathFor(locale),
                                fit: .contain,
                                height: 180.h,
                                width: 260.w,
                              ),
                              Gap(12.h),
                              TrText(
                                page.title,
                                textAlign: .center,
                                softWrap: true,
                                overflow: .visible,
                                style: context.textTheme.bodyLarge?.copyWith(
                                  color: context.colorScheme.onPrimary,
                                ),
                              ),
                              if (page.description != null) ...[
                                Gap(12.h),
                                TrText(
                                  page.description!,
                                  textAlign: .center,
                                  overflow: .visible,
                                  softWrap: true,
                                  style: context.textTheme.bodyMedium?.copyWith(
                                    color: context.colorScheme.onPrimary,
                                  ),
                                ),
                              ],
                            ],
                          );
                        },
                      ),
                    ),
                    Gap(16.h),
                    Row(
                      mainAxisAlignment: .center,
                      children: List.generate(pages.length, (i) {
                        return AnimatedContainer(
                          duration: const Duration(milliseconds: 300),
                          margin: const .symmetric(horizontal: 4),
                          width: currentPageIndex == i ? 24 : 8,
                          height: 8.h,
                          decoration: BoxDecoration(
                            borderRadius: .circular(6.r),
                            color: currentPageIndex == i
                                ? context.colorScheme.onPrimary
                                : context.colorScheme.surfaceContainerHighest,
                          ),
                        );
                      }),
                    ),
                    Gap(16.h),
                    Row(
                      children: [
                        Expanded(
                          child: TextButton(
                            onPressed: () =>
                                context.goNamed(AuthView.routeName),
                            child: TrText(
                              'تخطي',
                              style: context.textTheme.labelLarge?.copyWith(
                                color: context.colorScheme.onPrimary,
                              ),
                            ),
                          ),
                        ),
                        Gap(12.w),
                        Expanded(
                          child: FilledButton(
                            onPressed: () {
                              if (isLastPage) {
                                context.goNamed(AuthView.routeName);
                              } else {
                                getIt<InstructionsBloc>().add(
                                  .pageChanged(pageIndex: currentPageIndex + 1),
                                );
                              }
                            },
                            child: TrText(isLastPage ? 'ابدأ' : 'التالي'),
                          ),
                        ),
                      ],
                    ),
                    Gap(16.h),
                  ],
                );
              },
              failure: (errorMessage) {
                return Center(
                  child: Column(
                    mainAxisAlignment: .center,
                    children: [
                      TrText(errorMessage),
                      const SizedBox(height: 16),
                      ElevatedButton(
                        onPressed: () {
                          getIt<InstructionsBloc>().add(
                            const .pageChanged(pageIndex: 0),
                          );
                        },
                        child: const TrText('إعادة المحاولة'),
                      ),
                    ],
                  ),
                );
              },
              orElse: () {
                return const Center(child: CircularProgressIndicator());
              },
            );
          },
        ),
      ),
    );
  }
}
