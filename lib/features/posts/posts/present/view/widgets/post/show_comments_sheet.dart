import 'package:material_ui/material_ui.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:form_inputs/form_inputs.dart';
import 'package:green/core/di/dependency_injection.dart';

import '../../../../../../../core/theme/extensions/theme_ext.dart';
import '../../../../../../../core/widgets/custom_avater_placholder.dart';
import '../../../../../../../core/widgets/custom_image.dart';
import '../../../../../../../core/widgets/feedback/custom_empty_widget.dart';
import 'package:skeletonizer/skeletonizer.dart';
import '../../../../../../profile/present/bloc/profile_bloc.dart';
import '../../../../../cmnts/present/bloc/cmnts_bloc.dart';
import '../../../../domain/entities/posts_res_entity.dart';
import 'mention_text.dart';

void showCommentsSheet({
  required BuildContext context,
  required PostEntity post,
}) {
  showModalBottomSheet(
    context: context,
    isScrollControlled: true,
    shape: RoundedRectangleBorder(
      borderRadius: .vertical(top: .circular(16.r)),
    ),
    builder: (context) {
      getIt<CmntsBloc>().add(
        .getCmnts(
          page: 1,
          commentableId: post.postable!.id!,
          commentableType: post.type ?? '',
        ),
      );
      return DraggableScrollableSheet(
        expand: false,
        builder: (context, scrollController) {
          return Padding(
            padding: .all(8.r),
            child: BlocBuilder<CmntsBloc, CmntsState>(
              bloc: getIt<CmntsBloc>(),
              builder: (context, state) {
                return state.maybeMap(
                  loaded: (st) {
                    return Column(
                      children: [
                        Container(
                          height: 5.h,
                          width: 40.w,
                          margin: .symmetric(vertical: 8.h),
                          decoration: BoxDecoration(
                            color: context.colorScheme.outlineVariant,
                            borderRadius: .circular(10.r),
                          ),
                        ),
                        Row(
                          mainAxisAlignment: .center,
                          children: [
                            Expanded(
                              child: Text(
                                "تعليقات المنشور",
                                textAlign: .center,
                                style: context.textTheme.titleMedium,
                              ),
                            ),
                          ],
                        ),
                        Expanded(
                          child: st.cmntsRes.cmnts.isEmpty
                              ? CustomEmptyWidget(
                                  icon: Icon(Icons.forum_outlined, size: 32.r),
                                  title: "لا توجد تعليقات",
                                  subtitle: '',
                                )
                              : ListView.builder(
                                  controller: scrollController,
                                  itemCount: st.cmntsRes.cmnts.length,
                                  itemBuilder: (context, index) {
                                    final cmnt = st.cmntsRes.cmnts[index];
                                    return ListTile(
                                      leading: CircleAvatar(
                                        backgroundColor:
                                            context.colorScheme.surface,
                                        child: CustomImage(
                                          path: cmnt.author?.avatar,
                                          placeholder:
                                              const CustomAvatarPlaceholder(),
                                          fit: BoxFit.cover,
                                        ),
                                      ),
                                      title: Text(
                                        cmnt.author?.name ?? '',
                                        style: context.textTheme.titleMedium,
                                      ),
                                      subtitle: MentionText(
                                        text: cmnt.comment ?? '',
                                      ),
                                    );
                                  },
                                ),
                        ),
                        Row(
                          mainAxisSize: .min,
                          children: [
                            BlocBuilder<ProfileBloc, ProfileState>(
                              bloc: getIt<ProfileBloc>(),
                              builder: (context, state) {
                                return state.maybeMap(
                                  loaded: (st) {
                                    return GestureDetector(
                                      onTap: () async {},
                                      child: CircleAvatar(
                                        backgroundColor:
                                            context.colorScheme.surface,
                                        child: CustomImage(
                                          path:
                                              st.profileState.profile.avatar ??
                                              '',
                                          placeholder:
                                              const CustomAvatarPlaceholder(),
                                          fit: BoxFit.cover,
                                        ),
                                      ),
                                    );
                                  },
                                  orElse: () {
                                    return InkWell(
                                      onTap: () async {},
                                      child: SizedBox(),
                                    );
                                  },
                                );
                              },
                            ),
                            const SizedBox(width: 10),
                            Expanded(
                              child: TextFormField(
                                key: ValueKey(st.createCmnt.comment.value),
                                initialValue: st.createCmnt.comment.value,
                                onChanged: (v) {
                                  getIt<CmntsBloc>().add(
                                    .dataChanged(
                                      st.createCmnt.copyWith(
                                        comment: GenericFormInput.dirty(
                                          value: v,
                                        ),
                                      ),
                                    ),
                                  );
                                },
                                decoration: InputDecoration(
                                  hintText: "اكتب تعليقًا...",
                                  border: OutlineInputBorder(
                                    borderRadius: .circular(12.r),
                                    borderSide: .none,
                                  ),
                                ),
                              ),
                            ),
                            IconButton(
                              tooltip: 'منشن',
                              icon: Icon(
                                Icons.alternate_email,
                                color: context.colorScheme.primary,
                                size: 24.r,
                              ),
                              onPressed: () {
                                final current = st.createCmnt.comment.value;
                                final sep = current.isEmpty || current.endsWith(' ')
                                    ? ''
                                    : ' ';
                                getIt<CmntsBloc>().add(
                                  .dataChanged(
                                    st.createCmnt.copyWith(
                                      comment: GenericFormInput.dirty(
                                        value: '$current$sep@',
                                      ),
                                    ),
                                  ),
                                );
                              },
                            ),
                            IconButton(
                              icon: Icon(
                                Icons.send,
                                color: context.colorScheme.primary,
                                size: 24.r,
                              ),
                              onPressed: () async {
                                getIt<CmntsBloc>().add(
                                  .dataChanged(
                                    st.createCmnt.copyWith(
                                      commentableId: post.postable?.id,
                                      commentableType: post.type ?? '',
                                    ),
                                  ),
                                );
                                getIt<CmntsBloc>().add(.createCmnt());
                              },
                            ),
                          ],
                        ),
                      ],
                    );
                  },
                  orElse: () {
                    return Skeletonizer(
                      enabled: true,
                      child: ListView.separated(
                        shrinkWrap: true,
                        padding: EdgeInsets.all(8.r),
                        itemCount: 4,
                        separatorBuilder: (_, __) => SizedBox(height: 8.h),
                        itemBuilder: (_, __) => Container(
                          height: 64.h,
                          width: double.infinity,
                          decoration: BoxDecoration(
                            color: context.colorScheme.surfaceContainerHighest,
                            borderRadius: BorderRadius.circular(12.r),
                          ),
                        ),
                      ),
                    );
                  },
                );
              },
            ),
          );
        },
      );
    },
  );
}
