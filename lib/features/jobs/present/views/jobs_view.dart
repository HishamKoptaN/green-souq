import 'package:material_ui/material_ui.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:green/core/config/supabase_config.dart';
import 'package:green/core/di/dependency_injection.dart';
import 'package:green/core/widgets/feedback/app_snackbar.dart';
import 'package:green/core/widgets/feedback/custom_empty_widget.dart';
import 'package:green/core/widgets/feedback/custom_error_widg.dart';
import 'package:green/core/widgets/forms/translated_text.dart';
import 'package:skeletonizer/skeletonizer.dart';
import 'package:green/features/jobs/data/datasources/supabase_jobs_data_source.dart';
import 'package:green/features/jobs/present/bloc/jobs_bloc.dart';
import 'package:green/features/jobs/present/views/widgets/job_tile.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

/// شاشة الوظائف: عرض + إضافة وظيفة.
class JobsView extends StatefulWidget {
  static const String routeName = 'jobs';

  const JobsView({super.key});

  @override
  State<JobsView> createState() => _JobsViewState();
}

class _JobsViewState extends State<JobsView> {
  Widget _skeletonBox({required double height}) {
    return Container(
      height: height,
      width: double.infinity,
      decoration: BoxDecoration(
        color: Theme.of(context).colorScheme.surfaceContainerHighest,
        borderRadius: BorderRadius.circular(12.r),
      ),
    );
  }

  Widget _skeletonList() {
    return Skeletonizer(
      enabled: true,
      child: ListView.separated(
        padding: EdgeInsets.all(12.r),
        itemCount: 4,
        separatorBuilder: (_, __) => SizedBox(height: 8.h),
        itemBuilder: (_, __) => _skeletonBox(height: 96.h),
      ),
    );
  }

  final JobsBloc _bloc = getIt<JobsBloc>();
  final ScrollController _controller = ScrollController();

  @override
  void initState() {
    super.initState();
    _controller.addListener(_onScroll);
    _bloc.add(const JobsEvent.fetch());
  }

  void _onScroll() {
    if (_controller.position.extentAfter > 200) {
      return;
    }
    _bloc.state.maybeWhen(
      loaded: (jobs, hasNextPage, page) {
        if (hasNextPage) {
          _bloc.add(JobsEvent.fetch(page: page + 1, append: true));
        }
      },
      orElse: () {},
    );
  }

  @override
  void dispose() {
    _controller.removeListener(_onScroll);
    _controller.dispose();
    _bloc.close();
    super.dispose();
  }

