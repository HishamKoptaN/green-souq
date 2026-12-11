import 'package:material_ui/material_ui.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';
import 'package:skeletonizer/skeletonizer.dart';

import '../../../../core/di/dependency_injection.dart';
import '../bloc/complaints_bloc.dart';
import 'widgets/complaint_dialog.dart';
import 'widgets/refreshable_complaints_list.dart';

class ComplaintsScreen extends StatelessWidget {
  static const String routeName = 'complaints';

  const ComplaintsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) {
        return getIt<ComplaintsBloc>()..add(const ComplaintsEvent.started());
      },
      child: Scaffold(
        appBar: AppBar(
          title: Text('الشكاوى', style: Theme.of(context).textTheme.titleLarge),
        ),
        body: BlocBuilder<ComplaintsBloc, ComplaintsState>(
          builder: (context, state) {
            return state.when(
              initial: () {
                return Skeletonizer(
                enabled: true,
                child: ListView.builder(
                  padding: EdgeInsets.all(16.r),
                  itemCount: 4,
                  itemBuilder: (context, index) {
                    return Card(
                      margin: EdgeInsets.only(bottom: 12.h),
                      child: Padding(
                        padding: EdgeInsets.all(16.r),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text('شكوى', style: Theme.of(context).textTheme.titleMedium),
                            SizedBox(height: 8.h),
                            Text('نص الشكوى', style: Theme.of(context).textTheme.bodyMedium),
                            SizedBox(height: 8.h),
                            Text('01/01/2026 10:00', style: Theme.of(context).textTheme.bodySmall),
                          ],
                        ),
                      ),
                    );
                  },
                ),
              );
              },
              loading: () {
                return Skeletonizer(
                enabled: true,
                child: ListView.builder(
                  padding: EdgeInsets.all(16.r),
                  itemCount: 4,
                  itemBuilder: (context, index) {
                    return Card(
                      margin: EdgeInsets.only(bottom: 12.h),
                      child: Padding(
                        padding: EdgeInsets.all(16.r),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text('شكوى', style: Theme.of(context).textTheme.titleMedium),
                            SizedBox(height: 8.h),
                            Text('نص الشكوى', style: Theme.of(context).textTheme.bodyMedium),
                            SizedBox(height: 8.h),
                            Text('01/01/2026 10:00', style: Theme.of(context).textTheme.bodySmall),
                          ],
                        ),
                      ),
                    );
                  },
                ),
              );
              },
              loaded: (complaints) {
                return RefreshableComplaintsList(complaints: complaints);
              },
              failure: (_) {
                return Center(
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Text(
                        'تعذّر تحميل الشكاوى. حاول مرة أخرى.',
                        style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                          color: Theme.of(context).colorScheme.error,
                        ),
                      ),
                      SizedBox(height: 12.h),
                      ElevatedButton.icon(
                        onPressed: () {
                          context.read<ComplaintsBloc>().add(
                                const ComplaintsEvent.started(),
                              );
                        },
                        icon: const Icon(Icons.refresh),
                        label: const Text('إعادة المحاولة'),
                      ),
                    ],
                  ),
                );
              },
            );
          },
        ),
        floatingActionButton: Builder(
          builder: (fabContext) {
            return FloatingActionButton(
              onPressed: () {
                final complaintsBloc = BlocProvider.of<ComplaintsBloc>(
                  fabContext,
                );
                showDialog(
                  context: fabContext,
                  builder: (dialogContext) {
                    return BlocProvider.value(
                      value: complaintsBloc,
                      child: const ComplaintDialog(),
                    );
                  },
                );
              },
              tooltip: 'إضافة شكوى',
              backgroundColor: Theme.of(fabContext).colorScheme.primary,
              child: Icon(
                LucideIcons.plus,
                color: Theme.of(fabContext).colorScheme.onPrimary,
              ),
            );
          },
        ),
      ),
    );
  }
}
