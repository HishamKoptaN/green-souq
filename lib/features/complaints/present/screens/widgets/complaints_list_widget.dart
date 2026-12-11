import 'package:material_ui/material_ui.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:intl/intl.dart';

import '../../../../../core/widgets/feedback/custom_empty_widget.dart';
import '../../../domain/entities/complaint_entity.dart';

class ComplaintsListWidget extends StatelessWidget {
  final List<ComplaintEntity> complaints;

  const ComplaintsListWidget({super.key, required this.complaints});

  @override
  Widget build(BuildContext context) {
    if (complaints.isEmpty) {
      return CustomEmptyWidget(
        icon: Icon(
          Icons.forum_outlined,
          size: 48.r,
          color: Theme.of(context).colorScheme.onSurfaceVariant,
        ),
        title: 'لا توجد شكاوى حتى الآن',
        subtitle: 'اضغط + لإرسال أول شكوى للإدارة.',
      );
    }
    return ListView.builder(
      padding: EdgeInsets.all(16.r),
      itemCount: complaints.length,
      itemBuilder: (context, index) {
        final complaint = complaints[index];
        return Card(
          margin: EdgeInsets.only(bottom: 12.h),
          color: Theme.of(context).colorScheme.surface,
          child: Padding(
            padding: EdgeInsets.all(16.r),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  complaint.title,
                  style: Theme.of(context).textTheme.titleMedium,
                ),
                SizedBox(height: 8.h),
                Text(
                  complaint.description,
                  style: Theme.of(context).textTheme.bodyMedium,
                ),
                SizedBox(height: 8.h),
                Row(
                  children: [
                    Icon(
                      Icons.access_time,
                      size: 12.r,
                      color: Theme.of(context).colorScheme.onSurfaceVariant,
                    ),
                    SizedBox(width: 4.w),
                    Text(
                      DateFormat(
                        'dd/MM/yyyy HH:mm',
                        'ar',
                      ).format(complaint.createdAt.toLocal()),
                      style: Theme.of(context).textTheme.bodySmall?.copyWith(
                        color: Theme.of(context).colorScheme.onSurfaceVariant,
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}