  Future<void> _showCreateJobDialog() async {
    final titleCtrl = TextEditingController();
    final detailsCtrl = TextEditingController();
    final phoneCtrl = TextEditingController();
    final emailCtrl = TextEditingController();
    final formKey = GlobalKey<FormState>();
    final created = await showDialog<bool>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: const TrText('إضافة وظيفة'),
        content: SingleChildScrollView(
          child: Form(
            key: formKey,
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                TextFormField(
                  controller: titleCtrl,
                  decoration: const InputDecoration(labelText: 'عنوان الوظيفة'),
                  validator: (v) => (v == null || v.trim().isEmpty) ? 'مطلوب' : null,
                ),
                SizedBox(height: 8.h),
                TextFormField(
                  controller: detailsCtrl,
                  decoration: const InputDecoration(labelText: 'التفاصيل'),
                  maxLines: 3,
                  validator: (v) => (v == null || v.trim().isEmpty) ? 'مطلوب' : null,
                ),
                SizedBox(height: 8.h),
                TextFormField(
                  controller: phoneCtrl,
                  decoration: const InputDecoration(labelText: 'رقم التواصل'),
                  keyboardType: TextInputType.phone,
                  validator: (v) => (v == null || v.trim().isEmpty) ? 'مطلوب' : null,
                ),
                SizedBox(height: 8.h),
                TextFormField(
                  controller: emailCtrl,
                  decoration: const InputDecoration(labelText: 'البريد الإلكتروني (اختياري)'),
                  keyboardType: TextInputType.emailAddress,
                ),
              ],
            ),
          ),
        ),
        actions: [
          TextButton(onPressed: () => Navigator.pop(ctx, false), child: const TrText('إلغاء')),
          FilledButton(
            onPressed: () async {
              if (!(formKey.currentState?.validate() ?? false)) return;
              try {
                if (!SupabaseConfig.isConfigured) throw StateError('Supabase غير مهيأ');
                final details = detailsCtrl.text.trim();
                final phone = phoneCtrl.text.trim();
                final email = emailCtrl.text.trim();
                final fullDesc = [
                  details,
                  'رقم التواصل: $phone',
                  if (email.isNotEmpty) 'البريد: $email',
                ].join('\n');
                await SupabaseJobsDataSource(Supabase.instance.client).createJob(
                  title: titleCtrl.text.trim(),
                  description: fullDesc,
                  contactPhone: phone,
                  contactEmail: email,
                );
                if (ctx.mounted) Navigator.pop(ctx, true);
              } catch (_) {
                if (ctx.mounted) {
                  ScaffoldMessenger.of(ctx).showSnackBar(const SnackBar(content: TrText('تعذر نشر الوظيفة')));
                }
              }
            },
            child: const TrText('نشر'),
          ),
        ],
      ),
    );
    titleCtrl.dispose();
    detailsCtrl.dispose();
    phoneCtrl.dispose();
    emailCtrl.dispose();
    if (created == true && mounted) {
      context.showSuccessSnackBar(title: 'تم', message: 'تم نشر الوظيفة');
      _bloc.add(const JobsEvent.fetch());
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const TrText('الوظائف')),
      floatingActionButton: FloatingActionButton(
        onPressed: _showCreateJobDialog,
        child: const Icon(Icons.add),
      ),
      body: Column(
        children: [
          Padding(
            padding: .all(12.r),
            child: TextField(
              decoration: InputDecoration(
                labelText: 'ابحث عن وظيفة أو شركة',
                // FaIcon لا يتمركز تلقائيًا داخل خانة الأيقونة، فنلفّه في مربع متمركز.
                prefixIcon: SizedBox.square(
                  dimension: 48.w,
                  child: Center(
                    child: FaIcon(FontAwesomeIcons.magnifyingGlass, size: 18.r),
                  ),
                ),
                prefixIconConstraints: BoxConstraints(
                  minWidth: 48.w,
                  minHeight: 48.h,
                ),
              ),
              onChanged: (value) {
                _bloc.add(JobsEvent.fetch(query: value.trim()));
              },
            ),
          ),
          Expanded(
            child: BlocBuilder<JobsBloc, JobsState>(
              bloc: _bloc,
              builder: (context, state) {
                return state.maybeWhen(
                  loaded: (jobs, hasNextPage, page) {
                    if (jobs.isEmpty) {
                      return const CustomEmptyWidget(
                        icon: Icon(Icons.work_off_outlined),
                        title: 'لا توجد وظائف',
                        subtitle: 'ستظهر الوظائف المتاحة هنا عند توفرها',
                      );
                    }
                    return RefreshIndicator(
                      onRefresh: () async {
                        _bloc.add(const JobsEvent.fetch());
                      },
                      child: ListView.separated(
                        controller: _controller,
                        itemCount: jobs.length + (hasNextPage ? 1 : 0),
                        separatorBuilder: (context, index) => const Divider(height: 1),
                        itemBuilder: (context, index) {
                          if (index >= jobs.length) {
                            return Skeletonizer(
                              enabled: true,
                              child: Padding(
                                padding: EdgeInsets.all(12.r),
                                child: _skeletonBox(height: 96.h),
                              ),
                            );
                          }
                          return JobTile(job: jobs[index]);
                        },
                      ),
                    );
                  },
                  error: (message) {
                    return CustomErrorWidget(
                      message: message,
                      onRetry: () {
                        _bloc.add(const JobsEvent.fetch());
                      },
                    );
                  },
                  orElse: () => _skeletonList(),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}